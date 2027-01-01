
| Prime        | Old runtime | New runtime | Speedup  |
|--------------|-------------|-------------|----------|
| 100000007    | 26          | 14          | 1.857143 |
| 100000037    | 24          | 13          | 1.846154 |
| 100000039    | 25          | 16          | 1.562500 |
| 1000000007   | 89          | 54          | 1.648148 |
| 1000000009   | 80          | 50          | 1.600000 |
| 1000000021   | 89          | 51          | 1.745098 |
| 10000000019  | 241         | 137         | 1.759124 |
| 10000000033  | 246         | 159         | 1.547170 |
| 10000000061  | 227         | 151         | 1.503311 |
| 100000000003 | 699         | 409         | 1.709046 |
| 100000000019 | 726         | 396         | 1.833333 |
| 100000000057 | 691         | 383         | 1.804178 |

Introducing the next procedure theoretically would give a 2x speedup by omitting the unnecessary multiples of 2 checks after already determining the number isn't even from the first division by 2, however it also intrduces the new check for whether the input into next is equal to 2, therefore we don't achieve the full theoretical 2x speedup.
