import numpy as np
import matplotlib.pyplot as plt

s = 15
f = 100
x = np.linspace(-s, s, s * f)
y = np.where(np.abs(x) < 1, 1, 0)

fft_result = np.fft.fft(y)
fft_shift = np.fft.fftshift(fft_result)

freqs = np.fft.fftfreq(len(x), d=1 / f)
freqs_shift = np.fft.fftshift(freqs)
magnitude = np.abs(fft_shift) / f

plt.figure(figsize=(12, 6))
plt.plot(x, y, linewidth=2, label="Step Function")
plt.plot(freqs_shift, magnitude, linewidth=2, label="Fourier Transform")
plt.grid(True)
plt.xlim(-s, s)
plt.legend()

plt.savefig("assets/ft1.svg")
# plt.show()
