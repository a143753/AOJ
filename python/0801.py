import math

n = int(input())
a = int(input())
b = int(input())

l = math.lcm(a, b)

na = n // a
nb = n // b
nl = n // l

print(na + nb - 2 * nl)
