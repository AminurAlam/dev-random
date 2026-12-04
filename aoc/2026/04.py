print(sum([all(map(lambda x:len(set(i for i in x if i and i!="?"))<2,__import__("itertools").zip_longest(*[line[window:window+chunk_size]for window in range(0,len(line),chunk_size)]),))for chunk_size in range(1,len(line)+1)].index(True)+1 for line in open("04.txt").read().split()))  # fmt: skip


def common(data: str) -> int:
    n = len(data)
    for chunk_size in range(1, n + 1):
        instruction = ["?"] * chunk_size
        for window in range(0, n, chunk_size):
            if chunk_size == 0:
                continue
            target = list(data[window : window + chunk_size])
            for i in range(chunk_size):
                if len(target) <= i or target[i] == "?":
                    continue
                elif instruction[i] == "?":
                    instruction[i] = target[i]
                elif instruction[i] == target[i]:
                    instruction[i] = target[i]
                else:
                    chunk_size = 0
        if chunk_size > 0:
            return chunk_size
    return len(data)


with open("04.txt") as file:
    assert sum(common(line.strip()) for line in file.readlines()) == 7936

with open("04.txt") as file:
    assert common(file.read().replace("\n", "")) == 1532


def test(func, cases: list[tuple]):
    for case in cases:
        res = func(*case[:-1])
        assert res == case[-1], f"out: {res}, exp: {case[-1]}"


test(
    common,
    [
        ("?", 1),
        ("??v??", 1),
        ("???????", 1),
        ("rgbrgbrgbr", 3),
        ("?rv", 2),
        ("o??v???y", 5),
        ("??bg?v??", 4),
        ("??b?????", 1),
        ("??v??", 1),
    ],
)
