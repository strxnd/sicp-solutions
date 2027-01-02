#lang sicp

(define (make-point x y)
  (cons x y))

(define (x-point p)
  (car p))

(define (y-point p)
  (cdr p))

(define (make-rectangle p1 p2 p3 p4)
  (cons (cons p1 p2) (cons p3 p4)))

(define (p1-rectangle rect)
  (car (car rect)))

(define (p2-rectangle rect)
  (cdr (car rect)))

(define (p3-rectangle rect)
  (car (cdr rect)))

(define (p4-rectangle rect)
  (cdr (cdr rect)))

(define (hor-length-rect rect)
  (abs (- (x-point (p1-rectangle rect)) (x-point (p2-rectangle rect)))))

(define (vert-length-rect rect)
  (abs (- (y-point (p1-rectangle rect)) (y-point (p3-rectangle rect)))))

(define (rect-area rect)
  (* (hor-length-rect rect) (vert-length-rect rect)))

(define (rect-perimeter rect)
  (+ (* 2 (hor-length-rect rect)) (* 2 (vert-length-rect rect))))
