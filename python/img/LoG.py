import numpy as np
import matplotlib.pyplot as plt

# 1. Define parameters
sigma = 1.5
size = 100  # Grid resolution for a smooth mesh
limit = 5 * sigma

# 2. Create a 2D spatial grid centered at (0, 0)
x = np.linspace(-limit, limit, size)
y = np.linspace(-limit, limit, size)
X, Y = np.meshgrid(x, y)

# 3. Compute the Laplacian of Gaussian (LoG)
# Standard formula: ((x^2 + y^2 - 2*sigma^2) / sigma^4) * exp(-(x^2 + y^2) / (2*sigma^2))
# Note: Negated here (-1 * ...) to produce the classic upward "Mexican hat" peak
R_sq = X**2 + Y**2
LoG = -((R_sq - 2 * sigma**2) / (sigma**4)) * np.exp(-R_sq / (2 * sigma**2))

# 4. Plot the 3D surface mesh
fig = plt.figure(figsize=(9, 7))
ax = fig.add_subplot(111, projection="3d")

surf = ax.plot_surface(
    X,
    Y,
    LoG,
    cmap="viridis",  # Highlights positive peak (red) vs. negative trough (blue)
    edgecolor="black",
    linewidth=0.2,
    alpha=0.9,
    rstride=3,
    cstride=3,
    antialiased=True,
)

# Labels and styling
ax.view_init(elev=28, azim=45)
ax.set_xticklabels([])
ax.set_yticklabels([])
ax.set_zticklabels([])

# fig.colorbar(surf, ax=ax, shrink=0.6, aspect=15, pad=0.1, label="Amplitude")
plt.tight_layout()
# plt.show()
plt.savefig("LoG.svg")
