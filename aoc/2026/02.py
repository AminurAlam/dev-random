points = {
    "r": ["o", "y", "g", "b", "v", "r"],
    "o": ["y", "g", "b", "v", "r", "o"],
    "y": ["g", "b", "v", "r", "o", "y"],
    "g": ["b", "v", "r", "o", "y", "g"],
    "b": ["v", "r", "o", "y", "g", "b"],
    "v": ["r", "o", "y", "g", "b", "v"],
}


def dist(prog: str) -> int:
    d = 0
    last = "r"
    for next in prog:
        d += points[last].index(next) + 1
        last = next
    return d


def rearrange(prog: str | list[str]) -> str:
    prog = list(prog)
    new = []
    for v in points.values():
        for need in v[::-1]:
            while need in prog:
                new.append(prog.pop(prog.index(need)))
    return "".join(new)


with open("02.txt") as file:
    inputstr = file.read()
    print(dist(inputstr))
    print(dist(rearrange(inputstr)))
