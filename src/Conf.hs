{-
-- EPITECH PROJECT, 2025
-- B-FUN-400-LYN-4-1-wolfram-florian.reynaud
-- File description:
-- conf
-}

module Conf (defaultConf, getOpts, Conf, getRule, getStart, getLines, getWindow, getMove) where

import Text.Read (readMaybe)

data Conf = Conf
  { rule   :: Maybe Int
  , start  :: Maybe Int
  , c_lines :: Maybe Int
  , window :: Maybe Int
  , move   :: Maybe Int
  } deriving (Show)

defaultConf :: Conf
defaultConf = Conf {
    rule = Nothing,
    start = Just 0,
    c_lines = Nothing,
    window = Just 80,
    move = Just 0
}

validateRule :: Maybe Int -> Bool
validateRule (Just r) = r >= 0 && r <= 255
validateRule Nothing = False

validateStart :: Maybe Int -> Bool
validateStart (Just s) = s >= 0
validateStart Nothing = False

validateLines :: Maybe Int -> Bool
validateLines (Just l) = l >= 0
validateLines Nothing = True

validateWindow :: Maybe Int -> Bool
validateWindow (Just _) = True
validateWindow Nothing = False

validateMove :: Maybe Int -> Bool
validateMove (Just _) = True
validateMove Nothing = False

validate :: Conf -> Maybe Conf
validate conf = case isValid of
    True -> Just conf
    False -> Nothing
    where isValid = validateRule (rule conf)
                && validateStart (start conf)
                && validateLines (c_lines conf)
                && validateWindow (window conf)
                && validateMove (move conf)

getRule :: Conf -> Int
getRule conf = case rule conf of
                Just x -> x
                Nothing -> 0

getStart :: Conf -> Int
getStart conf = case start conf of
                Just x -> x
                Nothing -> 0

getLines :: Conf -> Int
getLines conf = case c_lines conf of
                Just x -> x
                Nothing -> 0

getWindow :: Conf -> Int
getWindow conf = case window conf of
                Just x -> x
                Nothing -> 0

getMove :: Conf -> Int
getMove conf = case move conf of
                Just x -> x
                Nothing -> 0

getOpts :: Conf -> [String] -> Maybe Conf
getOpts conf (x1:x2:xs) = case x1 of
    "--rule"     -> getOpts (conf {rule = readMaybe x2}) xs
    "--start"    -> getOpts (conf {start = readMaybe x2}) xs
    "--lines"    -> getOpts (conf {c_lines = readMaybe x2}) xs
    "--window"   -> getOpts (conf {window = readMaybe x2}) xs
    "--move"     -> getOpts (conf {move = readMaybe x2}) xs
    _           -> getOpts conf xs
getOpts conf _ = validate conf
