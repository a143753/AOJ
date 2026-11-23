ans j [] = take j $ repeat 'J'
ans j ('J':r) = ans (j+1) r
ans j ('O':'I':r) = "OI" ++ ans j r
ans j (a:r) = (take j $ repeat 'J') ++ (a : ans 0 r)

main = do
  n <- readLn :: IO Int
  s <- getLine
  let o = ans 0 s
  putStrLn o

-- この変換はJをIOの後ろに移動させる。IOでないI,Oの後ろには移動させない。
-- そこでJを数えながら、I,Oが出てきたらそれまでのJを出力し、I,Oを出力する。Jが出てきたらカウントを増やす。
