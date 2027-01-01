#lang sicp

(define (sqrt-iter guess x)
  (if (good-enough? guess x)
      guess
      (sqrt-iter (improve guess x) x)))

(define (improve guess x)
  (average guess (/ x guess)))

(define (average x y) 
  (/ (+ x y) 2))

(define (good-enough? guess x)
  (and (< (/ (improve guess x) guess) 1.00001) (> (/ (improve guess x) guess) 0.99999)))

(define (sqrt x)
  (sqrt-iter 1.0 x))

(sqrt 0.00001)
(sqrt 99999999999999999999999999999999999999999999999999999999999999999999)
