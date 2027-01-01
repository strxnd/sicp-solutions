#lang sicp

(define (nontrivial-root? x m)
  (and (not (= x 1)) (not (= x (- m 1))) (= (remainder (square x) m) 1)))

(define (checked-square x m)
  (if (nontrivial-root? x m)
      0
      (remainder (square x) m)))

(define (expmod base exp m)
  (cond
    [(= exp 0) 1]
    [(even? exp) (checked-square (expmod base (/ exp 2) m) m)]
    [else (remainder (* base (expmod base (- exp 1) m)) m)]))

(define (miller-rabin-test n)
  (define (try-it a)
    (= (expmod a (- n 1) n) 1))
  (try-it (+ 1 (random (- n 1)))))

(define (fast-prime? n times)
  (cond
    [(< n 2) #f]
    [(= times 0) #t]
    [(miller-rabin-test n) (fast-prime? n (- times 1))]
    [else #f]))

(define (square x)
  (* x x))

(fast-prime? 1009 10)
(fast-prime? 561 10)
