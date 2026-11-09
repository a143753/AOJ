ans x h = length $ filter (\e -> e >= x) h

main = do
  [_, x] <- map read . words <$> getLine :: IO [Int]
  h <- map read . words <$> getLine :: IO [Int]
  let o = ans x h
  print o
