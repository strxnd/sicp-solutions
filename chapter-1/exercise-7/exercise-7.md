Numbers that are smaller than the chosen precision of the `good-enough?` procedure will not have their roots precisely calculated since the iteration could reach an approximiation many place values larger than the actual value.

For example (assume `good-enough?`'s tolerance is 0.001'):

`0.000000001` - numbers that are 0.001 away from this number include 0.001000001, which in comparision is much much larger than the original number.

With large numbers the problem arises with capabilities of computers. They are limited in the arithmetic they can perform, so super large numbers beyond what the CPU's bit architecture can handle will just fail.

For example:

`18,446,744,073,709,551,615` - the program crashes due to the CPU not being able to handle such a large integer
