#lang sicp

(define (fermat-test n)
  (define (try-it a)
    (cond
      [(= a 0) #t]
      [(= (expmod a n n) a) (try-it (- a 1))]
      [else #f]))
  (try-it (- n 1)))

(define (expmod base exp m)
  (cond
    [(= exp 0) 1]
    [(even? exp) (remainder (square (expmod base (/ exp 2) m)) m)]
    [else (remainder (* base (expmod base (- exp 1) m)) m)]))

(define (square x)
  (* x x))

(fermat-test 561)
(fermat-test 1105)
(fermat-test 1729)
(fermat-test 2465)
(fermat-test 2821)
(fermat-test 6601)
