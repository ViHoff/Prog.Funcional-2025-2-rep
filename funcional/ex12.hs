pares :: [a] -> [(a,a)]
pares xs = zip xs (tail xs)

--dada uma lista qualquer, devolva true se estiver ordenada ou false se nao estiver

ordenada :: (Ord a) => [a] -> Bool
ordenada xs = and [ x<=y | (x,y) <- pares xs]