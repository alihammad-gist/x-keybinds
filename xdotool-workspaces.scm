(define-module (xdotool-workspaces)
							 #:use-module (console)
							 #:use-module (notify)
							 #:use-module (xdotool-core)
							 #:export (switch-workspace-left)
							 #:export (switch-workspace-right)
							 #:export (switch-workspace-number))

(define (switch-workspace relative-num)
	(lambda () 
		(let* ((active-workspace (get-active-workspace))
					 (new-workspace (+ active-workspace relative-num)))
			(if (valid-workspace? new-workspace) 
				(exec-command 
					(format #f "xdotool set_desktop ~a" new-workspace))
				#f))))

(define (switch-workspace-number num)
	(if (valid-workspace? num) 
		(exec-command 
			(format #f "xdotool set_desktop ~a" num))
		(begin
			(notify-send
				(format #f "Couldnt move to invalid workspace ~num" num))
			#f)))

(define switch-workspace-left (switch-workspace -1))
(define switch-workspace-right (switch-workspace 1))
