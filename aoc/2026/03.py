def count_square(data: list[str]) -> int:
    n = len(data)
    count = 0
    for x in range(n - 1):
        for y in range(n - 1):
            if data[x][y] == "#":
                s = 1
                # check different sized squares, size=1..$
                while x + s < n and y + s < n:
                    if data[x + s][y + s] == "#" and data[x + s][y] == "#" and data[x][y + s] == "#":
                        count += 1
                    s += 1
    return count


with open("03.txt") as file:
    data = file.read().split()
    assert count_square(data) == 392


def test(func, cases: list[tuple]):
    for case in cases:
        res = func(*case[:-1])
        assert res == case[-1], f"out: {res}, exp: {case[-1]}"


test(
    count_square,
    [
        (["#...#", ".....", ".....", ".....", "#...#"], 1),
        ([".#..#", ".....", ".....", ".#..#", "....."], 1),
        (["#####", "#####", "#####", "#####", "#####"], 30),
    ],
)
