import re,sys
t=open(sys.argv[1]).read()
die=re.search(r'DIEAREA \( (\d+) (\d+) \) \( (\d+) (\d+) \)',t).groups()
print("DIE um:",[int(v)/1000 for v in die])
pins=[]
for m in re.finditer(r'- (\S+) \+ NET \S+ \+ DIRECTION (\w+).*?LAYER (\w+) \( (-?\d+) (-?\d+) \) \( (-?\d+) (-?\d+) \)\s*\+ PLACED \( (\d+) (\d+) \)',t,re.S):
    n,d,l,x1,y1,x2,y2,px,py=m.groups()
    pins.append((n,d,l,int(px)/1000,int(py)/1000,(int(x2)-int(x1))/1000,(int(y2)-int(y1))/1000))
print(len(pins),"pins")
for p in pins: print("%-10s %-6s %s x=%7.2f y=%7.2f  size %.2fx%.2f"%p)
