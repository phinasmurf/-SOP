import numpy as np
import matplotlib.pyplot as plt
import pandas as pd
from pathlib import Path

# Parametre jeg kan skrue på i gradient descent
#learning_rate = 0.01
#iterations = 200

def gradient_descent(X, y, learning_rate=0.002, iterations=200):
    #Sørger for dataene we NumPy-arrays
    X = np.array(X, dtype=float)
    y = np.array(y, dtype=float).flatten()

    # Antal observationer og inputvariable
    m, n = X.shape

    # Startværdier
    w = np.zeros(n)  # én vægt per inputvariabel

    cost_history = [np.sum((X @ w -y)**2)]
    a_history = [w[0]]
    b_history = [w[1]]

    # gradient descent 
    for _ in range(iterations):
        # Beregn modellens forudsigelser
        y_pred = X @ w 

        # Beregn afvigelsen
        error = y_pred - y

        # Beregn den partielle afledte af kvadratsum
        dw = 2 * (X.T @ error)

        # Opdater parametrene
        w -= learning_rate * dw

        # Beregn tabsfunktion en efter opdateringen mht mindste kvadraters metode 
        sum_squared_errors = np.sum((X @ w - y) ** 2)
        a_history.append(w[0])
        b_history.append(w[1])
        cost_history.append(sum_squared_errors)

    print("Vægte:", w)
    #print("Konstantled:", b)
    print("Kvadratsumsafvigelsen:", cost_history[-1])
    
    # Tegn tabsfunktionens udvikling
    plt.plot(cost_history)
    plt.xlabel("Iterationer")
    plt.ylabel("Kvadratsum")
    plt.title("Gradient descent")
    plt.show()
    return w, a_history, b_history, cost_history


data = pd.read_csv(Path(__file__).with_name("data.csv"))
X = data[["x1", "x2"]].to_numpy(dtype=float)
y = data["y"].to_numpy(dtype=float)

w, a_history, b_history, cost_history = gradient_descent(
    X, y, 
    learning_rate = 0.00108,
    iterations=30
)

# Hold konstantleddet fast, og varier vægtene a og b
#c_fixed = b

span_a = max(1, abs(w[0]))
span_b = max(1, abs(w[1]))

#a_values = np.linspace(w[0] - span_a, w[0] + span_a, 100)
#b_values = np.linspace(w[1] - span_b, w[1] + span_b, 100)
a_values = np.linspace(-10, 10, 100)
b_values = np.linspace(-10, 10, 100)
A, B = np.meshgrid(a_values, b_values)

# Beregn loss for alle kombinationer af a og b
y_pred_grid = (
    X[:, 0, None, None] * A[None, :, :]
    + X[:, 1, None, None] * B[None, :, :]
    #+ c_fixed
)
loss_grid = np.sum((y_pred_grid - y[:, None, None]) ** 2, axis=0)

# Tegn loss-landskabet
fig = plt.figure()
ax = fig.add_subplot(111, projection="3d")
ax.plot_surface(A, B, loss_grid, cmap="viridis", alpha=0.8)
ax.plot(a_history, b_history, cost_history, "ro-", markersize=3)

ax.set_xlabel("a")
ax.set_ylabel("b")
ax.set_zlabel("Loss (kvadratsum)")
ax.set_title(f"Loss-landskab")
# {c_fixed:.2f}

plt.show()