= Analysering af algoritmen
Jeg kommer til at analysere Gradient Descent algoritmen ud fra en kendt matematisk model, som jeg selv har generet data ud fra. Den matematiske model som jeg analyserer modellen ud fra er en lineær funktion af to variable. Målet er at minimere tabsfunktionen, da den repræsenterer hvor godt modellen passer til data. Før algoritmen analyseres ud fra tabsfunktionen, så sættes der fokus på hvilken effekt startværdier, iterationer og learningrate har for gradient descents evne til at minimere tabsfunktionen. Herefter vil fokus være på hvor hurtigt algoritmen minimere tabsfunktionen med en stigende grad af støj i datasættet. Tabsfunktionen bliver repræsenteret som et tre dimensionel landskab, for at vise grafisk hvordan gradient descent finder rundt i loss landskabet. \
Gradient descent bliver først analyseret ud fra startværdier, iterationer og learningrate for at etablere de bedst mulige forhold til at undersøge dens evne til at navigere i et loss-landskab. Heraf ved vi med større sikkerhed også at det ikke er andre parametre der spiller ind i en dårligere performet gradient descent.
For at opsummere bliver gradient descent algoritmen altså vurderet ud fra om den kovergerer/divergerer, om nøjagtighed ligger inden for *+/- x* ud fra den originale model og om den finder det globale minimum.


== Optimering uden støj
- Vis hvordan algoritmen optimerer parametrene i en multivariabel model uden støj i datasættet.
- inkluder grafisk repræsentation af hvordan algoritmen optimerer parametrene.
* optimeringen* 
- genering af data ud fra kendt matematisk model
- startværdier, learning rate, antal iterationer
- optimeringsprocess, hvordan tilpasser algoritmen sig?
- undersøg om algoritmen nærmer sig minima og hvor hurtigt den konvergerer. Finder den de originale parametre?
- Grafisk repræsentation "Vis både modellens tilpasning til datapunkterne og algoritmens bevægelse mod minimum i tabsfunktionen." - chatgpt
- Vis, modellens tilpasning til datapunkterne og algoritmens bevægelse mod minimum i tabsfunktionen.

== Optimering med stigende støj
- Analyser hvordan algoritmen optimerer parametrene i en multivariabel model, og undersøg hvordan dens evne til at finde en optimal model påvirkes af stigende støj i datasættet.
- Sammenlign med hvordan den opførte sig uden støj.
- hav grafisk repræsentation af hvordan støj påvirker optimeringen.
- gør det samme som under "optimeringen" men med forskellige støjniveauer, og undersøg hvordan algoritmen opfører sig.
- kør flere gange med samme støjniveau, og undersøg om algoritmen finder det samme minimum hver gang. Så sætter jeg ikke alle penge på et støjdatasæt, men bliver mere videnskablig

== Optimering med forskellige parametre af algoritmen
- Undersøg hvordan algoritmens evne til at finde en optimal model påvirkes af forskellige startværdier, learning rates og antal iterationer. Learning rate er dog den der har mest direkte sammenhæng med matematikken.