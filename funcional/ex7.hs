cabeca :: [a] -> a
cabeca [] = error "lista vazia"
cabeca (x:_) = x

cauda :: [a] -> [a]
cauda [] = error "lista vazia"
cauda (_:xs) = xs