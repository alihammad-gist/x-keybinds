(define-module (recfile-registers)
	       #:export (register-get)
	       #:export (register-put)
	       #:use-module (srfi srfi-1)
	       #:use-module (console)
	       #:use-module (recfile-core-cli))


(define register-db "/home/ali/.xbindkeys/data/registers.rec")

;; initialize current registers 
(if (not (file-exists? register-db))
  (begin 
    (exec-command (string-append "touch " register-db))
    (call-with-output-file 
      register-db 
      (lambda (port) 
	(display "%rec: Register\n" port) 
	(display "%typedef: Name_t regexp /^[1-9a-z]$/\n" port) ;; register name is single char
	(display "%type: Name Name_t\n" port)
	(display "%key: Name\n" port)
	(display "%mandatory: Name\n" port)
	(display "%mandatory: Content\n" port)
	))))

(define (register-put name content)
  (let* ((expression (if (eq? (register-get name) #f) '() 
		       `(("expression" . ,(string-append "Name = \"" name "\"")))))
	 (options (concatenate
		    `((("type" . "Register")) ,expression))))
    (format #t "\noptions: ~a\n" options)
    (recins `(("Name" . ,name)
	      ("Content" . ,content)) 
	    options
	    register-db)))

(define (register-get name)
  (let ((output (recsel `(("type" . "Register")
	    ("expression" . ,(string-append "Name = \"" name "\"")))
	  register-db)))
    (if (null? output) 
      #f
      (assoc-ref 
	(car output) ;; get the first record from recsel output
	"Content")))) ;; get the Content field
