import cv2
import numpy as np
import matplotlib.pyplot as plt

img = cv2.imread("assets/building.jpg", cv2.IMREAD_GRAYSCALE)
assert img is not None
blur = cv2.GaussianBlur(img, (5, 5), 1.5)
log = cv2.Laplacian(blur, cv2.CV_64F, ksize=3)

# Laplacian
laplacian = cv2.convertScaleAbs(log)

# Sobel
gx = cv2.Sobel(img, cv2.CV_64F, 1, 0)
gy = cv2.Sobel(img, cv2.CV_64F, 0, 1)
sobel = cv2.convertScaleAbs(np.hypot(gx, gy))

# Marr-Hildreth
k = np.ones((3, 3), np.uint8)
pmax, pmin = cv2.dilate(log, k), cv2.erode(log, k)
mh = (pmin < 0) & (pmax > 0) & ((pmax - pmin) > 35)
mh = np.where(mh, 255, 0)

# Canny
canny = cv2.Canny(img, 50, 150)

for i, im in enumerate([laplacian, sobel, mh, canny]):
    cv2.imwrite(f"assets/9.{i + 1}.png", im.astype(np.uint8))
