data Figura = Circulo Float | Retangulo Float Float deriving (Show,Eq)
-- meio que faz figura implementar tudo de show, como um implements do java
--faz ganhat todas as funçoes que Show tem
-- faz ganhar todas a as funçoes de Eq, entao é possivel usar == e /=

area :: Figura -> Float
area (Circulo r) = pi * r^2
area (Retangulo b a) = b * a

quadrado :: Float -> Figura
quadrado l = Retangulo l l