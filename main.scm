(define-module 
  (main)
  #:use-module (notify)
  #:re-export (notify-send)

  #:use-module (xdotool-moving-windows)
  #:re-export (move-window-to-right-workspace)
  #:re-export (move-window-to-left-workspace)

  #:use-module (xdotool-workspaces)
  #:re-export (switch-workspace-right)
  #:re-export (switch-workspace-left))

