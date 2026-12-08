import cv2
import numpy as np
import matplotlib.pyplot as plt

img = cv2.imread("assets/building.jpg", cv2.IMREAD_GRAYSCALE)
assert img is not None
gx = cv2.Sobel(img, cv2.CV_64F, 1, 0, ksize=3)
gy = cv2.Sobel(img, cv2.CV_64F, 0, 1, ksize=3)

abs_gx = cv2.convertScaleAbs(gx)
abs_gy = cv2.convertScaleAbs(gy)
gxy = abs_gx / 2 + abs_gy / 2

fig, ax = plt.subplots(2, 2, figsize=(img.shape[1] // 50, img.shape[0] // 50), tight_layout=True)
for i, im in enumerate([img, gxy, abs_gx, abs_gy]):
    ax[i // 2, i % 2].imshow(im, cmap="gray")
    ax[i // 2, i % 2].axis("off")

plt.savefig("assets/8.png")
