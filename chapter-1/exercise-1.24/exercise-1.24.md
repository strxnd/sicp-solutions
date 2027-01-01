
| Prime   | Fermat runtime |
|---------|----------------|
| 1009    | 14             |
| 1013    | 40             |
| 1019    | 17             |
| 1000003 | 28             |
| 1000033 | 25             |
| 1000037 | 28             |

Primes near 10^6 take around twice the amount of time to compute as primes near 10^3. This is because if we take the logs of 1000 and 1000^2:

```latex
log(1000) = 3
log(1000^2) = 2 * log(1000) = 6
```

Notice that the log of 10^6 is twice that of the log of 1000.
