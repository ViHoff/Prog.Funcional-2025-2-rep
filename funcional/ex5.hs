--Função recursiva de par e impar

par :: Integer -> Bool
par 0 = True
par n = impar (n-1)

impar :: Integer -> Bool
impar 0 = False
impar n = par (n-1)

------------------------------------------

--Da o Indice e retorna o valor do fibonacci nesse indice
fib :: Integer -> Integer
fib 0 = 0
fib 1 = 1
fib n = fib (n-2) + fib (n-1)

-------------------------------------------