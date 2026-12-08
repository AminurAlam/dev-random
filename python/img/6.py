import cv2
import matplotlib.pyplot as plt
import numpy as np

img = cv2.imread("assets/Lenna.png", cv2.IMREAD_GRAYSCALE)
assert img is not None
fshift = np.fft.fftshift(np.fft.fft2(img))

rows, cols = img.shape
u, v = np.indices(img.shape)
D = np.hypot(u - rows // 2, v - cols // 2)

ilpf = np.zeros(img.shape)
ilpf[D <= 50] = 1
ghpf = 1 - np.exp(-(D**2) / (2 * (30**2)))

fig, ax = plt.subplots(2, 3, figsize=(30, 20), tight_layout=True)

for a in ax.ravel():
    a.set_axis_off()

for i, mask in enumerate([1, ilpf, ghpf]):
    fshift_filter = fshift * mask
    img = np.abs(np.fft.ifft2(np.fft.ifftshift(fshift_filter)))
    spectrum = 20 * np.log(np.abs(fshift_filter) + 1)

    ax[0, i].imshow(img, cmap="gray")
    ax[1, i].imshow(spectrum, cmap="gray")

plt.savefig("assets/6.png")
