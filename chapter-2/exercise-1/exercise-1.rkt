#lang sicp

(define (make-rat n d)
  (if (or (and (negative? n) (positive? d)) (and (positive? n) (positive? d)))
      (cons n d)
      (cons (* -1 n) (* -1 d))))
