#lang sicp

(define (double x)
  (+ x x))

(define (halve x)
  (/ x 2))

(define (fast-mltp a b)
  (cond
    [(or (= b 0) (= a 0)) 0]
    [(= b 1) a]
    [(even? b) (fast-mltp (double a) (halve b))]
    [else (+ a (fast-mltp a (- b 1)))]))
