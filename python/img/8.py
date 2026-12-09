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

for i, im in enumerate([img, abs_gx, abs_gy, gxy]):
    cv2.imwrite(f"assets/8.{i + 1}.png", im)
