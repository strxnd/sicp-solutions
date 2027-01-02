#lang sicp

(define (cons a b)
  (* (expt 2 a) (expt 3 b)))

(define (car c)
  (define (helper result counter)
    (if (= (remainder result 2) 0)
        (helper (/ result 2) (+ counter 1))
        counter))
  (helper c 0))

(define (cdr c)
  (define (helper result counter)
    (if (= (remainder result 3) 0)
        (helper (/ result 3) (+ counter 1))
        counter))
  (helper c 0))
