
data Pessoa = Pessoa String Int deriving (Show)
-- tipo Pessoa.     construtor Pessoa
nome :: Pessoa -> String
nome (Pessoa n _) = n

idade :: Pessoa -> Int
idade (Pessoa _ i) = i
