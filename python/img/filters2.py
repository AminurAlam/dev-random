import numpy as np
import matplotlib.pyplot as plt

# 1. Create a 2D frequency grid centered at (0, 0)
N = 300
u = np.linspace(-N // 2, N // 2, N)
v = np.linspace(-N // 2, N // 2, N)
U, V = np.meshgrid(u, v)

# Radial distance from the center (DC component)
D = np.sqrt(U**2 + V**2)

# 2. Define filter parameters
D0 = 30  # Cutoff radius for Low-Pass / High-Pass
D_low = 25  # Inner cutoff for Band-Pass
D_high = 55  # Outer cutoff for Band-Pass
W = 10  # Width of the Notch filter

# Symmetric periodic noise locations for the Notch filter
u0, v0 = 40, -40
D_notch1 = np.sqrt((U - u0) ** 2 + (V - v0) ** 2)
D_notch2 = np.sqrt((U + u0) ** 2 + (V + v0) ** 2)

# 3. Compute Gaussian filter transfer functions (smooth transitions)
# Low-Pass Filter
H_low = np.exp(-(D**2) / (2 * (D0**2)))

# High-Pass Filter
H_high = 1 - H_low

# Band-Pass Filter (difference of two Gaussian Low-Pass filters)
H_band = np.exp(-(D**2) / (2 * (D_high**2))) - np.exp(-(D**2) / (2 * (D_low**2)))
H_band = H_band / H_band.max()  # Normalize peak to 1 for clear visualization

# Notch Reject Filter (blocks symmetric frequencies at ±(u0, v0))
H_notch = (1 - np.exp(-(D_notch1**2) / (2 * (W**2)))) * (1 - np.exp(-(D_notch2**2) / (2 * (W**2))))

# 4. Plot all four filters as 3D surfaces
filters = [
    ("Low-Pass (Smoothing)", H_low),
    ("High-Pass (Sharpening / Edges)", H_high),
    ("Band-Pass (Feature Isolation)", H_band),
    ("Notch Reject (Periodic Noise Removal)", H_notch),
]

fig = plt.figure(figsize=(13, 10))

for idx, (title, H) in enumerate(filters, start=1):
    ax = fig.add_subplot(2, 2, idx, projection="3d")
    surf = ax.plot_surface(
        U,
        V,
        H,
        cmap="viridis",
        edgecolor="none",
        rstride=2,
        cstride=2,
        antialiased=True,
    )
    ax.set_title(title, fontsize=12, fontweight="bold", pad=12)
    # ax.set_xlabel("u (Freq X)")
    # ax.set_ylabel("v (Freq Y)")
    # ax.set_zlabel("Gain H(u, v)")
    ax.set_xticklabels([])
    ax.set_yticklabels([])
    ax.set_zticklabels([])
    ax.set_zlim(0, 1.05)
    ax.view_init(elev=30, azim=45)

plt.tight_layout()
# plt.show()
plt.savefig("filters2.svg")
