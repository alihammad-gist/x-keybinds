(define-module (notify)
               #:export (notify-send)
               #:use-module (console))

(define (notify-send-cmd message)
  (string-append "herbe '" message "' > /dev/null 2>&1 &"))

(define (notify-send message)
  (let ((note (notify-send-cmd message)))
    (exec-command note)))

