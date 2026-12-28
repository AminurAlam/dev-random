from collections import Counter
import cv2
import matplotlib.pyplot as plt
import numpy as np

im = cv2.imread("assets/hana.jpg", cv2.IMREAD_GRAYSCALE)
assert im is not None

im_eq = cv2.equalizeHist(im)
cv2.imwrite("2.d.hist.png", im_eq)

x, y = im.shape
N = x * y
P = Counter(im.ravel())
C = {}
last_sum = 0

for k in range(256):
    # print(k, P[k])
    last_sum += P[k] / N
    C[k] = np.uint8(round(last_sum * 255))
    if k % 10 == 0:
        print(k, C[k])

vfunc = np.vectorize(lambda x: C[x])

fig, ax = plt.subplots(3, 1)
ax[0].hist(im.ravel(), 127, range=(0, 255))
ax[1].hist(im_eq.ravel(), 127, range=(0, 255))
ax[2].hist(vfunc(im).ravel(), 127, range=(0, 255))

# plt.imshow(vfunc(im))
plt.show()
# plt.savefig("2.d.hist.svg", bbox_inches="tight")
