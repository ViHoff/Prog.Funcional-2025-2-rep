data Expr = Val Int | Div Expr Expr

divisao :: Int -> Int -> Maybe Int
divisao _ 0 = Nothing
divisao x y = just (x `div` y)

eval :: Expr -> Maybe Int -- se tiver um erro, como uma divisao por 0, retorna nothing
eval (Val n) = Just n
eval (Div x y) = do
    n <- eval x
    m <- eval y
    divisao n m

    -- eval (Div (Val 4) (Val 0))