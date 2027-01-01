#lang sicp

(define dx 0.00001)

(define (smooth f)
  (lambda (x) (/ (+ (f (- x dx)) (f x) (f (+ x dx))) 3)))

(define (compose f g)
  (lambda (x) (f (g x))))

(define (repeated f n)
  (define (helper i g)
    (if (= i 1)
        g
        (helper (- i 1) (compose f g))))
  (helper n f))

(define (n-fold n)
  (repeated smooth n))
