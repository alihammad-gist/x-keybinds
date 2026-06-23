(define-module (console)
	       #:export (exec-command)
	       #:use-module (ice-9 popen)
	       #:use-module ((ice-9 rdelim)))


;; Open the command pipe and read its entire stdout into a string
(define (exec-command cmd) 
	(let* ((port (open-input-pipe cmd))
				 (output (read-delimited "" port))) ; Reads until EOF	
		(catch 'system-error
					 (lambda () (close-pipe port))
					 (lambda (key . args) #f))
		(or output "")))

