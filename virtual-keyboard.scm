(define-module (virtual-keyboard)
	#:export(vk/page-up)
	#:export(vk/page-down)
	#:export(vk/paste)
	#:export(vk/ctrl-tab)
	#:export(vk/ctrl-shift-tab)
	#:use-module(console))

(define (vk/page-down) 
	(exec-command "xvkbd -text '\\[Page_Down]'"))

(define (vk/page-up) 
	(exec-command "xvkbd -text '\\[Page_Up]'"))

(define (vk/paste)
	  (exec-command "sh -c 'sleep 0.1; xdotool keyup ctrl shift super; xdotool key --clearmodifiers --delay 40 ctrl+shift+v'"))

(define (vk/ctrl-tab)
	(exec-command "xdotool key --clearmodifiers ctrl+Tab"))

(define (vk/ctrl-shift-tab)
	(exec-command "xdotool key --clearmodifiers ctrl+shift+Tab"))


