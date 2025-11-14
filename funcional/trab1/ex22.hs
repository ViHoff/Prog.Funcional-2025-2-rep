prods :: [Int] -> [Int] -> [Int]
--prods xs ys = [x*y | x <- xs, y <- ys]

prods xs ys = (*) <$>