#lang sicp

(define (compose f g)
  (lambda (x) (f (g x))))

(define (repeated f n)
  (define (helper i g)
    (if (= i 1)
        g
        (helper (- i 1) (compose f g))))
  (helper n f))

(define (square x)
  (* x x))

((repeated square 2) 5)
