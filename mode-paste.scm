(define-module (mode-paste)
               #:export (bind-paste-keys)
               #:use-module (srfi srfi-1)
               #:use-module (srfi srfi-13)
               #:use-module (recfile-registers)
               #:use-module (virtual-keyboard)
               #:use-module (notify)
               #:use-module (xclip)
               #:use-module (console))

(define register-keys
  '("1" "2" "3" "4" "5" "6"
    "q" "w" "e" "r" "t"
    "a" "s" "d" "f" "g"
    "z" "x" "c" "v" "b"))

(define xb-function #f)

(define (register-key-handler k) ;; returns a closure
  (lambda ()
    (let ((content (register-get k)))
      (if (string-null? (or content ""))
        (notify-send "No Paste" 
                     (format #f "No conent inside register ~a" k))
        (begin 
          (clipboard-set! content)
          (usleep 200000) ;; sleep for 200 ms
          (vk/paste))))))

(define (bind-register-keys)
  (for-each
    (lambda (k) 
      (xb-function k (register-key-handler k)))
    register-keys))

(define (bind-paste-keys func-map)
  (set! xb-function (hash-ref func-map 'xb-function))
  (bind-register-keys))
