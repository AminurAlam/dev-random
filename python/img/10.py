import os
import cv2

img = cv2.imread("input.png")
print(f"original: {os.path.getsize('input.png') // 1024} KB")

for q in range(90, 0, -10):
    file = f"{q}.jpg"
    cv2.imwrite(file, img, [cv2.IMWRITE_JPEG_QUALITY, q])
    print(f"{file:>8}: {os.path.getsize(file) // 1024:>3} KB")
