#lang sicp

(define (cons x y)
  (lambda (m) (m x y)))

(define (car z)
  (z (lambda (p q) p)))

; cdr substitution model
; (cdr (cons 1 2))
; (cdr (lambda (m) (m 1 2)))
; ((lambda (m) (m 1 2)) (lambda (p q) q))
; ((lambda (p q) q) 1 2)
; 2
(define (cdr z)
  (z (lambda (p q) q)))

(car (cons 1 2))

(cdr (cons 1 2))
