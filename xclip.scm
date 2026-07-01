(define-module (xclip)
	       #:export (primary-get)
	       #:export (clipboard-set!)

	       #:use-module(srfi srfi-13)
	       #:use-module (ice-9 textual-ports)
	       #:use-module (ice-9 popen)
	       #:use-module (console))

(define (clipboard-set! content)
  (let ((port (open-output-pipe "xclip -selection c")))
    (set-port-encoding! port "UTF-8")
    (display content)
    (put-string port content)
    (close-port port)))

(define (primary-get)
  (let ((content (exec-command "xclip -o --selection p")))
    (trim-last-newline content)))

(define (trim-last-newline str)
  (if (string-suffix? "\n" str)
    (substring str 0 (- (string-length str) 1))
    str))

