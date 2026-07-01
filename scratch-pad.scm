;; key words
;; #:keyword (can be compared using eq?)
#:my-name

;; bool
#f
#t

;; characters
#\t 
#\a  

;; Sexp (list)
(+ 1 (+ 1 1))

;; pairs 
'(1 . 2)
'(1 . (3 . 4))

;; lists = nested pairs
(car '(1 2 3))
(car '(1 . (2 . 3)))

(cdr '(1 2 3))
(cdr '(1 . (2 . 3)))

;; following will try to evaluate the list
;; by invoking the function `1`
;; (1 2)

;; evaluation
(+ 1 2 3)
(display "hello world")

;; list function
;; ' / quote is a macro
(list 1 2 3) ; (1 2 3)
'(1 2 3) ; (1 2 3)
(quote (1 2 3)) ; (1 2 3)
(cons* 1 (list 2 3)) ; (1 2 3)

;; list op : join two lists
(append (list 1 2) (list 3 4)) ; (1 2 3 4)

;; list with first element being a procedure
(list + 1 2 ) ; (#<procedure + (#:optional _ _ . _)> 1 2)

((car (list + 1 2 3)) 20 20) ; 40

;; quasi quotes, use ',' to unquote
`(,+ 1 2) ; (#<procedure + (#:optional _ _ . _)> 1 2)
`(+ 1 2)  ; (+ 1 2)


((car `(,+ 4 4)) 21 21) ; 42

;; splice unquote '@'
`(+ 1 2 ,(list 1 2 3)) ; (+ 1 2 (1 2 3))
'(+ 2 3 ,@(list 1 2 3)) ; (+ 2 3 (unquote-splicing (list 1 2 3)))

;; cons for pairs & list
(cons 1 2) ; (1 . 2)
'(1 . 2) ; (1 . 2)

;; functions
((lambda (a b) 
  (- a b)) 2 2) ; 0

(define substract (lambda (a b) (- a b)))
(substract 1 2) ; -1

(define (substract2 a b) (- a b))
(substract2 1 2) 

(define lst (list 1 2 3))
(map (lambda (n) (* n n)) lst) ; (1 4 9)

(use-modules (srfi srfi-1))
(fold + 0 lst) ; 6

(define (exponential a b) (+ b (* a a)))
(fold exponential 0 lst)

;; records
(use-modules (srfi srfi-9)
             (srfi srfi-9 gnu))

(define-record-type <employee>
  (make-employee name age salary)
  employee?
  (name employee-name)
  (age employee-age set-employee-age!)
  (salary employee-salary set-employee-salary!))

(set-record-type-printer! 
  <employee>
  (lambda (record port) 
  (format port 
          "~a, age: ~a, salary: ~a"
          (employee-name record)
          (employee-age record)
          (employee-salary record))))

(let ((emp1 (make-employee "ali hammad" 37 1000))
      (emp2  (make-employee "ali hammad" 37 1000)))
  (display emp1)
  (display emp2)
  (eq? emp1 emp2))
