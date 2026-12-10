import numpy as np
import pandas as pd
from pathlib import Path
import matplotlib.pyplot as plt

#Parametrene som jeg kan ændre på
Iterations = 101
alpha = 0.02

def theta_init(X):
    theta = np.random.randn(len(X[0]), 1)
    return theta

def gradient_descent(X, y, iterations=Iterations, learningrate = alpha):
    # --Henter vektordataen og lægger dem i nye variable--
    X = np.array(X, dtype=float)
    y = np.array(y, dtype=float)
    y_new = np.reshape(y,(len(y), 1))

    # --Tager længden af X vektoren, til gennemsnitsbrug--
    m = len(X)

    # --Startgæt for startværdier--
    theta = theta_init(X)

    # --Gemmer data for lossfunktion, a & b til graf brug senere--
    cost_list=[]
    a_his = [theta[0]]
    b_his = [theta[1]]

    for i in range(iterations):
        gradients = 2/m * X.T.dot(X.dot(theta)-y_new)
        theta -= learningrate * gradients
        y_pred = X.dot(theta)
        cost_value = 1/(2*len(y))*((y_pred - y)**2)
        #Calculate the loss for each training instance
        total = 0
        for i in range(len(y)):
            total += cost_value[i][0] 
            #Calculate the cost function for each iteration
        cost_list.append(total)
        a_his.append(theta[0])
        b_his.append(theta[1])

    print("Vægte: a:", theta[0], "b", theta[1])

    #Tegn tabsfunktionens udvikling
    plt.plot(cost_list)
    plt.xlabel("Iterationer")
    plt.ylabel("Kvadratsum")
    plt.title("Gradient descent")

    #Returnerer de nødvendige værdier
    return theta, a_his, b_his, cost_list

#Henter data fra csv filen, kører hver iteration så det hele tiden er opdateret
data = pd.read_csv(Path(__file__).with_name("data.csv"))
X = data[["x1", "x2"]].to_numpy(dtype=float)
y = data["y"].to_numpy(dtype=float)

#Kør gradient descent og modtag givne værdier fra funktionen
theta, a_his, b_his, cost_list = gradient_descent(X,y)

# --Tegn loss landskab --

#Sætter faste grænser for det 3 dimensionelle rum
a_span = np.linspace(-10, 10, 100)
b_span = np.linspace(-10, 10, 100)
A, B = np.meshgrid(a_span, b_span)
# https://numpy.org/doc/stable/reference/generated/numpy.meshgrid.html 
#Beregning af loss for alle kombinationer af a og b
#Tomt 100x100 array, til at gemme hvert vægtpar
loss_grid = np.zeros_like(A)
for j in range(len(b_span)):
    for i in range(len(a_span)):
        y_pred = X[:,0] * a_span[i] + X[:,1] * b_span[j]
        loss_grid[j,i] = np.sum((y_pred-y)**2)

#Loss-landskabet tegnes
fig = plt.figure()
ax = fig.add_subplot(111, projection="3d")
ax.plot_surface(A, B, loss_grid, cmap="viridis", alpha=0.8)
ax.plot(a_his, b_his, cost_list, "ro-", markersize=3)

#Navngiver akserne
ax.set_xlabel("a")
ax.set_ylabel("b")
ax.set_zlabel("Loss (kvadratsum)")
ax.set_title(f"Loss-landskab")

plt.show()
