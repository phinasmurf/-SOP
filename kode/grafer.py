import numpy as np
import matplotlib.pyplot as plt
from mpl_toolkits.mplot3d.axes3d import Axes3D


fig = plt.figure()
ax1 = fig.add_subplot(111, projection='3d')

ax1.set_xlim(0,10)
ax1.set_ylim(0,10)
ax1.set_zlim(0,10)

ax1.set_xlabel("x")
ax1.set_ylabel("y")
ax1.set_zlabel("z")

#plot af funktion af to variable i 3d rum
def f(x,y):    
    return 1*x + 1*y + 1

x = np.linspace(-10, 10, 100)
y = np.linspace(-10, 10, 100)

# Lav gitter værdierne
X,Y = np.meshgrid(x, y)
Z = f(X, Y)

fig = plt.figure(figsize=(14,6))

# `ax` is a 3D-aware axis instance because of the projection='3d'
#  keyword argument to add_subplot
ax = fig.add_subplot(1, 2, 1, projection='3d')
ax.set_xlabel("x")
ax.set_ylabel("y")
ax.set_zlabel("z")

p = ax.plot_surface(X, Y, Z, rstride=4, cstride=4, linewidth=0)

# surface_plot with color grading and color bar
ax = fig.add_subplot(1, 2, 2, projection='3d')
p = ax.plot_surface(X, Y, Z, rstride=1, cstride=1,
    cmap=plt.cm.coolwarm, linewidth=0, antialiased=False)
cb = fig.colorbar(p, shrink=0.5)
 #https://www.sfu.ca/~jtmulhol/py4math/matplotlib/04-multivariable/

plt.show()