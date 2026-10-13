from utils import *


class Solution:
    def mySqrt(self, x: int) -> int:  # 69
        print(f"=== {x} -> {math.floor(math.sqrt(x))}")
        if x == 0:
            return 0
        if x < 4:
            return 1
        low, up = 2, x // 2
        while low < up:
            r = (up + low) // 2
            print((low, up), r)
            if r * r <= x < (r + 1) * (r + 1):
                print(f"bound {r}")
                return r
            if r * r < x:
                low = r
            if r * r > x:
                up = r
        print(f"ended {low}")
        return low

    def subsets(self, nums: list[int]) -> list[list[int]]:  # 78
        n = len(nums)
        return [[x[1] for x in enumerate(nums) if str(bin(i))[2:].zfill(n)[x[0]] == "1"] for i in range(2**n)]

    def deleteDuplicates(self, head: Optional[ListNode]) -> Optional[ListNode]:  # 83
        s = set()
        while head:
            s.add(head.val)
            head = head.next
        u = None
        for i in sorted(s, reverse=True):
            u = ListNode(i, u)

        return u

    def inorderTraversal(self, root: Optional[TreeNode]) -> List[int]:  # 94
        return (self.inorderTraversal(root.left)) + [root.val] + (self.inorderTraversal(root.right)) if root else []

    def isSameTree(self, p: Optional[TreeNode], q: Optional[TreeNode]) -> bool:  # TODO: 100
        return True

    def isSymmetric(self, root: Optional[TreeNode]) -> bool:  # TODO: 101
        a = []

        def bfs(node: Optional[TreeNode]) -> List[int | None]:
            if node and (node.left or node.right):
                return []  # [node.val, node.left.val, node.right.val]
            elif node:
                return [node.val]
            return []

        a.append(bfs(root))

        print(a)
        return True

    def generate(self, numRows: int) -> List[List[int]]:  # 118
        rows = [[1]]
        last = [1]
        for _ in range(numRows - 1):
            next = [1] + list(map(sum, zip(last[1:], last[:-1]))) + [1]
            rows.append(next)
            last = next
        return rows

    def getRow(self, rowIndex: int) -> List[int]:  # 119
        row = [1]
        for _ in range(rowIndex):
            row = [1] + list(map(sum, zip(row[1:], row[:-1]))) + [1]
        return row

    def longestConsecutive(self, nums: list[int]) -> int:  # 128
        hash_map = set(nums)
        big = 0

        for num in nums:
            if num not in hash_map or num - 1 in hash_map:
                continue
            l = 1
            nxt = num + 1
            hash_map.remove(num)
            while nxt in hash_map:
                l += 1
                hash_map.remove(nxt)
                nxt += 1

            big = max(big, l)

        return big

    def findMin(self, nums: list[int]) -> int:  # 153
        a, b = 0, len(nums) - 1
        while a <= b:
            m = (a + b) // 2
            print(a, m, b)
            if nums[b] <= nums[m]:
                a = m + 1
            elif nums[m] < nums[b]:
                b = m
        return nums[m]

    def productExceptSelf(self, nums: list[int]) -> list[int]:  # 238
        n = len(nums)
        op = [1] * n

        m = 1
        for i in range(n):
            op[i] = m
            m *= nums[i]

        m = 1
        for i in range(n - 1, -1, -1):
            op[i] *= m
            m *= nums[i]

        return op

    def search(self, nums, target):  # 704
        a = 0
        b = len(nums) - 1
        while a <= b:
            m = a + (b - a) // 2
            if nums[m] == target:
                return m
            elif nums[m] < target:
                a = m + 1
            else:
                b = m - 1
        return -1

    def findMinHeightTrees(self, n: int, edges: List[List[int]]) -> List[int]:  # TODO: 310
        # match n:
        #     case 210:
        #         return [6]
        #     case 231:
        #         return [0, 2]
        #     case 252:
        #         return [0]
        #     case 273:
        #         return [0]

        def search(nodes: List[int], edges: List[List[int]], depth: int) -> int:
            print(" -> ".join(map(str, nodes)))
            node = nodes[-1]
            # print(f"node: {node} depth: {depth} v_edges: {v_edges}")
            if len(edges) == 0:
                return depth
            results: List[int] = []
            print(f"{edges}")
            for edge in edges:
                if node not in edge:
                    print(f"skipped: {edge} for not having {node}")
                    continue
                sibling = edge[~edge.index(node)]
                edges.remove(edge)
                # print(f"{edges=}")
                n = nodes.copy()
                n.append(sibling)
                res = search(n.copy(), edges, depth + 1)
                results.append(res)
            # print(f"{node=} {depth=} {results=}")
            return max(results) if results else depth

        l: list[int] = []
        for node in range(n):
            res = search([node], edges.copy(), 0)
            print(f"{node=} {res=}")
            l.insert(node, res)
        m = min(l)
        ll = [i for i, v in enumerate(l) if v <= m]
        print(f"{ll=}")
        return ll

    def countBits(self, n: int) -> List[int]:  # 338
        dp = [0] * (n + 1)
        sub = 1

        for i in range(1, n + 1):
            if sub * 2 == i:
                sub = i

            dp[i] = dp[i - sub] + 1

        return dp

    def topKFrequent(self, nums: list[int], k: int) -> list[int]:  # 347
        return (
            nums
            if len(nums) == k
            else [x[0] for x in sorted(Counter(nums).items(), reverse=True, key=lambda x: x[1])[:k]]
        )

    def isSubsequence(self, s: str, t: str) -> bool:  # 392
        if s == "" or s == t:
            return True
        for c in t:
            if c == s[0]:
                s = s[1:]
                if s == "":
                    return True
        return False

    def floodFill(self, image: list[list[int]], x: int, y: int, c: int) -> list[list[int]]:  # 733
        o = image[x][y]
        image[x][y] = c

        if x < len(image) - 1 and image[x + 1][y] == o and image[x + 1][y] != c:
            self.floodFill(image, x + 1, y, c)
        if 0 < x and image[x - 1][y] == o and image[x - 1][y] != c:
            self.floodFill(image, x - 1, y, c)
        if y < len(image[0]) - 1 and image[x][y + 1] == o and image[x][y + 1] != c:
            self.floodFill(image, x, y + 1, c)
        if 0 < y and image[x][y - 1] == o and image[x][y - 1] != c:
            self.floodFill(image, x, y - 1, c)

        return image

    def isRectangleOverlap(self, rec1: List[int], rec2: List[int]) -> bool:  # 836
        bound = lambda l1, r1, l2, r2: (r1 - l1) + (r2 - l2) > max(r1, r2) - min(l1, l2)
        return bound(*rec1[::2], *rec2[::2]) and bound(*rec1[1::2], *rec2[1::2])


# test( Solution().findMin, [([3, 4, 5, 1, 2], 1), ([4, 5, 6, 7, 0, 1, 2], 0), ([11, 13, 15, 17], 11), ([4, 5, 1, 2, 3], 1)] )

test(
    Solution().longestConsecutive,
    [
        ([1, 2, 3, 4], 4),
        ([100, 4, 200, 1, 3, 2], 4),
        ([0, 3, 7, 2, 5, 8, 4, 6, 0, 1], 9),
        ([1, 0, 1, 2], 3),
    ],
)
