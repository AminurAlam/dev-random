import matplotlib.pyplot as plt
import cv2
import numpy as np

img = cv2.imread("assets/building.jpg", cv2.IMREAD_GRAYSCALE)
assert img is not None
point = np.array([[-1, -1, -1], [-1, 8, -1], [-1, -1, -1]], dtype=np.float32)
hor = np.array([[-1, -1, -1], [2, 2, 2], [-1, -1, -1]], dtype=np.float32)
ver = np.array([[-1, 2, -1], [-1, 2, -1], [-1, 2, -1]], dtype=np.float32)

cv2.imwrite("assets/7.1.png", img)
for i, kernel in enumerate([point, hor, ver], start=2):
    out = np.abs(cv2.filter2D(img, ddepth=cv2.CV_32F, kernel=kernel))
    _, mask = cv2.threshold(out, 100, 255, cv2.THRESH_BINARY)
    cv2.imwrite(f"assets/7.{i}.png", mask.astype(np.uint8))
