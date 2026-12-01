print(__import__("math").prod(int(x[0]) for x in sorted(__import__('collections').Counter(open("01.txt").read().split()).items(), key=lambda x: x[1], reverse=True)[:3]))
print(__import__("math").prod(int(x[0]) for x in sorted(__import__('collections').Counter(open("01.txt").read().split()).items(), key=lambda x: x[1], reverse=True)[-3:]))
