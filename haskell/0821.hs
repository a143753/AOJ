tr c = if length (head c) == 0 then [] else h : r
  where
    h = map head c
    r = tr $ map tail c

chk [] = 0
chk (h:r) = if t == 0 then 1 else 0 + chk r
  where
    t = length $ filter (\x -> head h /= x) h

ans c = if c1 + c2 > 0 then "Yes" else "No"
  where
    t  = tr c
    c1 = chk c
    c2 = chk t

main = do
  _ <- getLine
  c <- map words <$> lines <$> getContents :: IO [[String]]
  putStrLn $ ans c
  
