print(sum(int((n1:=[x for x in line if x.isdigit()])[0] + n1[-1]) for line in open("01.txt").readlines()))  # fmt: skip

with open("01.txt") as file:
    d1, d2 = 0, 0

    for line in file.readlines():
        n1 = [x for x in line if x.isdigit()]
        d1 += int(n1[0] + n1[-1])

        for num, al in enumerate(["one", "two", "three", "four", "five", "six", "seven", "eight", "nine"], start=1):
            line = line.replace(al, al + str(num) + al)
        n2 = [x for x in line if x.isdigit()]
        d2 += int(n2[0] + n2[-1])

    print(d1, d2)
