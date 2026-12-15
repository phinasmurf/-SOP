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

// Gør det muligt for lange kodebilag at skifte side, sætter titlen øverst og venstrestiller kodeblokke
#show figure.where(kind: "bilag"): set block(breakable: true)
#show figure.where(kind: "bilag"): set figure.caption(position: top)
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

#image( "/img/forsideimg.png", width: 80%
) \
]

#pagebreak()
Opgaven undersøger hvordan partielle afledte og gradienter bruges i en optimeringsalgoritme til at optimere en funktion af flere variable ud fra et datasæt med stigende støj. Der bliver redegjort for differentiation af funktioner med flere variable hvorved partielle afledte, gradienter og ekstrema forklares.

Der bliver produceret et program som generer data ud fra en given matematisk model. Yderligere bliver der lagt støj ved brug af en normalfordeling til givent datasæt. Ud fra den generede data bliver der analyseret for gradient descents evne til at finde minimum ved bestemte learningsrates. Bagefter bliver gradient descent analyseret ud fra dens evne til at finde parameterne til den oprindelige model med stigende støj i datasættet. Analysen foregår ud fra gradient descents evne til at finde minimum og ud fra hvor tæt på den oprindelige model parameterne kommer.
Til sidst perspektiveres brugen af optimering af multivariable til machine learning modeller. Her er der fokus på forskellen og sammenligninger/enigheder af en model med 2 til tusinde parameter, samt støjs påvirkning ved store machine learnings modeller.

Opgaven konkluderer at det 

#pagebreak()
#outline(title: "Indholdsfortegnelse")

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
Optimering er et vigtigt redskab i vores samfund. Det anvendes til mange forskellige opgaver, alt fra hvordan man kan lave de sundeste müslibarer med den sammensætning af ingredienser som er billigst til billedgenkendelse i machine learning. Ved en machine learning model på tusinde parametre er en analytisk tilgang ikke specielt effektiv, og det er her hvor optimeringen af multivariable funktioner kommer ind i billedet. Ved hjælp af partielle afledte kan optimeringsalgoritmer numerisk finde de bedste parameter til en model ud fra et datasæt. I denne opgave er formålet at se bag i kontrolrummet af en machine learning models metode til numerisk at optimere tusindvis af parametre, ved at kigge på optimeringen af en funktion af to variable der optimeres ved brug af mindste kvadraters metoden. I opgaven bliver der således redegjort for funktioner af flere variable med fokus på partielle afledte og gradienter, og deres sammenhæng i optimeringsalgoritmen Gradient Descent. Herefter vil en gradient descent algoritme blive analyseret ud fra syntetisk data ud fra dens evne til at finde det underliggende mønster i et datasæt med stigende støj. Til slut bliver der perspektiveret til hvordan optimeringen af multivariable funktioner anvendes til træning af store machine learning modeller.\

*Hvordan kan jeg minimere kvadratsums afvigelsen ved funktioner af to variable ved hjælp af partiel afledte?* \


- Der vil blive redegjort for begreberne funktioner af flere variable og differentation af disse med henblik på bestemmelse af globale og lokale minima og maksima. 
- Der vil blive redegjort for, matematikken bag en optimeringsalgoritme (f.eks. gradient descent, Adam eller RMSprop) samt for brugen af optimering af multivariable funktioner i machine learning.
- Der vil blive genereret data, som algoritmen kan analyseres ud fra.
- Der vil blive analyséret for, hvordan den valgte algoritme optimerer parametrene i en multivariabel model, og undersøges, hvordan dens evne til at finde en optimal model påvirkes af stigende støj i datasættet.
- Der vil blive perspektiveret til, hvordan optimering af multivariable funktioner anvendes til at træne modeller inden for machine learning.

= Metoder


== Matematik 

- Gør brug af (funktions)modeller
- Differentation
- Er der parameteranalyse?
- grafer 
- numerisk / analytisk tilgang

== Informatik
- Python og program ift. algoritmer
- Overvejelser af hvad jeg vil måle og hvordan er det "godt"?
- Genering af data 
- Iterativ process / loop
- Visualisering af optimeringen i 2 forskellige måder
- Tuning af parametre
- 

#include "afsnit/redegørelse.typ"

#include "afsnit/data.typ"

#include "afsnit/analyse.typ"

#include "afsnit/perspektivering.typ"

= Konklusion
Tegn: #total.characters

Ord: #total.words
])


= Litteraturliste
#bibliography("kilder.bib", title:none, style:"chicago-author-date")

#pagebreak()
= Bilag
#bilag(
  caption: [Datagenereringsscript i Python (`data_genering.py`)],
)[
```python
import numpy as np
import matplotlib.pyplot as plt 
from pathlib import Path
import pandas as pd

#Definerer de originale parametre 
a = 5
b = 2

#Indstillinger
n = 100
noise_std = 3

#Generer inputdata for x værdierne 
x_1 = np.random.uniform(-5, 5, n)
x_2 = np.random.uniform(-5, 5, n)

#Ideel y-værdi
y_ideal = a*x_1+b*x_2

#-----------------Støj genering---------------
noise =  np.random.normal(0, noise_std, n)
y_data = y_ideal + noise

# Pakker data til algoritmen
X = np.column_stack((x_1, x_2))

#Gemmer data til csv fil som GD_milti kan læse
pd.DataFrame({
    "x1":x_1,
    "x2":x_2,
    "y": y_data
}).to_csv(Path(__file__).with_name("data.csv"), index=False)

#Visualiser data
plt.scatter(range(n), y_ideal, label="Ideelle værdier")
plt.scatter(range(n), y_data, label="Data med støj")
plt.xlabel("Observation")
plt.ylabel("y")
plt.legend()
plt.show()


#Visualiser den oprindelige funktion
#plt.plot(X, y_ideal, label="Oprindelig funktion")
#plt.scatter(X, y_data, color="red", label="Generede data")
#
#plt.xlabel("x")
#plt.ylabel("y")
#plt.title("Generede data ud fra andengradspolynomie")
#plt.legend()
#plt.grid()
#plt.show()
```
] <bilag_datagen>

Bilag X af loss pr. kvadratsum og loss-landskab med $alpha$ = 0.001
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  image("img/6.1/lf_alpha0.001.png", width: 105%),
  image("img/6.1/ll_alpha0.001.png", width: 100%),
)
