#lang sicp

(define tolerance 0.00001)

(define (fixed-point f first-guess)
  (define (close-enough? v1 v2)
    (< (abs (- v1 v2)) tolerance))
  (define (try guess)
    (let ([next (f guess)])
      (if (close-enough? guess next)
          next
          (try next))))
  (try first-guess))

(define (average x y)
  (/ (+ x y) 2))

(define (average-damp f)
  (lambda (x) (average x (f x))))

(define (compose f g)
  (lambda (x) (f (g x))))

(define (repeated f n)
  (define (helper i g)
    (if (= i 1)
        g
        (helper (- i 1) (compose f g))))
  (helper n f))

(define (nth-root n x)
  (define damp-count (floor (log n 2)))
  (fixed-point ((repeated average-damp damp-count) (lambda (y) (/ x (expt y (- n 1))))) 1.0))
