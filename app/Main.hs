{-
-- EPITECH PROJECT, 2025
-- B-FUN-400-LYN-4-1-wolfram-florian.reynaud
-- File description:
-- Main
-}

module Main (main) where

import System.Exit (exitWith, ExitCode(ExitFailure))
import System.Environment (getArgs)
import Conf (getOpts, defaultConf)
import Wolfram (wolfram, display)

main :: IO ()
main = do
    args <- getArgs
    let pConf = getOpts defaultConf args
    case pConf of
        Just conf -> display 20 (wolfram (repeat Dead ++ [Alive] ++ repeat Dead))
        Nothing -> exitWith (ExitFailure 84)
