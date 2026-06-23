(define-module (xdotool-moving-windows)
							 #:use-module (console)
							 #:use-module (xdotool-core)
							 #:use-module (ice-9 regex)
							 #:use-module (ice-9 format)

							 #:export (move-window-to-right-workspace)
				       #:export	(move-window-to-left-workspace))

(define (move-window-to-workspace relative-position)
	(lambda () 
		(let* ((window (get-window-under-cursor))
					 (workspace-number (+ (get-workspace-for-window window) relative-position))
					 (cmd-templ "xdotool set_desktop_for_window ~a ~a")
					 (cmd (format #f cmd-templ window workspace-number)))
			(if (valid-workspace? workspace-number)
				(begin
					(format #t "~a\n" cmd)
					(exec-command cmd)
					(focus-window window)
					#t
					)
				#f))))

(define move-window-to-right-workspace
	(move-window-to-workspace 1))

(define move-window-to-left-workspace
	(move-window-to-workspace -1))

