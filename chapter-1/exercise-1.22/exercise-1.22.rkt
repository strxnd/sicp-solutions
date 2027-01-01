#lang sicp

(define (search-for-primes lower upper)
  (cond
    [(> lower upper) '()]
    [(even? lower) (search-for-primes (+ lower 1) upper)]
    [else
     (timed-prime-test lower)
     (search-for-primes (+ lower 2) upper)]))

(define (timed-prime-test n)
  (newline)
  (display n)
  (start-prime-test n (runtime)))

(define (start-prime-test n start-time)
  (if (prime? n)
      (report-prime (- (runtime) start-time))))

(define (report-prime elapsed-time)
  (display " *** ")
  (display elapsed-time))

(define (prime? n)
  (= n (smallest-divisor n)))

(define (smallest-divisor n)
  (find-divisor n 2))

(define (find-divisor n test-divisor)
  (cond
    [(> (square test-divisor) n) n]
    [(divides? test-divisor n) test-divisor]
    [else (find-divisor n (+ test-divisor 1))]))

(define (divides? a b)
  (= (remainder b a) 0))

(define (square x)
  (* x x))

;; (search-for-primes 100000000 100000200)
;; (search-for-primes 1000000000 1000000200)
;; (search-for-primes 10000000000 10000000200)
(search-for-primes 100000000000 100000000200)
