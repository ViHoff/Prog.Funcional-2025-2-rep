soamtorio :: (Num a) => [a] -> a
somatorio []        = 0
somatorio (x:xs)    = x + somatorio xs

produtorio :: (Num a) => [a] -> a
produtorio [] = 1
produtorio (x:xs) = x * produtorio xs

tamanho :: [a] -> Integer
tamanho [] = 0
tamanho (_:xs) = 1 + tamanho xs


concatenar :: [a] -> [a] -> [a]
concatenar [] ys = ys
concatenar (x:xs) ys = x : concatenar xs ys
