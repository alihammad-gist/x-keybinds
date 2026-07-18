(define-module (xdotool-moving-windows)
							 #:use-module (console)
							 #:use-module (notify)
							 #:use-module (xdotool-core)
							 #:use-module (xdotool-workspaces)
							 #:use-module (ice-9 regex)
							 #:use-module (ice-9 format)

							 #:export (move-window-to-workspace)
							 #:export (move-window-to-right-workspace)
				       #:export	(move-window-to-left-workspace))

(define (move-to-relative-workspace relative-position)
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
	(move-to-relative-workspace 1))

(define move-window-to-left-workspace
	(move-to-relative-workspace -1))

(define (move-window-to-workspace workspace-number)
	(if (valid-workspace? workspace-number)
		(let* ((active-window (get-active-window))
					(cmd-templ "xdotool set_desktop_for_window ~a ~a")
					(cmd (format #f cmd-templ active-window workspace-number)))
			(format #t "~a\n" cmd)
			(exec-command cmd)
			(focus-window active-window))
		(notify-send (format #f "Invalid workspace: ~a" workspace-number))))

