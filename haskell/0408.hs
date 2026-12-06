ans :: [Int] -> [(Int,Int)] -> String
ans _ [] = "OK"
ans s c@((nh,ch):cr) =
  if ch > 0
  then if ch `elem` s
       then (show nh)
       else ans (ch:s) cr
  else if (s == []) || ((head s) /= (-ch))
       then (show nh)
       else ans (tail s) cr

main = do
  _ <- getLine
  c <- map read <$> words <$> getLine :: IO [Int]
  let o = ans [] $ zip [1..] c
  putStrLn o
