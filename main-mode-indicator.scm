#!/usr/bin/env guile
-e main -s
!#

(add-to-load-path (dirname (current-filename)))

(define (main args)
  (display "Hello from the executable Guile script!")
  (newline))

