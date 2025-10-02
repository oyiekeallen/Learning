module Lib
    ( 
    toDigits,
    toDigitsReverse,
    toDigitsReverseEfficient,
    doubleEveryOther,
    sumDigits,
    validate
    ) where

import Data.Char

toDigits :: Int -> [Int]
toDigits a = 
    if a < 1
    then [] :: [Int]
    else map digitToInt (show a)


toDigitsReverse :: Int -> [Int]
toDigitsReverse x = result
    where
        digits = toDigits(x)
        result = reverse digits

toDigitsReverseEfficient :: Int -> [Int]
toDigitsReverseEfficient x 
    | x <= 0 = []
    | otherwise = (x `mod` 10) : toDigitsReverseEfficient (x `div` 10)


doubleEveryOther :: [Int] -> [Int]
doubleEveryOther [] = []
doubleEveryOther [x] = [x]
doubleEveryOther (x:y:xy) = x : (y*2) : doubleEveryOther (xy) 

sumDigits :: [Int] -> Int
sumDigits x = sum x 

validate :: Int -> Bool
validate x = rem (sumDigits (doubleEveryOther (toDigitsReverseEfficient (x)))) 10 == 0