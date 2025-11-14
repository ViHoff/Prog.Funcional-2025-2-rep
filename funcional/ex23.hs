getChars :: Int -> IO String
getChars 0 = return []
getChars n = (:) <$> getChars <*> getChars (n-1)

getChars' :: Int -> IO String
getChars' n = sequenceA (replicate n getChars) 