import matplotlib.pyplot as plt
import cv2
import numpy as np

img = cv2.imread("assets/building.jpg", cv2.IMREAD_GRAYSCALE)
assert img is not None
point = np.array([[-1, -1, -1], [-1, 8, -1], [-1, -1, -1]], dtype=np.float32)
hor = np.array([[-1, -1, -1], [2, 2, 2], [-1, -1, -1]], dtype=np.float32)
ver = np.array([[-1, 2, -1], [-1, 2, -1], [-1, 2, -1]], dtype=np.float32)

fig, ax = plt.subplots(2, 2, figsize=(img.shape[1] // 50, img.shape[0] // 50), tight_layout=True)

for a in ax.ravel():
    a.set_axis_off()

ax[0, 0].imshow(img, cmap="gray")
for i, kernel in enumerate([point, hor, ver], start=1):
    response = np.abs(cv2.filter2D(img, ddepth=cv2.CV_32F, kernel=kernel))
    _, points_mask = cv2.threshold(response, 100, 255, cv2.THRESH_BINARY)
    ax[i % 2, i // 2].imshow(points_mask.astype(np.uint8), cmap="gray")

plt.savefig("assets/7.png")
