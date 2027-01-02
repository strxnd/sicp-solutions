#lang sicp

(define (make-interval a b)
  (cons a b))

(define (upper-bound x)
  (cdr x))

(define (lower-bound x)
  (car x))

; The minimum value for the interval should be the lower bound of the first interval minus the upper bound of the second and the maximum value of the interval would be the upper bound of the first minus the lower bound of the second.

(define (sub-interval x y)
  (make-interval (- (lower-bound x) (upper-bound y)) (- (upper-bound x) (lower-bound y))))
