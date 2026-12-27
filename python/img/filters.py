import numpy as np
import matplotlib.pyplot as plt

# 1. Create a 2D frequency grid centered at (0, 0)
size = 200
u = np.linspace(-100, 100, size)
v = np.linspace(-100, 100, size)
U, V = np.meshgrid(u, v)

# Distance from the center of the frequency plane
D = np.sqrt(U**2 + V**2)

# Filter parameters
D0 = 35.0  # Cutoff frequency radius
n = 2  # Order of the Butterworth filter

# 2. Define Low-Pass Filter transfer functions H_lp(u, v)
H_ideal_lp = np.where(D <= D0, 1.0, 0.0)
H_butter_lp = 1.0 / (1.0 + (D / D0) ** (2 * n))
H_gauss_lp = np.exp(-(D**2) / (2 * (D0**2)))

# 3. Define High-Pass Filter transfer functions H_hp(u, v) = 1 - H_lp(u, v)
H_ideal_hp = 1.0 - H_ideal_lp
H_butter_hp = 1.0 - H_butter_lp
H_gauss_hp = 1.0 - H_gauss_lp

# Organize filters for plotting
filters = [
    ("Ideal LPF", H_ideal_lp, "viridis"),
    (f"Butterworth LPF (n={n})", H_butter_lp, "viridis"),
    ("Gaussian LPF", H_gauss_lp, "viridis"),
    ("Ideal HPF", H_ideal_hp, "plasma"),
    (f"Butterworth HPF (n={n})", H_butter_hp, "plasma"),
    ("Gaussian HPF", H_gauss_hp, "plasma"),
]

# 4. Plot as 3D surface meshes
fig = plt.figure(figsize=(15, 9))
# fig.suptitle(f"2D Frequency-Domain Filter Meshes ($D_0 = {D0}$)", fontsize=16, fontweight="bold")

for idx, (title, H, cmap) in enumerate(filters, start=1):
    ax = fig.add_subplot(2, 3, idx, projection="3d")

    # Render the surface mesh (rstride/cstride control mesh density)
    ax.plot_surface(U, V, H, cmap=cmap, edgecolor="k", linewidth=0.15, rstride=6, cstride=6, antialiased=True)

    ax.set_title(title, fontsize=12, pad=8)
    # ax.set_xlabel("u")
    # ax.set_ylabel("v")
    # ax.set_zlabel("H(u, v)")
    ax.set_zlim(0, 1.05)
    ax.set_xticklabels([])
    ax.set_yticklabels([])
    ax.set_zticklabels([])
    ax.view_init(elev=28, azim=45)

plt.tight_layout(rect=[0, 0, 1, 0.94])
plt.savefig("filters.svg")
