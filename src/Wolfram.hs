module Wolfram (wolfram, display) where
import Data.Bits (testBit)
import Conf (Conf, getRule, getLines, getWindow, getStart)

data Cell = Alive | Dead deriving (Eq)

instance Show Cell where
    show Alive = "*"
    show Dead = " "

cellValue :: Cell -> Int
cellValue Alive = 1
cellValue Dead = 0

neighborhoodToIndex :: (Cell, Cell, Cell) -> Int
neighborhoodToIndex (l, c, r) = 4 * cellValue l + 2 * cellValue c + cellValue r

applyRule :: Int -> (Cell, Cell, Cell) -> Cell
applyRule rule nhood = case testBit rule (neighborhoodToIndex nhood) of
    True -> Alive
    False -> Dead

nextGen :: Int -> [Cell] -> [Cell]
nextGen rule cells =
    zipWith3 (\l c r -> applyRule rule (l,c,r))
        (Dead : cells)
        cells
        (drop 1 cells ++ [Dead])

firstGen :: [Cell]
firstGen = Alive : repeat Dead

wolfram :: Conf -> [[Cell]]
wolfram conf = iterate (nextGen $ getRule conf) firstGen

printRow :: Int -> [Cell] -> IO ()
printRow width cells = putStrLn $ take width (concatMap show cells)

display :: Conf -> [[Cell]] -> IO ()
display conf cells = do
    let rows = take (getLines conf) $ drop (getStart conf) cells
    mapM_ (printRow (getWindow conf)) rows
