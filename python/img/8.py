import cv2
import numpy as np
import matplotlib.pyplot as plt

img = cv2.imread("assets/building.jpg", cv2.IMREAD_GRAYSCALE)

gx = np.abs(cv2.Sobel(img, cv2.CV_64F, 1, 0))
gy = np.abs(cv2.Sobel(img, cv2.CV_64F, 0, 1))
gxy = gx / 2 + gy / 2
fod = cv2.convertScaleAbs(np.hypot(gx, gy))

for i, im in enumerate([img, gx, gy, gxy, fod]):
    cv2.imwrite(f"assets/8.{i + 1}.png", im)
