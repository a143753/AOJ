[x1,y1,w1,h1] = map(int,input().split())
[x2,y2,w2,h2] = map(int,input().split())

x_overlap = max(0, min(x1+w1, x2+w2) - max(x1, x2))
y_overlap = max(0, min(y1+h1, y2+h2) - max(y1, y2))

area_1 = w1 * h1
area_2 = w2 * h2
area_overlap = x_overlap * y_overlap

area_nooverlap = area_1 + area_2 - 2 * area_overlap
print(area_nooverlap)
