module Lib
    ( someFunc
    , y
    , i
    , sumtorial
    ) where

someFunc :: (Show title, Show value) => title -> value -> IO ()
someFunc title value = do
    putStrLn $ show title ++ " : " ++ show value

-- Literate haskell,single line comment
{-
    Multi-line 
    comment
-}

-- What does y = y+1 d?
y :: Int -> Int -- Method signature
y a = a + 1 
-- y = y + 1

-- basic types
i :: Int
i = -78

-- basic functions
sumtorial :: Int -> Int
sumtorial 0 = 0
sumtorial n = n + sumtorial n-1 