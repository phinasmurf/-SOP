import numpy as np
import matplotlib.pyplot as plt 
from pathlib import Path
import pandas as pd
from config import NOISE

#Definerer de originale parametre 
a = 5
b = 2

#Antal datapunkter
n = 100

#Generer inputdata for x,y værdierne 
x = np.random.uniform(-5, 5, n)
y = np.random.uniform(-5, 5, n)

#Ideel z-værdi
z_ideal = a*x+b*y

#-----------------Støj genering---------------
noise =  np.random.normal(0, NOISE, n)
z_data = z_ideal + noise

# Pakker data til algoritmen
#X = np.column_stack((x, y))

#Gemmer data til csv fil som GD_multi kan læse
pd.DataFrame({
    "x":x,
    "y":y,
    "z": z_data
}).to_csv(Path(__file__).with_name("data.csv"), index=False)

#Visualiser data
plt.scatter(range(n), z_ideal, label="Ideelle værdier")
plt.scatter(range(n), z_data, label="Data med støj")

plt.xlabel("Observation")
plt.ylabel("y")
plt.title(f"Støj = {NOISE}")
plt.legend()
plt.show()