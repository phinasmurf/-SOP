#set document(
  title: [Optimering af multivariable funktioner],
)

#let bilag(body, caption: none) = {
  figure(
    body,
    kind: "bilag",
    supplement: [Bilag],
    caption: caption,
    numbering: "1",
  )
}

// Gør det muligt for lange kodebilag at skifte side, sætter titlen øverst og venstrestiller indholdet
#show figure.where(kind: "bilag"): set block(breakable: true)
#show figure.where(kind: "bilag"): set figure.caption(position: top)
#show figure.where(kind: "bilag"): set align(left)
#show raw.where(block: true): set align(left)

#set page(
  paper: "a4",
  margin: (x: 2.5cm, y: 3cm),
  numbering: none,
)

#set text(
  size: 10.5pt,
  lang: "da",
  font: "Times New Roman"
)

#set par(
  justify: true,
  leading: 0.65em,
)

#import "@preview/numbly:0.1.0": numbly
#set heading(
  numbering: "1.1 "
)

// Heading styling
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  set text(size: 22pt, weight: "bold")
  block(
    above: 1.5em,
    below: 1em,
    text(fill: rgb("#1e40af"), it)
  )
}

#show heading.where(level: 2): it => {
  set text(size: 16pt, weight: "semibold")
  block(
    above: 1.2em,
    below: 0.8em,
    text(fill: rgb("#2563eb"), it)
  )
}

#show heading.where(level: 3): it => {
  set text(size: 13pt, weight: "medium")
  block(
    above: 1em,
    below: 0.6em,
    it.body
  )
}

// Link styling
#show link: it => {
  set text(fill: rgb("#2563eb"))
  underline(it)
}

// Code styling
#show raw.line: line => {
  if line.count > 1 [
    #box(stack(
      dir: ltr,
      box(width: 16pt)[
        #line.number
      ],
      line.body,
    ))
  ] else [
    #line.body
  ]
}


#set text(lang: "da")

#import "@preview/wordometer:0.1.6": word-count


Optimering spiller en central rolle i mange af de teknologier, der anvendes i dag, fra ruteplanlægning og ressourcefordeling til moderne kunstig intelligens. Særligt inden for machine learning er det nødvendigt at finde de parametre, der giver den bedst mulige model ud fra store mængder data. Når antallet af variable bliver stort, bliver analytiske løsninger ofte upraktiske, og numeriske algoritmer bliver derfor nødvendige. I denne opgave skal der undersøges, hvordan optimeringsalgoritmer kan finde løsninger til multivariable problemer, og hvordan de anvendes i machine learning. \ 

*Hvordan kan jeg minimere kvadratsums afvigelsen ved funktioner af to variable ved hjælp af partiel afledte?* \

  - Redegør for begreberne funktioner af flere variable og differentation af disse med henblik på bestemmelse af globale og lokale minima og maksima. 
  - Redegør for matematikken bag en optimeringsalgoritme (f.eks. gradient descent, Adam eller RMSprop) samt for brugen af optimering af multivariable funktioner i machine learning.
  - Generér data, som du kan analysere algoritmen ud fra.
  - Analysér, hvordan din valgte algoritme optimerer parametrene i en multivariabel model, og undersøg, hvordan dens evne til at finde en optimal model påvirkes af stigende støj i datasættet.
  - Perspektivér til, hvordan optimering af multivariable funktioner anvendes til at træne mo- deller inden for machine learning.

#pagebreak()

#align(center)[
    #title()
    Josephine Holmbo Brandt \
Vejledere: Bo Larsen (bola) & Peter Snoer Jensen (psj) \
H.C. Ørsted Gymnasium \
Sidetal: \
Antal tegn:

#image( "/img/forsideimg.png", width: 80%,
), \
]

#pagebreak()
#heading(outlined: false, numbering: none)[Resumé]
Opgaven undersøger hvordan partielle afledte og gradienter bruges i en optimeringsalgoritme til at optimere en funktion af flere variable ud fra et datasæt med stigende støj. Der bliver redegjort for differentiation af funktioner med flere variable hvorved partielle afledte, gradienter og ekstrema forklares.

Der bliver produceret et program som genererer data ud fra en given matematisk model. Yderligere bliver der lagt støj ved brug af en normalfordeling til datasættet. Ud fra de generede data bliver der analyseret for optimeringsalgoritmen gradient descents evne til at finde minimum ved bestemte learning rates. Bagefter bliver gradient descent analyseret ud fra dens evne til at finde parametrene til den oprindelige model med stigende støj i datasættet. Analysen foregår ud fra gradient descents evne til at finde minimum og ud fra hvor tæt på den oprindelige model parameterne kommer.
Til sidst perspektiveres brugen af optimering af multivariable til machine learning-modeller. Her er der fokus på forskelel og ligheder mellem optimering af en simpel model med to parametre og store modeller med tusindvis til millioner af parametre. 

