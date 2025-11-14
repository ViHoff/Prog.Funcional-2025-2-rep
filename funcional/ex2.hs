absolute :: Int -> Int
absolute n = if n >= 0  then n else -n

------------------------------------------------

sinal :: Integer -> Integer
sinal n = if n < 0
          then -1
          else if n > 0
               then 1
               else 0

------------------------------------------------

negacao :: Bool -> Bool
negacao b = if b == True then False else True

------------------------------------------------

