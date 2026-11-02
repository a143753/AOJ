a = map(int, input().split())
s = sorted(a, reverse=True)

print(" ".join(map(str,s)))
