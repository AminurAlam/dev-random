from collections import Counter

with open("06.txt") as file:
    e = {}

    # build graph
    for line in file.readlines():
        f, t = line.split("-")
        t_ = map(int, t.strip().split(","))
        f = int(f)
        for node in t_:
            if e.get(f):
                e[f].append(node)
            else:
                e[f] = [node]

            if e.get(node):
                e[node].append(f)
            else:
                e[node] = [f]

    while len(e) > 1:
        # find all outer nodes
        to_pop = [k for k in e.keys() if len(e[k]) < 4]
        for k in to_pop:
            for a in e[k]:
                e[a].remove(k)
            e.pop(k)
    assert list(e.keys())[0] == 680
