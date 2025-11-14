-- [ xˆ2 | x <-[1..10], even x]. = [2,4,6,8,10]
--  projeçao. geradores. guarda.

concatenar :: [[a]] -> [a]
concatenar xss = [ x | xs <- xss, x <- xs]