Opgaven konkluderer at man kan minimere kvadratsums afvigelsen ved funktioner af to variable ved hjælp af partielle afledte ved at opstille en tabsfunktion over en matematisk models parametre og derved bruge gradientvektoren til numerisk at nærme sig minimum. Yderligere konkluderes det, at gradient descent kan finde det underliggende mønster i data ved lave støjniveauer, men at høje støjniveauer forskyder tabsfunktionens minimum og dermed forhindrer algoritmen i at finde de oprindelige parametre. Men det var stadig muligt for algoritmen at finde det forskudte minimum. Til slut konkluderes det at der er stor forskel på optimering af to parametre fremfor de tusinde til millioner af parametre som machine learning-modeller skal optimere, men at det grundlæggende matematiske princip bag ved optimering af to parametre er det samme ved store machine learning modeller.

#pagebreak()
#outline(title: "Indholdsfortegnelse")
Forsideillustration: Egen illustration, senere anvendt som @ll_stoj100 i analysen.

#pagebreak()
#counter(page).update(1)
#set page(
  footer: context [
    #align(center)[]
    Side #counter(page).display("1") af #counter(page).final().first()
  ],
)
#word-count(total => [
= Indledning
Optimering er et vigtigt redskab i vores samfund. Det anvendes til mange forskellige opgaver, alt fra hvordan man kan lave de sundeste müslibarer med den sammensætning af ingredienser som er billigst til billedgenkendelse i machine learning. Ved en machine learning-model på tusinde parametre er en analytisk tilgang ikke specielt effektiv, og det er her hvor optimeringen af multivariable funktioner kommer ind i billedet. Ved hjælp af partielle afledte kan optimeringsalgoritmer numerisk finde de bedste parametre til en model ud fra et datasæt. 

Formålet med opgaven er at undersøge det matematiske grundlag bag numerisk optimering i machine learning. Dette gøres ved at analysere optimeringen af en funktion af to variable ved hjælp af mindste kvadraters metode. I opgaven bliver der således redegjort for funktioner af flere variable med fokus på partielle afledte og gradienter, og deres sammenhæng i optimeringsalgoritmen Gradient Descent. Herefter vil gradient descent algoritmen blive analyseret på syntetisk data med fokus på dens evne til at finde det underliggende mønster i et datasæt med stigende støj. Til slut bliver der perspektiveret til hvordan optimeringen af multivariable funktioner anvendes til træning af store machine learning-modeller.\

*Hvordan kan jeg minimere kvadratsums afvigelsen ved funktioner af to variable ved hjælp af partiel afledte?* \


- Der vil blive redegjort for begreberne funktioner af flere variable og differentation af disse med henblik på bestemmelse af globale og lokale minima og maksima. 
- Der vil blive redegjort for, matematikken bag en optimeringsalgoritme (f.eks. gradient descent, Adam eller RMSprop) samt for brugen af optimering af multivariable funktioner i machine learning.
- Der vil blive genereret data, som algoritmen kan analyseres ud fra.
- Der vil blive analyséret for, hvordan den valgte algoritme optimerer parametrene i en multivariabel model, og undersøges, hvordan dens evne til at finde en optimal model påvirkes af stigende støj i datasættet.
- Der vil blive perspektiveret til, hvordan optimering af multivariable funktioner anvendes til at træne modeller inden for machine learning.

= Metoder
Denne opgave tager udgangspunkt i hvordan man optimerer en funktion af to variable, ved brug af matematisk teori kombineret med en informatikfaglig implementering af en optimeringsalgoritme og datagenerering til systematisk undersøgelse af minimering af kvadratsumsafvigelsen  ved stigende støj. 

== Matematik 
Matematikken bruges til at forstå og forklare hvordan en gradient descent algoritme fungerer. Det gøres med udgangspunkt i matematiske multivariable modeller og hvad funktioner af flere variable er. Der redegøres for hvordan partielle afledte bruges i gradientvektoren, som netop er kernen i hvordan algoritmen finder et minimum, da den bruges til at beskrive hældning og ekstrema. Matematikken viser tydeligt forskellen på en analytisk tilgang til at finde eksakt ekstrema i multivariable funktioner og en numerisk tilgang som finder ekstrema ved at tilnærme sig iterativt. Matematikken bruges til slut som grafisk analyse ved at bruge 2D- og 3D-grafer til at undersøge funktioner og tabslandskaber.

== Informatik
Informatik udgører den praktiske og eksperimentielle del af opgaven, hvor den matematiske teori omsættes til python-programmer. Der anvendes syntetisk datagenering, hvilket giver fuld kontrol af de sande parametre og støjniveau. Algoritmen implementeres iterativt  og afprøves gennem kontrollerede eksperimenter, hvor hyperparameterne, specielt learningrate, systematisk tunes, før effekten af stigende støj evalueres ud fra de faste og målbare kriterier, nøjagtighed og konvergens. 

== Samspil mellem fagene og metodekritik 
Sammenfattende bruges matematikken til at forstå optimeringsalgoritmen gradient descent, hvor informatik bruges til at undersøge hvordan den fungerer i praksis. Ved brug af kontrollerede eksperimenter fanges kompleksiteten i virkelig machine learning-modeller ikke - da der er stor forskel på et kontrolleret datasæt med to parametre, og et ukontrolleret datasæt med et ukendt mønster med mange parametre. Det er dog den valgte metode for bedst muligt at vise hvordan kernen i optimering virker. 

