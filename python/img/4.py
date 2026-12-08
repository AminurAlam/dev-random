import numpy as np
import matplotlib.pyplot as plt

s = 15
f = 100
x = np.linspace(-s, s, s * f)
y = np.where(np.abs(x) < 1, 1, 0)
t = np.fft

freq = t.fftshift(t.fftfreq(len(x), d=1 / f))
mag = np.abs(t.fftshift(t.fft(y))) / f

plt.figure(figsize=(12, 6), tight_layout=True)
plt.plot(x, y, linewidth=2, label="Step Function")
plt.plot(freq, mag, linewidth=2, label="Fourier Transform")
plt.grid(True)
plt.xlim(-s, s)
plt.legend()

plt.savefig("assets/ft1.svg")
# plt.show()
