no [] = 0
no (a:[]) = 0
no ('o':'o':xs) = 1 + no ('o':xs)
no (_:a:xs) = no (a:xs)

ans n l s = f n l m
  where
    m = no s
    f 0 l m = l
    f n l m = f (n-1) (l+3*m) (2*m)

main = do
  [l,n] <- map read <$> words <$> getLine :: IO [Int]
  s <- getLine
  let o = ans n l s
  print o

-- はじめ実直に文字列を変換したところMemory Limit Exceededになったので計算で求める。
-- 文字列長をl(i), ooの数をm(i)とすると
-- l(i+1) = l(i) + m(i) * 3
-- m(i+1) = 2 * m(i)
