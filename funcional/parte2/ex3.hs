import Text.Printf

getDouble :: IO Double
getDouble = readLn

main = do
    valor <- getDouble
    printf "R$ %.2f" valor