#!/usr/bin/env /home/ali/.nix-profile/bin/guile
!#

(add-to-load-path (dirname (current-filename)))

(use-modules (mode-state)
	     (ice-9 match)
	     (sxml simple))

;; color palette
(define alert-bg "#b3045c")
(define alert-fg "white")

(define warn-bg "#b85d0d")
(define warn-fg "white")

(define info-bg "#068f06")
(define info-fg "white")

(define (root-elem label markup)
  (match (string-downcase label)
	 ("normal" 
	  `(span (@ (color ,info-fg) (bgcolor ,info-bg)) 
		 ,markup))
	 ("paste"
	  `(span (@ (color ,alert-fg) (bgcolor ,alert-bg)) 
		 ,markup))
	 ("copy"
	  `(span (@ (color ,warn-fg) (bgcolor ,warn-bg)) 
		 ,markup))
	 (_
	  `(span (@ (color ,warn-fg) (bgcolor ,warn-bg)) 
		 ,markup))))

(define (label-elem mode-label)
  `(span (@ (line-height "1.0"))
	 (b ,(string-append " " mode-label " "))))
	  

(define (pango mode-label)
  (sxml->xml (root-elem mode-label (label-elem mode-label))))

(display "<executor.markup.true>")
(pango (get-mode))

