import numpy as np
import matplotlib.pyplot as plt
from matplotlib.animation import FuncAnimation, PillowWriter

# Parameters
core_thickness = 2.0
x_vals = np.linspace(-2, 2, 100)
z_vals = np.linspace(0, 10, 200)
X, Z = np.meshgrid(x_vals, z_vals)

# Wave parameters
k = 2 * np.pi / 1.55  # Wavenumber
omega = 2 * np.pi * 0.2  # Frequency

# Electric field (TE mode): Ey
def get_Ey(t):
    return np.cos(np.pi * X / core_thickness) * np.cos(k * Z - omega * t)

# Set up 3D figure
fig = plt.figure(figsize=(12, 5))
ax = fig.add_subplot(111, projection='3d')
ax.set_title("TE Mode: Electric Field Ey Propagating in z-direction")
ax.set_xlabel("x (Confined Direction)")
ax.set_ylabel("z (Propagation Direction)")
ax.set_zlabel("Ey Field Amplitude")
ax.set_zlim(-1.2, 1.2)
ax.set_xlim(-2, 2)
ax.set_ylim(0, 10)
ax.view_init(elev=30, azim=-60)

# Initial Ey surface
Ey_surface = ax.plot_surface(X, Z, get_Ey(0), cmap='Blues', alpha=0.8, edgecolor='none')

# Update function
def update(t):
    global Ey_surface
    Ey_surface.remove()
    Ey_surface = ax.plot_surface(X, Z, get_Ey(t), cmap='Blues', alpha=0.8, edgecolor='none')
    return Ey_surface,

# Create animation
ani = FuncAnimation(fig, update, frames=np.linspace(0, 20, 80), interval=100)

# Save as GIF
ani.save("TE_mode_Ey_only_animation.gif", writer=PillowWriter(fps=10))
print("✅ Saved as TE_mode_Ey_only_animation.gif")
