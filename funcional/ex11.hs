primos :: Integer -> [Integer]
primos n = [ x | x <- [2..n], primo x ]

primo :: Integer -> Bool
primo n = divisores n == [1,n]

divisores :: Integer -> [Integer]
divisores n = [ x | x <- [1..n], n `mod` x == 0]