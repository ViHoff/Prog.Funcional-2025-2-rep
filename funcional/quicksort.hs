reverter :: [a] -> [a]
reverter [] = []
reverter (x:xs) = reverter xs ++ [x]

quicksort :: (Ord a) => [a] -> [a]
quicksort [] = []
quicksort (x:xs) = quicksort menores ++ [x] ++ quicksort maiores
                   where
                    menores = [a | a <- xs, a <= x]
                    maiores = [b | b <- xs, b  > x]