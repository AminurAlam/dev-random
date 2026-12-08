# seed, start, length = "abcde", 60, 8
seed, start, length = "mrsnwqfb", 1631, 16
# seed, start, length = "mrsnwqfb", 100000000000000 + 1631, 16
gen = list(seed + seed[0])
shift = 1

while len(gen) < start + length:
    extend = gen[shift + shift : shift - 1 : -1]
    # print("".join(gen), "+", "".join(extend))
    gen.extend(extend)
    shift += 1
# print("".join(gen))
print("".join(gen[start - 1 : start + length - 1]))
# print("".join(gen[start - 1 : start + length - 1]) == "dceacbed")
