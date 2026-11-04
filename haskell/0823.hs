main = do
  [x,y,z] <- map read . lines <$> getContents :: IO [Int]
  let o = if (x <= z) || (y <= z) then 1 else 0
  print o
