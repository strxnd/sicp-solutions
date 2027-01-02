#lang sicp

(define (make-point x y)
  (cons x y))

(define (x-point p)
  (car p))

(define (y-point p)
  (cdr p))

(define (make-segment start end)
  (cons start end))

(define (start-segment s)
  (car s))

(define (end-segment s)
  (cdr s))

(define (make-rectangle diagonal-1 diagonal-2)
  (cons diagonal-1 diagonal-2))

(define (diagonal-1 rect)
  (car rect))

(define (diagonal-2 rect)
  (cdr rect))

(define (hor-length-rect rect)
  (abs (- (x-point (start-segment (diagonal-1 rect))) (x-point (start-segment (diagonal-2 rect))))))

(define (vert-length-rect rect)
  (abs (- (y-point (start-segment (diagonal-1 rect))) (y-point (end-segment (diagonal-2 rect))))))

(define (rect-area rect)
  (* (hor-length-rect rect) (vert-length-rect rect)))

(define (rect-perimeter rect)
  (+ (* 2 (hor-length-rect rect)) (* 2 (vert-length-rect rect))))
