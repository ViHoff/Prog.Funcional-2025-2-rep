type Pos = (Int,Int)

data Movimento = Norte | Sul | Leste | Oeste

origem :: Pos
origem = (0,0)

mover :: Pos -> Movimento -> Pos
mover (x,y) Norte = (x,y+1)
mover (x,y) Sul = (x,y-1)
mover (x,y) Leste = (x+1,y)
mover (x,y) Oeste = (x-1,y)
