import cv2
import matplotlib.pyplot as plt
import numpy as np

d0_lp = 50
d0_hp = 30

# Read the image
img = cv2.imread("assets/Lenna.png", cv2.IMREAD_GRAYSCALE)
if img is None:
    exit()

# Compute FFT
f = np.fft.fft2(img)
fshift = np.fft.fftshift(f)
magnitude_spectrum = 20 * np.log(np.abs(fshift) + 1)

rows, cols = img.shape
crow, ccol = rows // 2, cols // 2

# Distance matrix
x = np.linspace(-ccol, cols - ccol - 1, cols)
y = np.linspace(-crow, rows - crow - 1, rows)
X, Y = np.meshgrid(x, y)
D = np.sqrt(X**2 + Y**2)

# Ideal Low Pass Filter (ILPF)
ilpf = np.zeros((rows, cols), np.float32)
ilpf[D <= d0_lp] = 1

# Apply ILPF
fshift_ilpf = fshift * ilpf
f_ishift_ilpf = np.fft.ifftshift(fshift_ilpf)
img_ilpf = np.fft.ifft2(f_ishift_ilpf)
img_ilpf = np.abs(img_ilpf)
spectrum_ilpf = 20 * np.log(np.abs(fshift_ilpf) + 1)

# Gaussian High Pass Filter (GHPF)
ghpf = 1 - np.exp(-(D**2) / (2 * (d0_hp**2)))

# Apply GHPF
fshift_ghpf = fshift * ghpf
f_ishift_ghpf = np.fft.ifftshift(fshift_ghpf)
img_ghpf = np.fft.ifft2(f_ishift_ghpf)
img_ghpf = np.abs(img_ghpf)
spectrum_ghpf = 20 * np.log(np.abs(fshift_ghpf) + 1)

# Visualization
plt.figure(figsize=(15, 10))

# Row 1: Original
plt.subplot(2, 3, 1)
plt.imshow(img, cmap="gray")
plt.title("Original Image")
plt.axis("off")

plt.subplot(2, 3, 4)
plt.imshow(magnitude_spectrum, cmap="gray")
plt.title("Original Spectrum")
plt.axis("off")

# Row 2: ILPF
plt.subplot(2, 3, 2)
plt.imshow(img_ilpf, cmap="gray")
plt.title(f"ILPF Output (D0={d0_lp})")
plt.axis("off")

plt.subplot(2, 3, 5)
plt.imshow(spectrum_ilpf, cmap="gray")
plt.title("ILPF Spectrum")
plt.axis("off")

# Row 3: GHPF
plt.subplot(2, 3, 3)
plt.imshow(img_ghpf, cmap="gray")
plt.title(f"GHPF Output (D0={d0_hp})")
plt.axis("off")

plt.subplot(2, 3, 6)
plt.imshow(spectrum_ghpf, cmap="gray")
plt.title("GHPF Spectrum")
plt.axis("off")

plt.tight_layout()
output_file = "assets/result.png"
plt.savefig(output_file)
print(f"Results saved to {output_file}")
