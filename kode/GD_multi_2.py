import numpy as np
import pandas as pd
from pathlib import Path
import matplotlib.pyplot as plt
from config import NOISE

#----Parametrene som jeg kan ændre på----
Iterations = 30
alpha = 0.01

def theta_init(X, low=-10, high=10):
    #Theta er parametrene; theta[0]=a & theta[1]=b
    return np.random.uniform(low, high, (X.shape[1], 1))
    
def compute_cost(X, y, theta):
    #Samlet kvadratsum; X matrixmultipliceret med vægte (theta) minus y-værdi
    return float(np.sum((X @ theta-y)**2))
#a og b er de vægte som modellen skruer på, de ligger i X som X[0] og X[1], y er den sidste kolonne med y-værdierne
# cost bliver beregnet via. 

def gradient_descent(X, y, iterations=Iterations, learningrate = alpha):
    # --Henter vektordataen og lægger dem i nye variable--
    X = np.array(X, dtype=float)
    y = np.array(y, dtype=float)
    #Ændrer fra en kolonne til 2D-matrix på formen (m,1)
    y_new = y.reshape(-1, 1)
    m,_ = X.shape

    # --Tager længden af X vektoren, til gennemsnitsbrug--
    m = len(X)

    # --Startgæt for startværdier--
    theta = theta_init(X).reshape(-1)
    print(theta[0], theta[1])

    # --Gemmer data for loss-funktion, a & b til graf brug senere--
    cost_list=[compute_cost(X,y,theta)]
    a_his = [float(theta[0])]
    b_his = [float(theta[1])]


    for _ in range(iterations):
        #X.dot(theta) el. X @ theta = modellens gæt, der ganges første kolonne med a/X.[0] og derefter anden kolonne med b/X.[1] 
        error = X @ theta - y
        gradients = (2/m)*(X.T @ error)
        theta -= learningrate * gradients

        cost_list.append(compute_cost(X,y,theta))
        #print(cost_list)
        a_his.append(theta[0])
        b_his.append(theta[1])
        #y_pred = X.dot(theta)
        #cost_value = 1/(2*len(y))*((y_pred - y)**2)
      
    print(f"Kørsel ved støj = {NOISE}")
    print("Vægte: a:", theta[0], "b", theta[1])

    #Tegn tabsfunktionens udvikling
    plt.plot(cost_list)
    plt.xlabel("Iterationer")
    plt.ylabel("Kvadratsum")
    plt.title(f"Loss pr. iteration ved støj = {NOISE}")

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
y_pred_grid = (
    X[:, 0, None, None] * A[None, :, :]
    + X[:, 1, None, None] * B[None, :, :]
)
loss_grid = np.sum((y_pred_grid - y[:, None, None]) ** 2, axis=0)

#Loss-landskabet tegnes
fig = plt.figure()
ax = fig.add_subplot(111, projection="3d")
ax.plot_surface(A, B, loss_grid, cmap="viridis", alpha=0.8)
ax.plot(a_his, b_his, cost_list, "ro-", markersize=3)

#Navngiver akserne
ax.set_xlabel("a")
ax.set_ylabel("b")
ax.set_zlabel("Loss (kvadratsum)")
ax.set_title(f"Loss-landskab ved støj = {NOISE}")

plt.show()
