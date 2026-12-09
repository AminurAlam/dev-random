import numpy as np
import matplotlib.pyplot as plt

s, f = 15, 100
x = np.linspace(-s, s, s * f)
y = np.where(np.abs(x) < 1, 1, 0)
t = np.fft

freq = t.fftshift(t.fftfreq(len(x), d=1 / f))
mag = np.abs(t.fftshift(t.fft(y))) / f

plt.figure(figsize=(6, 3), tight_layout=True)
plt.plot(x, y, linewidth=2)
plt.plot(freq, mag, linewidth=2)
plt.grid(True)
plt.xlim(-s, s)

# plt.savefig("assets/4.svg")
plt.show()
