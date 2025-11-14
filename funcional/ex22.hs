acao :: IO String
acao = do
    a <- getLine
    b <- getLine
    return (a ++ b)


acao':: IO String
acao'= (++) <$> getLine <*> getLine

--ambos fazem a mesma coisa