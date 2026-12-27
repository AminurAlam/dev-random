import numpy as np
import matplotlib.pyplot as plt

# Input intensity range for an 8-bit grayscale image (0 to 255)
L = 256
r = np.linspace(0, L - 1, L)

# 1. Image Negative: s = (L - 1) - r
s_neg = (L - 1) - r

# 2. Log Transformation: s = c * log(1 + r)
c_log = (L - 1) / np.log(1 + (L - 1))
s_log = c_log * np.log(1 + r)

# 3. Power-Law (Gamma) Transformation: s = c * (r ** gamma)
gammas = [0.2, 0.5, 1.0, 2.0, 4.0]

# 4. Piecewise-Linear Transformation (Contrast Stretching)
# Control points: (0, 0) -> (r1, s1) -> (r2, s2) -> (255, 255)
r1, s1 = 70, 25
r2, s2 = 180, 230
s_pw = np.interp(r, [0, r1, r2, L - 1], [0, s1, s2, L - 1])

# Create 2x2 subplot layout
fig, axes = plt.subplots(2, 2, figsize=(11, 9))

# Plot 1: Negative
ax = axes[0, 0]
ax.plot(r, r, "--", color="gray", alpha=0.5, label="Identity ($s=r$)")
ax.plot(r, s_neg, color="crimson", linewidth=2.2, label="$s = (L-1) - r$")
ax.set_title("1. Negative Transformation")
ax.legend()

# Plot 2: Log
ax = axes[0, 1]
ax.plot(r, r, "--", color="gray", alpha=0.5, label="Identity ($s=r$)")
ax.plot(r, s_log, color="royalblue", linewidth=2.2, label="$s = c \\log(1 + r)$")
ax.set_title("2. Log Transformation")
ax.legend()

# Plot 3: Power-Law (Gamma)
ax = axes[1, 0]
for g in gammas:
    s_gamma = (L - 1) * ((r / (L - 1)) ** g)
    linestyle = "--" if g == 1.0 else "-"
    ax.plot(r, s_gamma, linestyle=linestyle, linewidth=2.0, label=f"$\\gamma = {g}$")
ax.set_title("3. Power-Law (Gamma) Transformation")
ax.legend()

# Plot 4: Piecewise-Linear
ax = axes[1, 1]
ax.plot(r, r, "--", color="gray", alpha=0.5, label="Identity ($s=r$)")
ax.plot(r, s_pw, color="forestgreen", linewidth=2.2, label="Contrast Stretching")
ax.scatter([r1, r2], [s1, s2], color="black", zorder=5)
ax.annotate(f"$(r_1={r1}, s_1={s1})$", (r1, s1), xytext=(r1 + 10, s1 - 15), fontsize=9)
ax.annotate(f"$(r_2={r2}, s_2={s2})$", (r2, s2), xytext=(r2 - 90, s2 + 10), fontsize=9)
ax.set_title("4. Piecewise-Linear Transformation")
ax.legend()

# Shared formatting for all subplots
for ax in axes.flat:
    # ax.set_xlabel("Input Intensity, $r$")
    # ax.set_ylabel("Output Intensity, $s$")
    ax.set_xlim(0, L - 1)
    ax.set_ylim(0, L - 1)
    ax.grid(True, linestyle=":", alpha=0.6)

plt.tight_layout(rect=[0, 0, 1, 0.94])
plt.savefig("trans.svg")
