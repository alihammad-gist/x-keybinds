(define-module (registers)
							 #:use-module (ice-9 textual-ports)
							 #:use-module (ice-9 popen)
							 #:use-module (ice-9 format)
							 #:use-module (console)

							 #:export (write-primary-to-register)
							 #:export (read-register))

(define registers
	(format #f "~a/.cache/xbindkeys-registers"
					(getenv "HOME")))

(define (register index)
	(format #f "~a/~a" registers index))

;; intitialize registers directory
(if (not (file-exists? registers))
	(mkdir registers))

;; intialize registers
(let loop ((index 1))
	(if (<= index 5)
		(begin
			(if (not (file-exists? (register index)))
				(close-port (open-file (register index) "a")))
			(loop (+ index 1)))))

;; write content to the register's file 
(define (write-register index content) 
	(if (file-exists? (register index))
		(call-with-output-file 
			(register index) 
			(lambda (port) 
				(display content port)))
		(display "register file not found")))

;; read content's form registers file
(define (read-register index) 
	(call-with-input-file (register index) get-string-all))

;; put primary clipboard's content in register
(define (write-primary-to-register index)
	(let ((content (exec-command "xclip -o --selection p")))
		(write-register index content)))

;; put register's content in primary keyboard
(define (write-register-to-primary index)
	(let ((content (read-register index))
				(port (open-output-pipe "xclip -selection p")))
		(set-port-encoding! port "UTF-8")
		(display content)
		(put-string port content)
		(close-port port)))

(write-register-to-primary 4)
