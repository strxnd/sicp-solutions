The order of growth is Θ(n^5) since there are 5 different types of coins and each operation recursively branches out into coin checks for all 5 different kinds of coins.

The space complexity is Θ(n) since at any given point of the program, the already calculated procedures are freed out of memory and the longest possible path to the final result will only be n long.
