def count_square(data: list[str], spin: bool) -> int:
    n = len(data)
    count = 0
    for x in range(n - 1):
        for y in range(n - 1):
            if data[x][y] == "#":
                # check different rotations of squares, rot=0..<n
                for rot in range(n if spin else 1):
                    s = 1
                    # check different sized squares, size=1..$
                    while x + rot + s < n and y + s < n and 0 <= y - rot:
                        if (
                            data[x + rot + s][y - rot + s] == "#"  # diag < n
                            and data[x + rot][y + s] == "#"  # tr
                            and data[x + s][y - rot] == "#"  # bl
                        ):
                            count += 1
                        s += 1
    return count


with open("03.txt") as file:
    data = file.read().split()
    fixed = count_square(data, False)
    spin = count_square(data, True)
    print(fixed, spin)
    assert fixed == 392
    assert spin == 1976


def test(func, cases: list[tuple]):
    for case in cases:
        res = func(*case[:-1])
        assert res == case[-1], f"out: {res}, exp: {case[-1]}"


test(
    count_square,
    [
        # fixed
        (["#...#", ".....", ".....", ".....", "#...#"], False, 1),
        ([".#..#", ".....", ".....", ".#..#", "....."], False, 1),
        (["#####", "#####", "#####", "#####", "#####"], False, 30),
        # # spinning
        (["#...#", ".....", ".....", ".....", "#...#"], True, 1),
        ([".#...", "....#", ".....", "#....", "...#."], True, 1),
        (["..#..", ".....", "#...#", ".....", "..#.."], True, 1),
        (["#####", "#####", "#####", "#####", "#####"], True, 50),
        (["######", "######", "######", "######", "######", "######"], True, 105),
        (["....#..", ".......", "#......", ".......", "......#", ".......", "..#...."], True, 1),
        (["#..#..#", ".......", ".......", "#..#..#", ".......", ".......", "#..#..#"], True, 6),
        (["#######", "#######", "#######", "#######", "#######", "#######", "#######"], True, 196),
    ],
)
