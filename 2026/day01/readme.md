Day 01 - Dusty Shed

It's time for this year's Advent of Code. This first puzzle was quite simple, but turns out that after almost a year of not using Haskell (life happens) I've forgotten quite a bit, so my code is probably not the best.

We are given a list of numbers and basically we need to count how often each number appears. For the first part, we take the three most frequent numbers and multiply, for the second part, the three least frequent numbers.

First I read the input into a list, then I created an empty `Data.Map` object. Using our old friends `foldl` and `insertWith` I kept adding to this empty map. Then I converted the map to a list using `Map.toList`, then sorted it by comparing the second coordinates. Finally, `take 3 $ reverse` for the first part and `take 3` for the second part gives me the numbers on the terminal and I multiplied them at the command line.