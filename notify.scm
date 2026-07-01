(define-module (notify)
               #:export (notify-send)
               #:use-module (console))

(define (notify-send-cmd title message)
  (string-append "notify-send '" title "' '" message "' > /dev/null 2>&1 &"))

(define (notify-send title message)
  (let ((note (notify-send-cmd title message)))
    (exec-command note)))

