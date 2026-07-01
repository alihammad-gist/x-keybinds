(define-module (recfile-core-parser)
               #:export (parse-recsel-output)
               #:use-module (ice-9 rdelim)
               #:use-module (ice-9 regex)
               #:use-module (srfi srfi-13))

(define field-rx
  (make-regexp "^([a-zA-Z%][a-zA-Z0-9_]*):[ \t]?(.*)$"))

(define (blank-line? s)
  (string-every char-whitespace? s))

;; Parse a port into a list of records.
;; A record is an alist of (name . value), strings, order + duplicates preserved.
(define (parse-recfile port)
  (let loop ((line (read-line port))
             (current '())     ; fields of current record, reversed
             (records '()))    ; completed records, reversed
    (cond
      ((eof-object? line)
       (reverse (if (null? current) records (cons (reverse current) records))))

      ;; comment: line ignored, does NOT separate records
      ((and (> (string-length line) 0) (char=? (string-ref line 0) #\#))
       (loop (read-line port) current records))

      ;; blank line: record separator
      ((blank-line? line)
       (if (null? current)
         (loop (read-line port) '() records)
         (loop (read-line port) '() (cons (reverse current) records))))

      ;; continuation: "+" then one optional blank, joined with newline
      ((and (> (string-length line) 0) (char=? (string-ref line 0) #\+))
       (let* ((rest (substring line 1))
              (rest (if (and (> (string-length rest) 0)
                             (or (char=? (string-ref rest 0) #\space)
                                 (char=? (string-ref rest 0) #\tab)))
                      (substring rest 1)
                      rest)))
         (if (null? current)
           (loop (read-line port) current records)  ; stray "+", ignore
           (let ((fld (car current)))
             (loop (read-line port)
                   (cons (cons (car fld) (string-append (cdr fld) "\n" rest))
                         (cdr current))
                   records)))))

      ;; field line
      (else
        (let ((m (regexp-exec field-rx line)))
          (if m
            (loop (read-line port)
                  (cons (cons (match:substring m 1) (match:substring m 2)) current)
                  records)
            (loop (read-line port) current records)))))))  ; unrecognized, skip

(define (parse-recsel-output output) 
 (call-with-input-string output parse-recfile)) 

