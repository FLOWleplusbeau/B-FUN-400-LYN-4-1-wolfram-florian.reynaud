{-
-- EPITECH PROJECT, 2025
-- B-FUN-400-LYN-4-1-wolfram-florian.reynaud
-- File description:
-- wolfram
-}

module Wolfram (wolfram, display) where
import Data.List (tails)
import Conf (Conf)

data Cell = Alive | Dead deriving (Eq)

instance Show Cell where
    show Alive = "*"
    show Dead = " "

rule110 :: (Cell, Cell, Cell) -> Cell
rule110 (Alive, Alive, Alive) = Dead
rule110 (Alive, Alive, Dead) = Alive
rule110 (Alive, Dead, Alive) = Alive
rule110 (Alive, Dead, Dead) = Dead
rule110 (Dead, Alive, Alive) = Alive
rule110 (Dead, Alive, Dead) = Alive
rule110 (Dead, Dead, Alive) = Alive
rule110 (Dead, Dead, Dead) = Dead

nextGen :: Cell -> [Cell] -> [Cell]
nextGen def xs = zipWith3 (\l c r -> rule110 (l, c, r)) (def : xs) xs (tail xs ++ [def])

wolfram :: [Cell] -> [[Cell]]
wolfram = iterate (nextGen Dead)

showRow :: [Cell] -> String
showRow = concatMap show

display :: Int -> [[Cell]] -> IO ()
display n = mapM_ (putStrLn . showRow) . take n
