import cv2
import matplotlib.pyplot as plt
import numpy as np

img = cv2.imread("assets/Lenna.png", cv2.IMREAD_GRAYSCALE)
assert img is not None
t = np.fft
fshift = t.fftshift(t.fft2(img))

rows, cols = img.shape
u, v = np.indices(img.shape)
D = np.hypot(u - rows // 2, v - cols // 2)

ilpf = np.zeros(img.shape)
ilpf[D <= 50] = 1
ghpf = 1 - np.exp(-(D**2) / 1800)

for i, mask in enumerate([1, ilpf, ghpf]):
    fshift_filter = fshift * mask
    img = np.abs(t.ifft2(t.ifftshift(fshift_filter)))
    spec = 20 * np.log(np.abs(fshift_filter) + 1)

    cv2.imwrite(f"assets/6.{i + 1}a.png", img)
    cv2.imwrite(f"assets/6.{i + 1}b.png", spec)
