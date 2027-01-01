#lang sicp

(define (filtered-accumulate filter-procedure combiner null-value term a next b)
  (if (> a b)
      null-value
      (if (filter-procedure a)
          (combiner (term a)
                    (filtered-accumulate filter-procedure combiner null-value term (next a) next b))
          (filtered-accumulate filter-procedure combiner null-value term (next a) next b))))

(define (prime? n)
  (and (>= n 2) (= n (smallest-divisor n))))

(define (smallest-divisor n)
  (find-divisor n 2))

(define (find-divisor n test-divisor)
  (cond
    [(> (square test-divisor) n) n]
    [(divides? test-divisor n) test-divisor]
    [else (find-divisor n (next test-divisor))]))

(define (divides? a b)
  (= (remainder b a) 0))

(define (square x)
  (* x x))

(define (next x)
  (if (= x 2)
      3
      (+ x 2)))

(define (sum-prime-squares a b)
  (filtered-accumulate prime? + 0 identity a inc b))
