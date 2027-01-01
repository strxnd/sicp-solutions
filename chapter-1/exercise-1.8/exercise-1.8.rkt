#lang sicp

(define (cbrt-iter guess x)
  (if (good-enough? guess x)
      guess
      (cbrt-iter (improve guess x) x)))

(define (improve guess x)
  (/ (+ (/ x (square guess)) (* 2 guess)) 3))

(define (square x)
  (* x x))

(define (good-enough? guess x)
  (and (< (/ (improve guess x) guess) 1.00000000001) (> (/ (improve guess x) guess) 0.99999999999)))

(define (cbrt x)
  (cbrt-iter 1.0 x))

(cbrt 27)
(cbrt 169)