#include "afsnit/redegørelse.typ"

#include "afsnit/data.typ"

#include "afsnit/analyse.typ"

#include "afsnit/perspektivering.typ"

#include "afsnit/konklusion.typ"

Tegn: #total.characters

Ord: #total.words
])


= Litteraturliste
#bibliography("kilder.bib", title:none, style:"sop-stil.csl")

#pagebreak()
= Bilag
#bilag(
  caption: ["Program til at lave 2 dimensionelle grafer"],
)[
```
import numpy as np
import matplotlib.pyplot as plt

x = np.linspace(-10,10,200)

plt.plot(x,x**2)
plt.xlabel("x")
plt.ylabel("y")
plt.show()
```
] <bilag_2dgrafer>
\
#bilag(
  caption: ["Program til at lave 3 dimensionelle grafer" Ud fra matplotlib's programkode for afbildning af funktioner af flere variable, @matplot3d],
)[
```
import numpy as np
import matplotlib.pyplot as plt
from mpl_toolkits.mplot3d.axes3d import Axes3D

#plot af funktion af to variable i 3d rum
# ---Definerer funktionen f(x,y)---
def f(x,y):    
    return x**2 - y**2

# --- Definerer x og y værdierne ---
x = np.linspace(-10, 10, 100)
y = np.linspace(-10, 10, 100)

# Lav gitter værdierne
X,Y = np.meshgrid(x, y)
Z = f(X, Y)

fig = plt.figure() #figsize=(14,6)

# `ax` is a 3D-aware axis instance because of the projection='3d'
#  keyword argument to add_subplot
ax = fig.add_subplot(1, 2, 1, projection='3d')

# --- Sætter labels på akserne ---
ax.set_xlabel("x")
ax.set_ylabel("y")
ax.set_zlabel("z")

p = ax.plot_surface(X, Y, Z, rstride=4, cstride=4, linewidth=0)

plt.show()
```
]<bilag_3dgrafer>
\
#pagebreak()
#bilag(
  caption: [Datagenereringsscript i Python (`data_genering.py`)],
)[
```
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
```]<bilag_datagen>
\
#pagebreak()
#bilag(
  caption: ["Config fil til fælles variabel"],
)[
```
1 NOISE = 0
```
] <bilag_config>

#bilag(
  caption: [Gradient descent algoritme i Python (`GD_multi.py`) @GD_algoritme],
)[
```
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
    #Samlet kvadratsum af afvigelserne mellem modellens forudsigelser (X @ theta) og de observerede outputværdier (y)
    return float(np.sum((X @ theta-y)**2))

def gradient_descent(X, y, iterations=Iterations, learningrate = alpha):
    # --Henter vektordataen og lægger dem i nye variable--
    X = np.array(X, dtype=float)
    y = np.array(y, dtype=float)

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
        #X @ theta = modellens forudsigelser: første kolonne (x) ganges med theta[0], anden kolonne (y) med theta[1], og produkterne lægges sammen. Minus outputværdier (y) giver residualerne
        error = X @ theta - y
        gradients = (2/m)*(X.T @ error)
        theta -= learningrate * gradients

        cost_list.append(compute_cost(X,y,theta))
        a_his.append(theta[0])
        b_his.append(theta[1])
      
    print(f"Kørsel ved støj = {NOISE}")
    print("Vægte: a:", theta[0], "b", theta[1])

    #Tegn tabsfunktionens udvikling
    plt.plot(cost_list)
    plt.xlabel("Iterationer")
    plt.ylabel("Kvadratsum")
    plt.title(f"Loss pr. iteration ved alpha = {alpha}")

    #Returnerer de nødvendige værdier
    return theta, a_his, b_his, cost_list

#Henter det seneste datasæt fra csv filen ved hver kørsel af programmet
data = pd.read_csv(Path(__file__).with_name("data.csv"))
X = data[["x", "y"]].to_numpy(dtype=float)
y = data["z"].to_numpy(dtype=float)

#Kører gradient descent og gemmer de returnerede vægte samt historik over parametre og loss
theta, a_his, b_his, cost_list = gradient_descent(X,y)

# --Tegn loss landskab --

#Sætter faste grænser for det 3 dimensionelle rum
a_span = np.linspace(-10, 10, 100)
b_span = np.linspace(-10, 10, 100)
A, B = np.meshgrid(a_span, b_span)

#Beregner forudsigelser (a*x+b*y) for alle m datapunkter i et 100x100 (a,b)-punkter via. 3D broadcasting
# summerer derefter de kvadrerede residualer over datapunkterne til et 100x100 gitter.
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
ax.set_title(f"Loss-landskab ved alpha = {alpha}")

plt.show()
```
]<GD_py_algoritme>

#pagebreak()
#bilag(
  caption: ["Visualisering af transponering af X"],
)[
  \
  $ X = mat(x_1, y_1; x_2, y_2; dots.v, dots.v; x_m, y_m) $ 
  $ X.T = mat(x_1, x_2, dots.h x_m; y_1, y_2, dots.h y_m) $
]<transponeringX>
