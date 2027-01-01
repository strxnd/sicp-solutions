```
(gcd 206 40)

(= 40 0)
#f

(gcd 40 (remainder 206 40))

(= (remainder 206 40) 0)
(= 6 0)
#f

(gcd (remainder 206 40)
     (remainder 40 (remainder 206 40)))

(= (remainder 40 (remainder 206 40)) 0)
(= (remainder 40 6) 0)
(= 4 0)
#f

(gcd (remainder 40 (remainder 206 40))
     (remainder (remainder 206 40)
                (remainder 40 (remainder 206 40))))

(= (remainder (remainder 206 40)
              (remainder 40 (remainder 206 40))) 0)
(= (remainder 6 (remainder 40 6)) 0)
(= (remainder 6 4) 0)
(= 2 0)
#f

(gcd (remainder (remainder 206 40)
                (remainder 40 (remainder 206 40)))
     (remainder (remainder 40 (remainder 206 40))
                (remainder (remainder 206 40)
                           (remainder 40 (remainder 206 40)))))

(= (remainder (remainder 40 (remainder 206 40))
              (remainder (remainder 206 40)
                         (remainder 40 (remainder 206 40)))) 0)
(= (remainder (remainder 40 6)
              (remainder 6 (remainder 40 6))) 0)
(= (remainder 4 (remainder 6 4)) 0)
(= (remainder 4 2) 0)
(= 0 0)
#t

(remainder (remainder 206 40)
           (remainder 40 (remainder 206 40)))
(remainder 6 (remainder 40 6))
(remainder 6 4)
2
```
