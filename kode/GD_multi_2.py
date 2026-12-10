import numpy as np
import pandas as pd
from pathlib import Path

#Parametrene som jeg kan ændre på
Iterations = 101
alpha = 1

def theta_init(X):
    theta = np.random.randn(len(X[0]), 1)
    return theta

def gradient_descent(X, y, iterations=Iterations, learningrate = alpha):
    # --Henter vektordataen og lægger dem i nye variable--
    X = np.array(X, dtype=float)
    y = np.array(y, dtype=float)

    # --Tager længden af X vektoren, til gennemsnitsbrug--
    m = len(X)

    # --Startgæt for startværdier--
    theta = theta_init(X)

    # --Gemmer data for lossfunktion, a & b til graf brug senere--
    cost_list=[]
    a_his = [theta[0]]
    b_his = [theta[1]]

    for i in range(iterations):
        #Starter med at beregne modellens forudsigelser, derefter afvigelsen
        y_pred = X @ theta
        error = y_pred - y

        #Beregner den partielle afledte af kvadratsummen og beregner gradienten
        partial_theta = 2/m *(X.T @ error)
        theta -= learningrate * partial_theta

        #Beregner summen af mindste kvadraters fejl og lægger det i cost listen
        cost_value = np.sum(1/(2*len(y))*((y_pred-y)**2))
        cost_list.append(cost_value)

    print("Vægte: a:", theta[0], "b", theta[1])

#Henter data fra csv filen, kører hver iteration så det hele tiden er opdateret
data = pd.read_csv(Path(__file__).with_name("data.csv"))
X = data[["x1", "x2"]].to_numpy(dtype=float)
y = data["y"].to_numpy(dtype=float)



gradient_descent(X,y)