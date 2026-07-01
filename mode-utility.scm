(define-module (mode-utility)
  #:export (bind-utility-keys)

  #:use-module (ice-9 hash-table)
  #:use-module (ice-9 pretty-print)

  #:use-module (notify)
  #:use-module (console)
  #:use-module (flatpak)
  #:use-module (xdotool-moving-windows)
  #:use-module (xdotool-workspaces))

;; Programs
(define edge "com.microsoft.Edge")

(define xb-function #f)

(define (bind-utility-keys func-map)
  (set! xb-function (hash-ref func-map 'xb-function))

  ;; setup edge (workspace 2)
  (xb-function 'e 
    (lambda () 
      (switch-workspace-number 2)
      (if (not (flatpak-is-running edge))
	(flatpak-run edge))))

  ;; setup kitty (workspace 1)
  (xb-function 'k 
    (lambda () 
      (switch-workspace-number 1)
      (if (not (flatpak-is-running edge))
	(flatpak-run edge))))
  )

