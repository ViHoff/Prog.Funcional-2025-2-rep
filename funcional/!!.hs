doisExclamacao :: [a] -> Int -> a
doisExclamacao [] = []
doisExclamacao (x:_) 0 = x
doisExclamacao (_:xs) n = xs doisExclamacao n-1 