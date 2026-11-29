= Redegørelse for funktioner af flere variable
En multivariabel funktion, også kaldet en funktion af flere variable, er funktioner der har mere end én uafhængig variabel. I en klassisk en variabel funktion afhænger funktionsværdien kun af en enkelt variabel, nemlig x-værdien. Deraf kan man plotte en funktion med en variabel på et x-y graf, hvor x-aksen er den uafhængige variabel og y-aksen er den afhængige variabel, også kaldet funktionsværdien. Dette giver altså 2 dimensioner som kan ses nedenunder i figur 1. 
#figure(
  image("/img/graf_x_y.png", width: 60%),
  caption: [x,y-plot],
) <graf>
\ Men når man har to uafhængige variable, så får man en tredje dimension. Dette sker fordi vi har to uafhængige variable og en funktionsværdi. Heraf kommer der en ny dimension, nemlig z-aksen som man typisk afbidler til at gå op af. 
#figure(
  image("/img/graf_x_y_z.png", width: 60%),
  caption: [x,y,z-plot],
) <graf>
For at kunne plotte grafer i sådan et koordinatsystem kræver det dog at funktion kun tager to input ind og har et output @khan_multi. Vi kommer til at tage udgangspunkts i en lineær funktion af to variable som ser således ud:
$ f(x,y) = a x + b y + c $
Hvor $a, b, c$ er vores parametre, eller konstanter. $x, y$ er vores variable.

== Differentiation af funktioner af flere variable
Når vi differentiere en funktion af en variable så ønsker vi at finde ud af hvad hældningen er i præcis det punkt. Når vi differentiere med funktioner af flere variable, ønsker vi at finde hældningen i én bestemt retning ad gangen, hvilket kaldes for partielle afledte. Kernen af at differentiere funktioner af flere variable er således at man lader en af variablerne være variabel, hvilket er den man differentiere, mens man holder de andre variable konstante @aau2018. Notationen for dette skrives som: 
$ frac(partial , partial x) f(x, y) = f'_x (x,y) $ 
$ frac(partial , partial y) f(x, y) = f'_y (x,y) $
Her kaldes $partial$ for et blødt d. Når man differentiere en funktion af flere variable bruges de samme regneregler som for differentiation af en variabel.

En funktion af flere variable kan f.eks. se således ud: $ f(x)=a x+b y +c $
Her er $x_1$ og $x_2$ to forskellige variable. Når man skal differentiere funktioner af flere variable, hedder det partiel differentiation. Kernen i partiel differentiation er at man holder den ene af variablerne konstante mens man differentiere den anden @aau2018. 
- Introduktion til funktioner af flere variable (f.eks. f(x,y) = x^2 + y^2 inkl. grafisk repræsentation)
- Partielle afledte (f.eks. ∂f/∂x, ∂f/∂y)
- definitionsmængder, førsteorden
- Gradienter
== Globale og lokale minima og maksima
- Bestemmelse af lokale og globale minima og maksima vha. partielle afledte (hvad er problemet med at finde globale minima og maksima, når der er flere variable? Det er nemmere med kun 2 variable, evt ift maskinæring med 1.000 parametre)

== Mindste kvadrats metode med flere variable
- Hvordan udvides mindste kvadrats metode til funktioner af flere variable
- Hvordan bliver afvigelsen en funktion af flere variable

= Optimeringsalgoritme
I maskinlæring anvendes optimeringsalgoritmer til at finde de parametre, der giver den bedst mulige model ud fra store mængder data. Derfor bygger optimerinfsalgoritmer netop på matematikken bag multivariable funktioner og differentation af disse.
Noget med analytisk og numerisk optimering.
- Forklar at analytisk metode ik er nødvendig, eller muligt, men numerisk metode er nødvendig, når der er mange variable.

== Lineær regression
Til at starte med når vi arbejder med funktioner af en variabel 
- sammenhæng mellem variable, regression(smodel), modellens afvigelser fra observede data
blød folk op til differentiation, opvarminng f(x,y)=z

== Mindste kvadrats metode
- Hvordan opstilles en kvadratsums funktion
- Hvordan kan man minimere den vha. differentation 

== Matematikken bag Gradient Descent
Gradient Descent er den mest basale og mest anvendte optimeringsalgortime, derfor er den en god start (forklar mere uddybende).
- Inkluder f(x,y) = x^2 + y^2 som eksempel, og forklar hvordan gradienten bruges til at finde minimum.
- Vis matematikken og kobl det på mindste kvadrats metode, og hvordan man kan bruge gradient descent til at finde minimum af kvadratsums afvigelsen. 
- kvadratssums afvigelsen som loss funktion

== Adam 
- Forklar hvordan Adam optimering fungerer og hvorfor det er en forbedring i forhold til Gradient Descent.
(HVIS TID; MEN EN HEL ALGORITME SKAL LAVES???)

== Hvorfor er optimering vigtigt i machine learning
- Forklar at optimering er vigtigt i machine learning, fordi det bruges til at finde de parametre, der giver den bedst mulige model ud fra store mængder data.
- Det er ikke muligt med analytisk optimering, når der er mange variable, derfor er numerisk optimering nødvendig.
