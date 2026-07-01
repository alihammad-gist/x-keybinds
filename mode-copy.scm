(define-module (mode-copy)
               #:export (bind-copy-keys)
               #:use-module (srfi srfi-1)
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
    (register-put k (primary-get))
    (notify-send "Copy Successful" 
                 (format #f "Primary clipboard copied into ~a" k))))

(define (bind-register-keys)
  (for-each
    (lambda (k) 
      (xb-function k (register-key-handler k)))
    register-keys))

(define (bind-copy-keys func-map)
  (set! xb-function (hash-ref func-map 'xb-function))
  (bind-register-keys))
