data Pessoa = Pessoa {
    nome :: String,
    idade :: Int
}   deriving (Show)
-- tipo Pessoa.     construtor Pessoa

{-
ghci> let a = Pessoa{nome="Leticia",idade=20}
ghci> a
Pessoa {nome = "Leticia", idade = 20}
ghci> idade a
20
ghci> 
ghci> nome a
"Leticia"
ghci> :t nome
nome :: Pessoa -> String
ghci> :t idade
idade :: Pessoa -> Int
ghci> :t Pessoa
Pessoa :: String -> Int -> Pessoa
-}