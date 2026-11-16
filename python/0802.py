def divs(n):
    """Return a list of all divisors of n."""
    return [i for i in range(1, n) if n % i == 0]

n = int(input())
s = input()

for l in divs(n):
    r = n // l
    if s[:l] * r == s:
        print("Yes")
        exit()

print("No")
