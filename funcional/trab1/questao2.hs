dec2bin :: Int -> [Int]
dec2bin 0 = [0] --se for recebido 0, retorna a lista [0]
dec2bin 1 = [1] --se for recebido 1, retorna a lista [1]
dec2bin n = --recursao
    dec2bin (n `div` 2) --chame para a metade
    ++ [n `mod` 2] --pega o resultado e junta com o resto

--funçao que preenche com o numero de bits
--pedidos se for necessario
preencherBits :: Int -> [Int] -> [Int]
preencherBits tamanho lista
--base
--retorna como esta se for o tamanho
--guardas
    | length lista >= tamanho = lista 
--se acima for false
    | otherwise =
    preencherBits tamanho (0 : lista)

--Funcao que usa map para inverter os bits da lista
-- map aplica uma funcao para cada elemento da lista
inverteBits :: [Int] -> [Int]
inverteBits lista = map (\bit -> 1 - bit) lista
-- se bit for 1 = 1-1=0 / se bit for 0, 1-0=1


--Funçao feita para usar apos inverter os bits
--para adicionar 1 e assim conseguir o complemento de 2
somar1 :: [Int] -> [Int]
somar1 lista
    |null lista = [1] --se a lista for vazia, retorna ela com [1]
    --se o ultimo bit for 0, troca por 1 concatena com o inicio da lista
    |last lista == 0 =
        init lista ++ [1]
    | otherwise =
        somar1 (init lista) ++ [0]
    
    --0bs: init devolve a lista sem o ultimo elemento
    --Obs: last devolve o ultimo elemento da lista


--------------Funcao principal-------------------
dec2bincompl :: Int -> Int -> [Int]
dec2bincompl num bits
    | num < valorMinimo || num > valorMaximo = 
        error "Quantidade de bits muito pequena para o número desejado!"
        --mensagem de erro caso o numero de bits seja incompatível com o que foi pedido
    
    --Se o numero for positivo
    | num >= 0 =
        preencherBits bits (dec2bin num)
    
    --Se o numero for negativo
    | otherwise =
        let
            --basicamente um pipeline onde pega o numero, preenche com bits
            -- se for necessario, inverte o valor e soma 1 bit.
            numPos = abs num
            binPreenchido = preencherBits bits (dec2bin numPos)
            binInv = inverteBits binPreenchido
            result = somar1 binInv
        
        
        in
            
            result
    
    where
        
        valorMinimo = -(2 ^ (bits-1)) --define valor minimo de bits necessarios
        valorMaximo = (2 ^ (bits-1)) - 1 --define valor maximo de bits necessarios
    