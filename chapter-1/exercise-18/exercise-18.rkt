#lang sicp

(define (double x)
  (+ x x))

(define (halve x)
  (/ x 2))

(define (fast-mltp a b k)
  (cond
    [(= b 0) k]
    [(even? b) (fast-mltp (double a) (halve b) k)]
    [else (fast-mltp a (- b 1) (+ k a))]))
