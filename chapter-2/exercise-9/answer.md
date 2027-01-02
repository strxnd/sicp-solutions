# Exercise 2.9

$$
X = [a,b], \qquad Y = [c,d]
$$

$$
w(Z) = \frac{\operatorname{upper}(Z) - \operatorname{lower}(Z)}{2}
$$

$$
w(X) = \frac{b-a}{2}, \qquad w(Y) = \frac{d-c}{2}
$$

## Addition

$$
\begin{aligned}
w(X+Y)
&= \frac{(b+d)-(a+c)}{2} \\
&= \frac{b+d-a-c}{2} \\
&= \frac{b-a+d-c}{2} \\
&= \frac{b-a}{2} + \frac{d-c}{2} \\
&= w(X) + w(Y) \quad \square
\end{aligned}
$$

## Subtraction

$$
\begin{aligned}
w(X-Y)
&= \frac{(b-c)-(a-d)}{2} \\
&= \frac{b-c-a+d}{2} \\
&= \frac{b-a+d-c}{2} \\
&= \frac{b-a}{2} + \frac{d-c}{2} \\
&= w(X) + w(Y) \quad \square
\end{aligned}
$$

## Multiplication

$$
w([1,2]) = w([2,3]) = \frac{1}{2}
$$

$$
\begin{aligned}
w([1,2] \cdot [2,3]) &\ne w([2,3] \cdot [2,3]) \\
w([2,6]) &\ne w([4,9]) \\
\frac{6-2}{2} &\ne \frac{9-4}{2} \\
\frac{4}{2} &\ne \frac{5}{2} \\
2 &\ne \frac{5}{2} \quad \square
\end{aligned}
$$

## Division

$$
\begin{aligned}
w\left(\frac{[1,2]}{[2,3]}\right)
&\ne w\left(\frac{[2,3]}{[2,3]}\right) \\
w\left(\left[\frac{1}{3},1\right]\right)
&\ne w\left(\left[\frac{2}{3},\frac{3}{2}\right]\right) \\
\frac{1-\frac{1}{3}}{2}
&\ne \frac{\frac{3}{2}-\frac{2}{3}}{2} \\
\frac{\frac{2}{3}}{2}
&\ne \frac{\frac{5}{6}}{2} \\
\frac{1}{3} &\ne \frac{5}{12} \quad \square
\end{aligned}
$$
