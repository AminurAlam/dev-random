with open("02.txt") as file:
    d1, d2 = 0, 0
    for n, line in enumerate(file.readlines(), start=1):
        data = {"red": 0, "blue": 0, "green": 0}

        for part in line.split(": ")[1].split("; "):
            for aaa in part.split(", "):
                pair = aaa.split()
                data[pair[1]] = max(data[pair[1]], int(pair[0]))

        d2 += data["red"] * data["blue"] * data["green"]
        if data["red"] < 13 and data["blue"] < 15 and data["green"] < 14:
            d1 += n

    print(d1, d2)
