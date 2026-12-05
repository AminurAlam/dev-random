input = "[/3] [*9] [1->9] [*6] [bksp] [oct] [3] [0->9] [6]"  # 20946, 38466243
# input = "[9] [*9] [/2] [1->9] [oct] [bksp]"  # 4268, 35332647
buttons = list(map(lambda x: x[1:-1], input.split()))
last, it, res = 1, 0, {0}

while True:
    nums = [i for i in res]
    for button in buttons:
        for n in nums:
            # print(f"{button:5}{n:3}", end=" -> ")
            ans = 0
            if button.startswith("/"):
                ans = n // int(button[1:])
            elif button.startswith("*"):
                ans = n * int(button[1:])
            elif button.find("->") > -1:
                f, t = button.split("->")
                ans = int(str(n).replace(f, t))
            elif button == "bksp":
                k = str(n)[:-1]
                ans = int(k) if k else 0
            elif button == "oct":
                ans = int(oct(n)[2:])
            elif button.isnumeric():
                ans = int(str(n) + (button))
            if len(str(ans)) <= 4:
                res.add(ans)
            # print(sorted(res))
    # print("final:", sorted(res), last, new, len(res))
    # print()
    if (it := (it + 1)) == 3:
        print(sum(res))
    if len(res) == last:
        break
    last = len(res)
print(sum(res))
