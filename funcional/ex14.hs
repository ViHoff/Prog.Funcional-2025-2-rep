concatenar :: [a] -> [a] -> [a]
concatenar [] ys = ys
concatenar (x:xs) ys = x : concatenar xs ys

reverter :: [a] -> [a]
reverter [] = []
reverter (x:xs) = reverter xs ++ [x]