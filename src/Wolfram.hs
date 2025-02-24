{-
-- EPITECH PROJECT, 2025
-- B-FUN-400-LYN-4-1-wolfram-florian.reynaud
-- File description:
-- wolfram
-}

module Wolfram (wolfram, display) where
import Data.Bits (testBit)
import Conf (Conf, getRule, getLines, getWindow, getStart, getMove)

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

generateR :: Int -> [Cell] -> [Cell]
generateR rule (l:c:r:xs) = applyRule rule (l, c, r) : generateR rule (c:r:xs)
generateR _ _ = []

generateL :: Int -> [Cell] -> [Cell]
generateL rule (r:c:l:xs) = applyRule rule (l, c, r) : generateL rule (c:l:xs)
generateL _ _ = []

nextGen :: Int -> Gen -> Gen
nextGen rule (Gen left right) = case (left, right) of
    (l:ls, r:rs) -> Gen (generateL rule (r:l:ls)) (generateR rule (l:r:rs))
    _ -> Gen [] []

firstGen :: Gen
firstGen = Gen (repeat Dead) (Alive : repeat Dead)

wolfram :: Conf -> [Gen]
wolfram conf = iterate (nextGen $ getRule conf) firstGen

printGen :: Int -> Int -> Gen -> IO ()
printGen width move (Gen left right) =
    let leftString = reverse $ take (width `div` 2 + move) left
        rightString = take (width `div` 2 - move) right
    in putStrLn $ concat $ map show $ leftString ++ rightString

display :: Conf -> [Gen] -> IO ()
display conf gens =
    let takeGens = case getLines conf of
            Just n -> take n $ drop (getStart conf) gens
            Nothing -> drop (getStart conf) gens
    in mapM_ (printGen (getWindow conf) (getMove conf)) takeGens
