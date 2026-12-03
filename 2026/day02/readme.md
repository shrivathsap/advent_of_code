Day 02 - Fulminating Farmland

So there's a robot following instructions. We have an infinite string of repeating `roygbv` and our robot has a program, for example `obvvb`. We start at the first `r` always and move to the next letter as indicated by the program. To go from a letter to itself is a distance of 6.

For the first part we should find the distance travelled. I converted the letters `roygbv` into numbers using a simple `convert` function. Look at the first letter, and a simple calculation tells me the distance I need to travel. Change the `current` character and recurse until the program is empty. This solves the first part.

For the second part, what we need to do is to rearrange the given program so that the robot always travels the farthest it possibly can from its current position. So, given that we start at `r`, we should rearrange it so that all the `r`s appear first and if there are no `r`s, then we should bring all the `v`s t the start, if there are no `v`s then the `b`s and so on. Repeat this logic until the program is sorted.

That's basically what my `rearrange` function does. To find the `next_best` letter I used the same scoring function as in the first part. Once rearranged, I calculated the new distance using the same function as the first part. Pretty easy once you figure out the logic.