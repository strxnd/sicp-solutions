#lang sicp

(define (iterative-improve good-enough? improve)
  (lambda (initial-guess)
    (let iterate ([guess initial-guess])
      (if (good-enough? guess)
          guess
          (iterate (improve guess))))))

(define (average x y)
  (/ (+ x y) 2))

(define (square x)
  (* x x))

(define (sqrt x)
  (define (good-enough? guess)
    (< (abs (- (square guess) x)) 0.001))
  (define (improve guess)
    (average guess (/ x guess)))
  ((iterative-improve good-enough? improve) 1.0))

(define tolerance 0.00001)

(define (fixed-point f first-guess)
  (define (close-enough? v1 v2)
    (< (abs (- v1 v2)) tolerance))
  ((iterative-improve (lambda (guess) (close-enough? guess (f guess))) f) first-guess))
