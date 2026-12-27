import cv2
import sys
import numpy as np
import matplotlib.pyplot as plt

im = cv2.imread(sys.argv[1])
assert im is not None

# print(np.max(im), np.min(im))

# plt.subplot(1, 2, 1)
# plt.imshow(im)
# plt.subplot(2, 2, 3)
# plt.hist(im.ravel(), 255)

le = np.min(im)
if le < 20:
    le = 60
im[im < le] = le
bim = ((im - le) / (255 - le)) * 255  # cv2.threshold(im, 50, 255, cv2.THRESH_BINARY)[1]
# plt.subplot(1, 2, 2)
# plt.imshow(bim)
# plt.subplot(2, 2, 4)
# plt.hist(bim.ravel(), 255, [0, 255])

plt.show()

cv2.imwrite(sys.argv[2], bim)
