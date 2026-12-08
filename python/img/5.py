import cv2, numpy as np

im = cv2.imread("assets/img.png", cv2.IMREAD_GRAYSCALE)
t = np.fft
f_shift = t.fftshift(t.fft2(im))
spec = 20 * np.log(np.abs(f_shift) + 1)

cv2.imwrite("assets/ft2.png", spec)
