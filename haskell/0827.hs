ans x y n = ax + ay
  where
    ay = 2 * y * (n `div` 2)
    ax = x * (n `mod` 2)

main = do
  [x,y,n] <- map read . words <$> getLine :: IO [Int]
  let o = ans x y n
  print o
