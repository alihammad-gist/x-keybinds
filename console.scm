(define-module (console)
	       #:export (exec-command)
	       #:export (option->flag)
	       #:export (options->string)
	       #:use-module (ice-9 popen)
	       #:use-module (srfi srfi-26)
	       #:use-module ((ice-9 rdelim)))


;; Open the command pipe and read its entire stdout into a string
(define (exec-command cmd) 
  (let* ((port (open-input-pipe cmd))
	 (output (read-delimited "" port))) ; Reads until EOF	
    (catch 'system-error
	   (lambda () (close-pipe port))
	   (lambda (key . args) #f))
    (or output "")))


(define (shell-quote s)
  (string-append "'" (string-join (string-split s #\') "'\\''") "'"))

(define (option->flag opt)
  (let* ((raw   (car opt))
	 (name  (if (symbol? raw) (symbol->string raw) raw))
	 (value (cdr opt))
	 (dash  (if (= (string-length name) 1) "-" "--")))
    (cond
      ((eq? value #t) (string-append dash name))            ; boolean: -v / --verbose
      ((eq? value #f) "")                                    ; #f: omit entirely
      (else
	(let ((v (shell-quote (format #f "~a" value))))
	  (if (= (string-length name) 1)
	    (string-append dash name " " v)                 ; -o 'val'
	    (string-append dash name "=" v)))))))           ; --output='val'


(define (options->string options)
  (format #t "~a" options)
  (string-join (map (cut option->flag <>) options) " ")) 
