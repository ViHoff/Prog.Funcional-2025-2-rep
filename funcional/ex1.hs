-- declaração de uma funçào

-- nome :: dominio -> contradominio
quadrado :: Integer -> Integer
quadrado x = x ^ 2

-- função para verificar se um número x é divisor de y
-- currificado (curried) : apenas um argumento (como domínio)

-- ehdivisor: n x n -> b FICA ehdivisor: n -> (n -> b)
ehdivisor :: Integer -> Integer -> Bool
ehdivisor x y = rem y x == 0 --função rem retorna 1 se sobrar na divisão e 0 se não sobrar

--ghci> let r = ehdiv 2
--ghci> r 2
--True
--ghci> r 34234
--True
--ghci> r 5
--False

-- polimorfica pois aceita int e Integer
ehdiv :: Integral a => a -> a -> Bool
ehdiv x y = y `rem` x == 0
