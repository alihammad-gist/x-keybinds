(define-module (notify)
               #:export (notify-send)
               #:use-module (console))

(define (notify-send-cmd title message)
  (string-append "notify-send '" title "' '" message "'"))

(define (notify-send title message)
  (let ((note (notify-send-cmd title message)))
    (exec-command note)))

