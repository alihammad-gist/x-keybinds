(define-module (recfile-core-cli)
	       #:export(recsel)
	       #:export(recins)
	       #:use-module(recfile-core-parser)
	       #:use-module (srfi srfi-26)
	       #:use-module (srfi srfi-1)
	       #:use-module(console))

(define (recsel options database)
  (let* ((cmd (format #f "recsel ~a ~a" 
		      (options->string options)
		      database))
	 (output (exec-command cmd)))
    (display cmd) (newline)
    (if (eof-object? output) '()
      (parse-recsel-output output))))

(define (recins record options database)
  (let* ((rec-opts (record-to-options record))
	 (all-opts (concatenate `(() ,options ,rec-opts)))
	 (cmd (format #f "recins ~a ~a" 
		      (options->string all-opts)
		      database)))
    (format #t "\ncommand: ~a\n" cmd)
    (exec-command cmd)))

(define (record-to-options record)
  (concatenate (map (lambda (field)
		      `(("f" . ,(car field))
			("v" . ,(cdr field))))
		    record)))

