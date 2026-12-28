import numpy as np
import matplotlib.pyplot as plt

# 1. Create a 2D frequency grid centered at (0, 0)
size = 200
u = np.linspace(-100, 100, size)
v = np.linspace(-100, 100, size)
U, V = np.meshgrid(u, v)

# Notch parameters
# Pairs of symmetric notch centers (u_k, v_k) and (-u_k, -v_k)
notch_centers = [(0, 0)]
D0 = 45.0  # Notch cutoff radius
D1 = 15.0  # Notch cutoff radius
n = 2  # Order for the Butterworth notch filter

# 2. Initialize Notch Reject filter transfer functions to 1.0 (pass all)
H_ideal_nr = np.ones_like(U)
H_butter_nr = np.ones_like(U)
H_gauss_nr = np.ones_like(U)

# Multiply symmetric pairs of shifted high-pass filters for each center
for uk, vk in notch_centers:
    # Distances to (+uk, +vk) and (-uk, -vk)
    Dk = np.sqrt((U - uk) ** 2 + (V - vk) ** 2)
    D_neg_k = np.sqrt((U + uk) ** 2 + (V + vk) ** 2)

    # Ideal Notch Reject
    H_ideal_nr *= np.where((D1 <= Dk) & (Dk <= D0), 0.0, 1.0)

    # Butterworth Notch Reject (with epsilon to prevent division by zero at centers)
    eps = 1e-8
    H_butter_nr *= (1.0 / (1.0 + (D0 / (Dk + eps)) ** (2 * n))) * (1.0 / (1.0 + (D0 / (D_neg_k + eps)) ** (2 * n)))

    # Gaussian Notch Reject
    H_gauss_nr *= (1.0 - np.exp(-(Dk**2) / (2 * D0**2))) * (1.0 - np.exp(-(D_neg_k**2) / (2 * D0**2)))

# Organize filters for plotting
filters = [
    ("Ideal Notch Reject", H_ideal_nr, "viridis"),
    (f"Butterworth Notch Reject (n={n})", H_butter_nr, "viridis"),
    ("Gaussian Notch Reject", H_gauss_nr, "viridis"),
]

# 3. Plot as 3D surface meshes
fig = plt.figure(figsize=(15, 5.5))

for idx, (title, H, cmap) in enumerate(filters, start=1):
    ax = fig.add_subplot(1, 3, idx, projection="3d")

    ax.plot_surface(U, V, H, cmap=cmap, edgecolor="k", linewidth=0.15, rstride=6, cstride=6, antialiased=True)

    ax.set_title(title, fontsize=12, pad=8)
    ax.set_zlim(0, 1.05)

    # Remove numbered ticks
    ax.set_xticklabels([])
    ax.set_yticklabels([])
    ax.set_zticklabels([])  # ty: ignore[not-callable]

    ax.view_init(elev=32, azim=45)

plt.tight_layout(rect=[0, 0, 1, 0.92])
plt.savefig("band.svg")
