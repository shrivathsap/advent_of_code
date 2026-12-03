import System.IO
import Data.List

convert 'r' = 0
convert 'o' = 1
convert 'y' = 2
convert 'g' = 3
convert 'b' = 4
convert 'v' = 5

travel prog current length
    |prog=="" = length
    |otherwise = travel (tail prog) (head prog) (length+new_dist)
    where
        new_dist
            |(convert $ head prog)>(convert current) = (convert $ head prog)-(convert current)
            |otherwise = 6+(convert $ head prog)-(convert current)

rearrange prog current rebuilt
    |prog=="" = rebuilt
    |elem current prog = rearrange [x | x<-prog, x/=current] current (rebuilt++[x | x<-prog, x==current])
    |otherwise = rearrange [x | x<-prog, x/=next_best] next_best rebuilt++[x | x<-prog, x==next_best]
    where
        letters = nub prog
        score x
            |(convert x)>(convert current) = (convert x)-(convert current)
            |otherwise = 6+(convert x)-(convert current)
        next_best = head $ sortBy (\x y -> compare (score x) (score y)) letters
            
main = do
    handle <- openFile "day02.txt" ReadMode
    contents <- hGetContents handle
    let
        prog = head $ lines contents
        new_prog = rearrange prog 'r' ""
    print(prog)
    print(travel prog 'r' 0)
    print(new_prog)
    print(travel (new_prog) 'r' 0)
