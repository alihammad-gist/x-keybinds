(define-module (mode-state)
							 #:export (set-mode!)
							 #:export (get-mode)
							 #:use-module (srfi srfi-1)
							 #:use-module (console)
							 #:use-module (recfile-core-cli))

(define modes-db "/home/ali/.xbindkeys/data/modes.rec")


;; initialize mode file
(if (not (file-exists? modes-db))
  (begin 
    (exec-command (string-append "touch " modes-db))
    (call-with-output-file 
      modes-db 
      (lambda (port) 
	(display "%rec: Mode\n" port) 
	(display "%typedef: Name_t line\n" port) ;; register name is single char
	(display "%typedef: Id_t int\n" port) ;; register name is single char
	(display "%type: Name Name_t\n" port)
	(display "%type: Id Id_t\n" port)
	(display "%key: Id\n" port)
	(display "%mandatory: Name\n" port)
	(display "%mandatory: Id\n" port)
	(newline port)
	(display "Id: 0\n" port)
	(display "Name: Normal\n" port)
	))))

(define (set-mode! mode-name) 
	(let  ((options '(("expression" . "Id = 0")
										("type" . "Mode"))))
		(recins `(("Name" . ,mode-name)
							("Id" . "0")) options modes-db)))

(define (get-mode)
	(let*  ((options `(("expression" . "Id = 0")
										 ("type" . "Mode")))
					(output (recsel options modes-db)))
		(if (null? output)
			#f
			(assoc-ref (car output) "Name"))))

