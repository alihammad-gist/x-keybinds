(define-module (flatpak)
	#:export (flatpak-run)
	#:export (flatpak-is-running)

  #:use-module (notify)
  #:use-module (ice-9 regex)
  #:use-module (console))

(define (flatpak-run fqn)
	(let ((cmd (format #f "flatpak run ~a" fqn)))
		(exec-command cmd)))

(define (flatpak-is-running? fqn)
	(let ((running-list (exec-command "flatpak ps")))
		(->bool (string-match fqn running-list))))
