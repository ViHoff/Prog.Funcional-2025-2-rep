 inverte :: String -> String
 inverte = unwords . map reverse . words

 -- alo teste
 -- ["alo", "teste"]
 -- ["ola", "etset"]
 -- ola etset

 main = do
    linha <- getLine
    if null linha 
    then return ()
    else do
        let invertida = inverte linha
        print invertida
        main