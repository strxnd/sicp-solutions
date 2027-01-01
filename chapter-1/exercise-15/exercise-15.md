```
(sine 12.15)
(p (sine 4.05))
(p (p (sine 1.35)))
(p (p (p (sine 0.45))))
(p (p (p (p (sine 0.15)))))
(p (p (p (p (p (sine 0.05))))))
(p (p (p (p (p 0.05)))))
(p (p (p (p 0.1495))))
(p (p (p 0.4351345505)))
(p (p 0.9758465332))
(p -0.7895631147)
-0.3998034564
```

1. Procedure p is applied 5 times for `(sine 12.15)`.
2. Mathematical derivation:

```
a(1/3)^k < 0.1
(1/3)^k < 0.1/a
log_1/3 (0.1/a) = k
log_1/3 (0.1) - log_1/3 (a) = k
```

Therefore the space time complexity of the process is: Θ(log a)
