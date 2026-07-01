(define-module (main-xbindkeys)
               #:export (main)

               #:use-module (ice-9 hash-table)
               #:use-module (ice-9 pretty-print)

               #:use-module (notify)
               #:use-module (console)
               #:use-module (xdotool-moving-windows)
               #:use-module (xdotool-workspaces)
               #:use-module (virtual-keyboard)
               #:use-module (mode-copy)
               #:use-module (mode-paste)
               #:use-module (mode-utility))

(define xb-function #f)
(define xb-grab-all-keys #f)
(define xb-ungrab-all-keys #f)
(define xb-remove-all-keys #f)
(define functions #f)

(define (main func-map) 
  (set! xb-function (hash-ref func-map 'xb-function))
  (set! xb-grab-all-keys (hash-ref func-map 'xb-grab-all-keys))
  (set! xb-ungrab-all-keys (hash-ref func-map 'xb-ungrab-all-keys))
  (set! xb-remove-all-keys (hash-ref func-map 'xb-remove-all-keys))
  (set! functions func-map)

  (first-bindings))

(define (first-bindings) 
  (xb-ungrab-all-keys)
  (xb-remove-all-keys)

  ;; start a terminal with tmux "main" session
  (xb-function '(control shift alt mod4 t) 
          (lambda () 
            (exec-command 
              "nixGL kitty  sh -c 'tmux new-session -A -s main' > /dev/null 2>&1 &")))

  ;; choose tmux workspace - starts a session for that workspace (directory, .init_tmux session)
  (xb-function 
    '(control shift alt mod4 d) 
    (lambda () 
      (exec-command 
        (string-append 
          "/home/ali/.nix-profile/bin/perl " 
          "/home/ali/dev/perl/rofintmux/scripts/rt-choose-workspace"))))

  ;; Utility mode
  (xb-function
    '(control F7)
    (lambda () 
      (mode-switch bind-utility-keys "Utility Mode")))
  
  ;; copy mode
  (xb-function
    '(alt control r)
    (lambda () 
      (mode-switch bind-copy-keys "Copy Mode")))

  ;; paste mode
  (xb-function
    '(alt control t)
    (lambda () 
      (mode-switch bind-paste-keys "Paste Mode")))

  ;; Page navigation
  (xb-function '("b:8") vk/page-up)
  (xb-function '("b:10") vk/page-down)

  ;; Moving windows (under cursor) around workspaces
  (xb-function '(alt shift "b:8") move-window-to-left-workspace)
  (xb-function '(alt shift l) move-window-to-left-workspace)

  (xb-function '(alt shift "b:10") move-window-to-right-workspace)
  (xb-function '(alt shift h) move-window-to-right-workspace)

  ;; Switching active workspace (left or right)
  (xb-function '(alt "b:8") switch-workspace-left)
  (xb-function '(alt l) switch-workspace-left)

  (xb-function '(alt "b:10") switch-workspace-right)
  (xb-function '(alt h) switch-workspace-right)

  (xb-function '(control "b:8") vk/ctrl-shift-tab)
  (xb-function '(control "b:10") vk/ctrl-tab)

  (xb-grab-all-keys))

(define (mode-switch mode-keys-binder mode-label)
  (xb-ungrab-all-keys) ;; release X passive grabs for xbindkeys
  (xb-remove-all-keys) ;; empty xbindkeys keymap


  (mode-keys-binder functions) ;; fill xbindkeys keymap
  (xb-function 
    "Escape" ;; always press Esc to quit the mode
    (lambda () 
      (first-bindings)
      (notify-send "Mode Switch" "Back to normal mode")))

  ;; tell X to start passive grab of 
  ;; keys registered in previous 2 steps
  ;; and start piping them to xbindkeys
  (xb-grab-all-keys)
  (notify-send "Mode Switch" mode-label))
