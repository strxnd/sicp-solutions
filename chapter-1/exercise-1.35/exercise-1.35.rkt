#lang sicp

; The golden ratio, Φ is defined as Φ = 1 + 1 / Φ. If we get the fixed point of that function, that means that we've found a value for Φ that makes Φ and 1 + 1 / Φ equivalent, and have hence found a valid value of Φ as per its definition.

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

(define golden-ratio (fixed-point (lambda (x) (+ 1 (/ 1 x))) 1.0))
