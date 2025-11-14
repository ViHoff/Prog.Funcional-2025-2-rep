type Pos = (Int, Int)

origem :: Pos
Origem = (0,0)

esq :: Pos -> Pos
esq (x,y) = (x-1,y)

dir :: Pos -> Pos
dir (x,y) = (x+1,y)