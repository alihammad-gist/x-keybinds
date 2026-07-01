(define-module (kitty)
	#:export (flatpak-run)
	#:export (flatpak-is-running)

  #:use-module (notify)
  #:use-module (ice-9 regex)
  #:use-module (console))

(define (launch-kitty) 
	(exec-command "nixGL kitty  sh -c 'tmux new-session -A -s main' > /dev/null 2>&1 &"))

(define (kitty-is-running)
	(let ((out (exec-command "ps aux")))
		(->bool (string-match "kitty sh -c tmux new-session -A -s main"))

