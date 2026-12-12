= Perspektivering af
I opgaven har fokus primært været på optimering af en simpel lineær model med to parametre og variable ved at minimere kvadratsummen med gradient descent. I moderne machine learning, også kaldet ML, bruges det samme matematiske grundprincip med at optimere en multivariabel tabsfunktion vha. partielle afledte. Men skaleringen af machine learnings-modeller ændrer markant tilgangen til at optimere tabsfunktionen. Når man træner en ML-model, såsom vi gjorde ved at optimere parametre, handler det grundlæggende om at gøre modellen god til at generalisere. Derfor sker optimering typisk på træningsdatasæt hvorefter man tester modellen på ny data den aldrig har set, for at se hvor god den er til at genkende og generalisere. I store modeller indenfor deep learning er der mange millioner input der skal gennem mange lag af optimering før det endelige output, i modsætning til den lille tabsfunktion med 2 variable vi har arbejdet med.

- * Hav fokus på at vende tilbage til multivariable funktioner, relevans*

== Fra to til milliarder af parametre i machine learning
Helt konkret tager en ML-model input, fx pixels i en billedgenkendelses model, og laver en forudsigelse ud fra vægtene igennem flere lag som giver te outsput, i billedgenkenelses eksemplet vil dette output fx være ligner billedet en hund eller kat, som eksempel, se @deepMLmodel  som eksempel.
#figure(
  image("/img/deepMLmodel.webp", width: 60%),
  caption: [Deep learning model],
) <deepMLmodel>

 https://medium.com/data-science/building-a-deep-learning-model-using-keras-1548ca149d37 
Træningen af en ML-model går ud på at minimere en tabsfunktion $theta_1, theta_2 dots theta_n $. Ift. min model havde 2 parametre ($a "&" b$), så har moderne dybe ML-modeller millioner til milliarder af parametre. Der yderligere skal igennem de mange lag. Her bliver gradienten stadig udregnet vha. partielle afledte. Dog tager det for mange udregninger hvis man skulle udregne de partielle afledte for hvert lag, derfor bruges backpropagation. Dette er egentlig bare kædereglen fra normal differentiation. Backpropagation tager nuværende punkt og beregner en baglæns 

== Optimeringsalgoritmer og skalerbarhed ved store \ datamængder
Ved $2$ parametre er der $2^2 = 4$ andenordens partielle afledte. Ved $n$ parametre vokser det antal eksponentielt? $k^2$ (Hesse matricen). Ved f.eks. $1.000.000$ parametre får man alt for mange parametre der udregnes ved bare et lag. Derfor er det nødvendigt med en numerisk tilgang, hvor de første ordens partielle afledte bruges. \
=== Variatoner af gradient descent
Ved store datamængder, altså ikke ligesom de $100$ datapunkter der blev brugt tidligere, såsom $1.000.000$, kan man ikke bruge batch gradient descent som vi brugte tidligere. Batch gradient descent beregner gradienten for alle datapunkter i et sæt, men dette er ikke tilstrækkeligt ved store datamændger, da det bliver for lang processeringstid @IBM_GD. Der er rigtig mange udregninger hvert led skal igennem. Derfor bruger man variationer af batch gradient descent, to af disse er stokastisk og mini-batch gradient descent @IBM_GD. Essentielt handler det om kun at udregne gradienten for dele datasættet og evaluerer derfra, hvorefter man udregner næste del. I stokastisk GD tager man en tilfældig del af datasættet og udregner gradient før man går videre *Skriv om stokatisk og mini btahc GD og forskellen og hvad de hver især løser ift. batch GD og store datasæt, noget med sadelpunkter, global minimum og effektivitet*
=== Learning rate
- vigtigheden af learnign rate og problemet ved gradient descent som bare har samme learning rate hele vejen igennem
- avancerede varianter af GD RMSprop og adam, der tilpasser learning rate individuelt for hver parameter

== Machine learning model 
I machine learning er der typisk mange millioner input, der skal igennem mange lag af optimering. Fra analysen kunne vi se at den simple algoritme af gradient descent havde svært ved at klare 10.000 input.
Det er netop derfor en analytisk tilgang til optimering af parametre u maskinlæring ikke er en mulighed.
Jo mere data man har, desto mindre effekt har støjen også.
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