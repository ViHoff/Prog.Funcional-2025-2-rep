e :: Bool -> Bool -> Bool

--e True True = True
--e True False = False
--e False True = False
--e False False = False

-- MANEIRA MAIS OTIMIZADA
--e True True = True
--e _ _ = False  --(_ Significa Dont Care, ou seja, nn importa o que tem ali)

-- MANEIRA LAZY (Vai avaliar apenas o que precisa)
e True y = y
e False _ = False

