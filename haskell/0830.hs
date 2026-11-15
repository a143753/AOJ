import Data.List

pack :: Eq a => [a] -> [(a, Int)]
pack [] = []
pack (x:xs) = (x, 1 + (length $ takeWhile (== x) xs)) : pack (dropWhile (== x) xs)

ans n a = v
  where
    p = pack $ reverse $ sort a
    t = conv 0 p
    s1@((_,_,_,d):_) = sortBy(\(_,_,_,m1) (_,_,_,m2) -> compare m1 m2) t
    s2@((v,_,_,_):_) = sortBy(\(_,m1,_,_) (_,m2,_,_) -> compare m1 m2) $ takeWhile(\(_,_,_,m) -> m == d) s1
    conv _ [] = []
    conv l ((v,m):xs) = (v,l+m,n-l-m,abs((l+m)-(n-l-m))) : conv (l+m) xs

main = do
  n <- readLn :: IO Int
  a <- map read . words <$> getLine :: IO [Int]
  let o = ans n a
  print o
