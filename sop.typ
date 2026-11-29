#set document(
  title: [Optimering af multivariable funktioner],
)
#set heading(numbering:"1.")
#set text(lang: "da")


Optimering spiller en central rolle i mange af de teknologier, der anvendes i dag, fra ruteplanlæg-
ning og ressourcefordeling til moderne kunstig intelligens. Særligt inden for machine learning er
det nødvendigt at finde de parametre, der giver den bedst mulige model ud fra store mængder
data. Når antallet af variable bliver stort, bliver analytiske løsninger ofte upraktiske, og numeriske
algoritmer bliver derfor nødvendige. I denne opgave skal der undersøges, hvordan optimerings-
algoritmer kan finde løsninger til multivariable problemer, og hvordan de anvendes i machine
learning. \ 

*Hvordan kan jeg minimere kvadratsums afvigelsen ved funktioner af to variable ved hjælp af
partiel afledte?* \

  - Redegør for begreberne funktioner af flere variable og differentation af disse med henblik på bestemmelse af globale og lokale minima og maksima. 
  - Redegør for matematikken bag en optimeringsalgoritme (f.eks. gradient descent, Adam eller RMSprop) samt for brugen af optimering af multivariable funktioner i machine learning.
  - Generér data, som du kan analysere algoritmen ud fra.
  - Analysér, hvordan din valgte algoritme optimerer parametrene i en multivariabel model, og undersøg, hvordan dens evne til at finde en optimal model påvirkes af stigende støj i datasættet.
  - Perspektivér til, hvordan optimering af multivariable funktioner anvendes til at træne mo- deller inden for machine learning. @jensen2024

#pagebreak()

#align(center)[
    #title()
    Josephine Holmbo Brandt \
Vejledere: Bo Larsen (bola) & Peter Snoer Jensen (psj) \
H.C. Ørsted Gymnasium \
Sidetal: 

indsæt forsidebillede("forside.png", width: 0.8) \
]

#pagebreak()
Resumé \
 
#pagebreak()
#outline(title: "Indholdsfortegnelse")

#pagebreak()
#set page(footer: "Side %p af %P", )
= Indledning \
Optimering spiller en central rolle i mange af de teknologier, der anvendes i dag, fra ruteplanlæg-
ning og ressourcefordeling til moderne kunstig intelligens. Særligt inden for machine learning er
det nødvendigt at finde de parametre, der giver den bedst mulige model ud fra store mængder
data. Når antallet af variable bliver stort, bliver analytiske løsninger ofte upraktiske, og numeriske
algoritmer bliver derfor nødvendige. I denne opgave skal der undersøges, hvordan optimerings-
algoritmer kan finde løsninger til multivariable problemer, og hvordan de anvendes i machine
learning. \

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

= Data
For at teste min algoritme, valgte jeg at lave et program som kunne lave noget data ud fra en given funktion. Dette gjorde det muligt at styre mængden af støj samt vide med sikkerhed hvor tæt på den originale funktion som gradient descent kommer. 
I datagenereringsprogrammet er det muligt at styre de forudsatte parametre, støj niveauet og antal datapunkter. 
== Støj i data
Støjen i data laves vha. denne linje: \
`noise =  np.random.normal(0, noise_std, n)`
Her bestemmer jeg hvor meget støj, noise_std.

- Skriv om hvordan data genereres, og hvordan det kan bruges til at analysere algoritmen.
- Henvis til bilag hvor koden til data generering er inkluderet.
- Hvis hvordan jeg tilføjer støj til data

= Analysering af algoritmen
Introduktion til hvordan og hvilke algoritmer jeg vil undersøge, hvordan jeg vil lægge vægt på forskellige parametre, og hvordan jeg vil analysere algoritmen.
- Skrive om hvilken model som algoritmen skal optimere, andengrads og/eller flere?
- Tabsfunktionen, hvordan beregnes den, og hvorfor er det netop denne som skal minimeres? (skriver jeg hellere om dette i redegørelsen for optimeringsalgoritmen?)
- Kort om algoritmens hvilke startværdier der anvendes og med hvilken learning rate samt hvor mange iterationer der køres.
- Vurderingskriterier for algoritmens performance, f.eks. hvor hurtigt den konvergerer, og hvor tæt den kommer på det globale minimum.
- vurdering af: hvor tæt på den originale model kommer algoritmen
- vurdering af: hvor goft algoritmen finder minimum af tabsfunktionen, og forklar differencen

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

= Perspektivering af
Vi har undersøgt at algoritmer bygger på mindste kvadrats metoden, og hvorfor netop det er nemt og hurtigt at bruge. Men i virkeligheden er machine learning og optimeringsalgoritmer
langt mere konplicerede end bare at minimere kvadratsummen på et generet datasæt, med eller uden støj.
Optimering ved machine learning såsom billedgenkendelse, deep learning, sprogbehandling eller generativ AI, er langt mere kompliceret.
Der er flere tusinde parametre som skal optimeres samtidig med at modellen skal være god til at tilpasse sig ny data. 
Der skal altså være balance mellem optimering og generalisering.
- * Hav fokus på at vende tilbage til multivariable funktioner, relevans*

== Machine learning model
Kort forklaring af (muligvis ikke nødvendig):
- Machine learning har mange parametre 
- Modellen bruger parametre til at lave forudsigelser ud fra inputdata
- Hvad tabsfunktion gør
- Bruger partielle afledte til at justere parametrene 

== Datamængder og kompleksitet
- Forskellen  på mit forsøg og store modeller mere konkret. Giv den røde tråd; store datamængder
til store modeller såsom deep learning der er mindste kvadrat metoden ikke tilstrækkelig.
- Hvorfor er det på nogle modeller bedre at finde godt lokalt minimum fremfor globalt?
- Kom ind på at mange parametre med begrænset eller støjende data  fører til dårligere model på ny data
samt hvorfor det et issue, mht at den skal være god til at generalisere hvis den får ny data.
Store og variede datasæt reducerer faktisk risiko for overfitting da det er sværere at generalisere
- Mindste kvadraters metode er ikke utilstrækkelig på store datamængder, men til mere komplekse machine learning modeller kræver andre og mere fleksible tabsfunktioner end kvadratsummen.

== Overfitting og generalisering 
- Hvordan er dette (ikke) et problem ved få parametre sammen ift. større modeller til fx billedgenkendelse?
-  Hvad er forskellen og vigtigheden af balancen?
- Hvorfor er generalisering afgørende i machine learning?

== Lokale og globale minima
- Hvorfor kan tabsfunktioner være i ml være komplekse?
- Saddelpunkter ift. lokalt/golbalt minima

== Undgåelse af overfitting
- Hvordan undgås det?
-"Regularisering som en ændring af tabsfunktionen. Eventuelt early stopping." - chatGPT forslag, mmeh?

== Hvorfor er optimering så egentlig vigitg?
- Opsummering af hvorfor optimering ik er ens betydende med god model 
- Forklaring hvorfor det stadig er vigtigt og "the backbone" af machine learning
- Optimering er nødvendig, typsik første skridt med god model
- Optimering $eq.not != $ god model
- Optimering er grundlaget for læring

= Konklusion




= Litteraturliste
#bibliography("kilder.bib", title:none, style:"chicago-author-date")

= Bilag
