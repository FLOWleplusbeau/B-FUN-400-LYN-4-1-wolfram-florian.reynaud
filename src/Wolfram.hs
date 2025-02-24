module Wolfram (wolfram, display) where
import Data.Bits (testBit)
import Conf (Conf, getRule, getLines, getWindow, getStart)

data Cell = Alive | Dead deriving (Eq)

instance Show Cell where
    show Alive = "*"
    show Dead = " "

data Gen = Gen [Cell] [Cell]

cellValue :: Cell -> Int
cellValue Alive = 1
cellValue Dead = 0

neighborhoodToIndex :: (Cell, Cell, Cell) -> Int
neighborhoodToIndex (l, c, r) = 4 * cellValue l + 2 * cellValue c + cellValue r

applyRule :: Int -> (Cell, Cell, Cell) -> Cell
applyRule rule nhood = case testBit rule (neighborhoodToIndex nhood) of
    True -> Alive
    False -> Dead

generate :: Int -> [Cell] -> [Cell]
generate rule (l:c:r:xs) = applyRule rule (l, c, r) : generate rule (c:r:xs)
generate _ _ = []

nextGen :: Int -> Gen -> Gen
nextGen rule (Gen left right) =
    let (l:ls) = left
        (r:rs) = right
        newLeft = generate rule (reverse (r:l:ls))
        newRight = generate rule (l:r:rs)
    in Gen newLeft newRight

firstGen :: Gen
firstGen = Gen (repeat Dead) (Alive : repeat Dead)

wolfram :: Conf -> [Gen]
wolfram conf = iterate (nextGen $ getRule conf) firstGen

printGen :: Int -> Gen -> IO ()
-- printGen width (Gen left right) = putStrLn $ show ((reverse $ take 10 left) ++ (take 10 right))
printGen width (Gen left right) = putStrLn $ concat $ map show $ (reverse $ take (width `div` 2) left) ++ (take (width `div` 2) right)

display :: Conf -> [Gen] -> IO ()
display conf gens =
    let takeGens = take (getLines conf) $ drop (getStart conf) gens
    in mapM_ (printGen (getWindow conf)) takeGens
