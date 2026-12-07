import numpy as np
import matplotlib.pyplot as plt

im = np.ones((128, 128))
c = 128 // 2
r = 16
im[c - r : c + r, c - r : c + r] = 0

f_transform = np.fft.fft2(im)
f_shift = np.fft.fftshift(f_transform)
magnitude_spectrum = 20 * np.log(np.abs(f_shift))
plt.figure(figsize=(50, 50))

plt.imshow(magnitude_spectrum, cmap="gray")
plt.axis("off")
plt.savefig("assets/ft2.svg")
# plt.show()
