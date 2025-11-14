-- Vazia :: ArvBin
data ArvBin a = Vazia | Nodo a (ArvBin a) (ArvBin a)

instance Show a => Show (ArvBin a) where
    --show :: ArvBin a -> String 
    show Vazia = "()"
    show (Nodo r e d) = "(" ++ show r ++ "," ++ show e ++ "," ++ show d ++ ")"

-- (3, (1,(),()), ())