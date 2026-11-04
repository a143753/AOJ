ans' b (c, i) =
  sum $ map (\(_, j) -> abs(j - i) ) $ filter (\(cc, _) -> cc == c) b

ans c = map (ans' b) b
  where b = zip c [0..]

main = do
  n <- read <$> getLine :: IO Int
  c <- map read . words <$> getLine :: IO [Int]
  let o = ans c
  mapM_ print o
  
