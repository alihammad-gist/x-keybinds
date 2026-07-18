(define-module (xdotool-core) 
							 #:use-module (ice-9 format)
							 #:use-module (ice-9 regex)
							 #:use-module (console)
							 #:export (get-workspace-for-window)
							 #:export (focus-window)
							 #:export (get-workspaces-count)
							 #:export (get-active-workspace)
							 #:export (get-active-window)
							 #:export (valid-workspace?)
							 #:export (get-window-under-cursor))

(define (get-workspace-for-window window) 
	(string->number 
		(string-trim-right 
			(exec-command 
				(format #f "xdotool get_desktop_for_window ~a" window)))))

(define (get-active-workspace)
	(string->number 
		(string-trim-right 
			(exec-command "xdotool get_desktop"))))

(define (get-active-window)
		(string-trim-both
			(exec-command "xdotool getactivewindow")))

(define (get-window-under-cursor)
	(let* ((output (exec-command "xdotool getmouselocation"))
				 (matches (string-match "window: ?([0-9]+)" output)))
		(if matches 
			(match:substring matches 1)
			#f)))

(define (focus-window window)
	(let ((cmd-templ "xdotool windowactivate ~a"))
		(exec-command (format #f cmd-templ window))))

(define (get-workspaces-count) 
	(string->number 
		(string-trim-right 
			(exec-command "xdotool get_num_desktops"))))

(define (valid-workspace? workspace) 
	(let ((first-workspace 0)
		(last-workspace (- (get-workspaces-count) 1)))
		(and
			(>= workspace first-workspace)
			(<= workspace last-workspace))))
