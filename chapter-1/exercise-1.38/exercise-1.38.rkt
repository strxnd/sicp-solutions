#lang sicp

(define (cont-frac n d k)
  (define (iter i result)
    (if (= i 0)
        result
        (iter (- i 1) (/ (n i) (+ (d i) result)))))
  (iter k 0))

(define (e-after-2 k)
  (if (= (modulo k 3) 0)
      (* 2 (+ (/ k 3) 1))
      1))

(define (e-d k)
  (if (or (= k 1) (= k 2))
      k
      (e-after-2 (- k 2))))

(+ 2 (cont-frac (lambda (i) 1.0) e-d 100))
