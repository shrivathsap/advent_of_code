import System.IO
import Data.Map (Map)
import qualified Data.Map as Map
import Data.List

count_nums :: [String] -> Map String Int
count_nums nums =
    let
        counts = Map.fromList []
        increment map x = Map.insertWith (+) x 1 map
    in
        foldl increment counts nums


main = do
    handle <- openFile "day01.txt" ReadMode
    contents <- hGetContents handle
    let
        ids = lines contents --list of strings
        top_three = take 3 $ reverse $ sortBy (\(_, a) (_, b) -> compare a b) $ Map.toList $ count_nums ids
        bottom_three = take 3 $ sortBy (\(_, a) (_, b) -> compare a b) $ Map.toList $ count_nums ids
    print(top_three)
    print(bottom_three)