data Expr a = Var a | Val Int | Add (Expr a) (Expr a) deriving (Show, Eq)

instance Functor Expr where
    --fmap :: (a->b) -> Expr a -> Expr b
    fmap f (Var x) = Var (f x)
    fmap f (Val n) = Val n
    fmap f (Add e d) = Add (fmap f e) (fmap f d)

instance Applicative Expr where
    --pure :: a -> Expr a
    pure = Var
    -- (<*>) :: Expr (a->b) -> Expr a -> Expr b
    (Var f) <*> ex = fmap f ex
    (Val n) <*> ex = Val n
    (Add e d) <*> ex = Add (e <*> ex) (d <*> ex)

instance Monad Expr where
    --(>>=) :: Expr a -> (a -> Expr b) -> Expr b
    (Var x) >>= f = f x
    (Val n) >>= f = Val n
    (Add e d) >>= f = Add (e >>= f) (d >>= f)