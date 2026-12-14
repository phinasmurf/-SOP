= Analysering af algoritmen
Gradient descent algoritmen bliver analyseret ud fra den kendte lineære matematiske model; 
$ f(x,y) = 5x+2y $ 
Det er ud fra denne model at al data genereres. Målet med algoritmen er at optimere parameterne $a$ og $b$. Der er i den forbindelse to kriterier som algoritmen bliver analyseret ud fra. Et optimeringskriterium og modelkriterium. Det er en vigtig adskillelse da optimeringen af det givne datasæt kan være god, men det underliggende mønster i data er ikke blevet genkendt, og modellen er dermed ikke god. Så algoritmen bliver for det første analyseret ud fra om den konvergerer stabilt mod tabsfunktionens minimum og når det. Det andet punkt den bliver analyseret ud fra er om de estimerede parametre ligger inden for $plus.minus$ 0.5 af den oprindelige model. Dette giver et indblik i om algoritmen har fundet det underliggende mønster, som dataen er generet ud fra. \
Før algoritmen analyseres ud fra effekten af stigende støj i datasættet, så bliver den analyseret ud fra effekten af forskellige værdier af learningrate. Ydermere bliver der kort beskrevet effekten af startværdier og iterationer for algoritmens evne til at finde den oprindelige model. Ved hver del af analysen bliver der vist loss-værdiens graf samt et 3 dimensionel landskab af loss-funktionen, for visuelt at se hvordan gradient descent bevæger sig.


== Implementering af Gradient Descent
Gradient descent algoritmen der bliver brugt er en modificeret version af Hoang Phong's algoritme @GD_algoritme. Modifikationerne har primært været omskrivning af formler og mere overskuelighed af programmet. Der er til sidst tilføjet et afsnit som plotter loss-landskabet for loss-funktionen. Programmet bruger de fire samme biblioteker som er gennemgået i 5. Data. Se bilag X af programkode for hele gradient descent. \
Programmet er delt op i 3 moduler, `theta_init`, `compute_cost` og `gradient_descent` for at gøre koden letlæselig og overskuelig. Datasættet fra `data.csv`-filen bliver indlæst vha. pandas biblioteket. Her bliver variablene, $(x,y)$, lavet til en 2D-matrix på formen $(m,2)$ og $z$ bliver til en output vektor kaldet $y$. Variabel navne skiftene sker for at holde variablene samlet under et overskueligt navn, hvilket føret til at programmet bliver mere letlæseligt hvis $z$ output skifer variabel navn. Data bliver indlæst som 1D- og 2D-matrixformer fremfor Python arrays, fordi det gør beregninger for alle $n$-datapunkter hurtigere, da de kan beregnes som matrix multiplikation. \
Funktionen `theta_init` genererer tilfældige startgæt til $a$ og $b$ i intervallet $[-10, 10]$. Dette interval er bestemt ud fra modellens originale parametre på $a=5, b=2$, for at startgættet ikke er for langt væk. \

```python 
def theta_init(X, low=-10, high=10):
    #Theta er parametrene; theta[0]=a & theta[1]=b
    return np.random.uniform(low, high, (X.shape[1], 1))
``` \
`(X.shape[1],1)` giver en søjle med lige så mange rækker som antal kolonner.
\
Parametrene `iterations`, `alpha` og `NOISE` styres i `config.py`-filen og i starten af programmet. \

Funktionen `compute_cost` beregner mindste kvadraters sum.
```python 
def compute_cost(X, y, theta):
    #Samlet kvadratsum; X matrixmultipliceret med vægte (theta) minus y-værdi
    return float(np.sum((X @ theta-y)**2))
``` \ 
Dette gøres seperat for at nemt og overskueligt at gemme første loss-værdi, og resten af loss-værdierne til en liste. `X @ theta` er en matrixmultiplikation som beregner alle forudsigelser for $a dot x_i + b dot y_i$ på en gang for alle $m$-datapunkter. Matrixregning er renere og hurtigere end et for-loop, da det kræver mindre kode og er hurtigere at processere end et loop der skal køre for $m$ gange. Forudsigelserne fjernes fra det rigtige output værdi, $y/z$. Summen kommer i anden da der arbejdes med mindste kvadraters metoden.

Gradient descent funktionen starter med at hente værdierne for startgæt, datasættet som X- og y matrix. Inden optimeringsloopet begynder gemmes startværdierne for $a, b$ og tabsværdien, da det skal bruges til at plotte loss-landskabet senere.

=== Optimeringsloopet
Optimeringensloopet består af tre hovedkomponenter:
```python 
error = X @ theta - y
gradients = (2/m)*(X.T @ error)
theta -= learningrate * gradients
``` 
Linje 1 starter med at beregne residualet mellem forudsigelserne af output og det faktiske output. Dette beregnes i starten af loopet, da det primære formål er at mindske kvadratsummen af residualet, og have styr på mindskelsen for hver iteration. Matematisk skrives `error` som: 
$ e_i = (a x_i + b y_i - z_i) $
Herefter beregnes gradienten, som vektoren med de to partielle afledte af $a$ og $b$. Det er tabsfunktionen af kvadratsummens afvigelse der differentieres, hvor de partielle afledte mht. $a$ og $b$ skal findes. Tabsfunktionen er:
$ L(a,b) = 1/m sum_(i=1)^m (a dot x_i + b dot y_i - z_i)^2 $
Ved brug af kædereglen, ($u^2=2u dot u'$), for sammensatte funktioner fås af tabsfunktionen partielt afledt mht. $a$:
$ partial / (partial a) (a dot x_i + b dot y_i - z_i)^2 = 2(a x_i + b y_i - z_i) dot x_i $
$ =2 e_i dot x_i $
Tilsvarende fås ved den partielle afledte mht. b:
$ 2 e_i dot y_i $
Ved summen over alle $m$ datapunkter og ganget med $1/m$ bliver de to partielle afledte:
$ (partial L )/(partial a) = (2/m) dot sum_(i=1)^m (x_i dot e_i) $
$ (partial L )/(partial b) =  (2/m) dot sum_(i=1)^m (y_i dot e_i) $
X matrixen (x_i, y_i data) multipliceret med error matrixen giver altså de partielle afledte som vektor, heraf gradienten. Inden X matrixen og error matrixen kan matrixmultipliceret, transponeres X matrixen fra (m, 2) til (2, m) som kan matrixmultipliceres med error der er på formen (m,1), visuelt sker dette:
$ X = mat(x_1, y_1; x_2, y_2; dots.v, dots.v; x_m, y_m) $ 
$ X.T = mat(x_1, x_2, dots.h x_m; y_1, y_2, dots.h y_m) $
$ "error" = mat(e_1; e_2; dots.v; e_m) $
$ X.T dot "error" = mat(x_1 e_1+, x_2e_2 +, dots.h + x_m e_m; y_1 e_1+, y_2e_2+, dots.h + y_m e_m) $

* $ 2/m (X^T dot e) = mat(2/m (x_1 e_1 + x_2 e_2 + dots.h + x_m e_m); 2/m (y_1 e_1 + y_2 e_2 + dots.h + y_m e_m)) = vec((partial L)/(partial a), (partial L)/(partial b)) $ Usikker på om jeg vil have med ift. forklaringer*

Heraf bliver `X.T @ error` til en $(2,1)$-vektor, $vec((partial L)/(partial a), (partial L)/(partial b))$ ,som kan ganges med `learningrate`som kan ses i linje 3. Lige præcis linje 3 svarer til:
$ x_(n+1) = x_n - alpha gradient f(x_n) $
Altså gradient descents formelle formel. Herefter bliver theta opdateret så det nye residual kan udregnes, og loopet kører det givne antal iterationer. Til slut i loopet bliver parametrene $a$, $b$ og tabsværdien gemt for hver iteration, så algoritmens bevægelse kan følges i loss-landskabet senere.
Til sidst returneres parametrene, deres historik og tabsværdiens historik. \
```python  return theta, a_his, b_his, cost_list ``` \ 

=== Visualisering af optimeringen
Først visualiseres der en 2D-loss graf af tabsværdien, `cost_list`, over iterationerne, se @lf_0.01. Her kan konvergenshastigheden ses for lossværdien gennem iterationerne. Det er muligt at se om algoritmen konvergerer eller divergerer vha. denne graf.
```python  
#Tegn tabsfunktionens udvikling
    plt.plot(cost_list)
    plt.xlabel("Iterationer")
    plt.ylabel("Kvadratsum")
    plt.title(f"Loss pr. iteration ved støj = {NOISE}")
``` \ 
Her bruges den fælles variabel `NOISE` til at vise hvad støjen er på ved programmets kørsel. Dette udskiftes med det givne analyseelement, fx alpha eller antal iterationer.

Der plottes også et 3D loss-landskab vha. numPy's meshgrid som viser hele tabsfunktionen for det givne datasæt i et gitter af $100 x 100$ af algoritmens 
`a_his`, `b_his` og `cost_history` . Gitteret er afgrænset til at være i intervallet $[-10, 10]$ fordi parametrene ligger indenfor dette interval. Dette gør at det bliver visuelt synligt i landskabet hvis algoritmen rammer langt væk fra de originale parametre.
Yderligere er et $100 dot 100 dot m$ gitter kun praktisk for få parametre og en moderat datamængde, da det ellers bliver rigtig mange beregninger for hele loss-funktionen at illustrere. Det bliver yderligere også kun sværere at vise flere end 3 dimensioner visuelt. Derfor arbejdes der i analysen kun med 100 datapunkter pr. analyse af en bestemt funktion- 

== Optimering med forskellige parametre af algoritmen
Til at starte med har startværdien ikke en betydning i denne analyse, da funktionen kun har et minimum. Gradient descent kommer altså altid til at pege mod det ene globale minimum. I funktioner hvor der er flere lokale minima, kan startværdien være afgørende for om gradient descent når at pege mod det globale minimum. Yderligere har antallet af iterationer effekt for om gradient descent når minimum. Der bliver dog analyseret for den optimale learningrate, som gør at gradient descent med sikkerhed kan finde minimum inden for det givne antal iterationer.

Til analysen af learningrate generes der et datasæt hvor støj sættes til 2. Dette giver gradient descent mulighed for at undersøge den underliggende sammenhæng uden væsentlig påvirkning af støjen i datasættet. \ Learningrate er en kritisk parameter i gradient descent, da en for høj learningrate kan gøre det umuligt for gradient descent at finde minimum. I modsætning til en for lav learning rate som tager for mange iterationer om at nå minimum. Et datasæt med `NOISE = 2` kan ses i @stoj2. Her er det tydeligt at det støjfyldte datasæt ligger lidt væk fra den oprindelig model, uden at have outliers der kan påvirke analysen.

#figure(
  image("/img/6.1/stoj2.png", width: 47%),
  caption: [Scatterplot af data ved $"NOISE" = 2$],
) <stoj2>

\ Gradient descent starter med at blive analyseret ud fra $alpha = 0.01$. Valget af 0.01 er baseret på at det er et klassisk valg når der arbejdes med små machine learning modeller, samtidig med at algoritmen er programmeret til ikke at vokse med datasættet. Det er stort nok til at kunne nå minimum inden for 30 steps uden at være så stor at den divergerer. Den kan altså forventes at algoritmen konvergere stabilt og når minimum inden for 30 iterationer. Se @lf_0.01 for loss-værdiens graf af kvadratsum. pr. iteration:
#figure(
  image("/img/6.1/lf_alpha0.01.png", width: 50%),
  caption: [Lossværdi pr. iteration ved $alpha$=0.01],
) <lf_0.01>
Her kan vi se at loss funktionen rammer minimum som forventet. Gradient descent finder frem til en matematisk model der er:
$ f(x,y) = 4.91x + 2.13y $
Hvilket er indenfor den nøjagtighedsgrænse og betyder at algoritmen har fundet det underliggende mønster. Det kan yderligere ses på @ll_0.01 af loss-landskabet at algoritmen konvergere pænt og roligt ned af bakken:
#figure(
  image("/img/6.1/ll_alpha0.01.png", width: 60%),
  caption: [Loss-landskab ved $alpha$=0.01],
) <ll_0.01>

\
\
\

Sættes learningrate for højt, f.eks. $alpha = 0.12$, kan det forventes at gradient descent divergerer. Skridtene er altså for store til at ramme ned i bakkens minimum. Der er generet nye data ud fra samme matematiske model og gradient descent får lov til at køre.
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  [
  #figure(
    image("/img/6.1/ll_alpha0.12.png", width: 95%),
    caption: [Loss-landskab ved $alpha$=0.12],
  ) <ll_alpha0.12>
  ],
  [
  #figure(
    image("/img/6.1/lf_alpha0.12.png", width: 120%),
    caption: [SLossværdi pr. iteration ved $alpha$=0.12],
  ) <lf_0.12>
  ]
)
Det kan ses på @lf_0.12 at kvadratsumsafvigelsen falder indtil omkring 7 iterationer hvorfra den kun stiger. På @ll_alpha0.12 kan det også ses at gradient descent har divergeret. Den glider ikke længere ned af bakken, men springer fra side til side indtil den rammer et punkt hvor skridtet går forbi det minimum som gradienten peger mod. Det er altså som forventet ved en for høj learningrate.
Det kan også ses på algoritmens estimerede parametergæt: 
$ f(x,y) = -1.98x + -1.40y $
Hvilket er langt over de $ plus.minus 0.5$ parametrerne måtte ligge fra den oprindelige model. 
Til sidst, hvis $alpha$ er for lille, går det meget langsomt med at finde minimum. Det kan forventes at gradient descent ved en $alpha = 0.001$ konvergerer stabilt mod minimum, men tager for små skridt til at nå minimum på 30 iterationer. 
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  [
  #figure(
    image("/img/6.1/ll_alpha0.001.png", width: 95%),
    caption: [Loss-landskab ved $alpha$=0.001],
  ) <ll_alpha0.001>
  ],
  [
  #figure(
    image("/img/6.1/lf_alpha0.001.png", width: 117%),
    caption: [Lossværdi pr. iteration ved $alpha$=0.001],
  ) <lf_0.001>
  ]
)
\

Der sker præcis det forventede, gradient descent når ikke til minimum på det givne antal iterationer. Gradient descents estimerede parametergær bliver på:
$ f(x,y) = -2.53x + -2.42y $
Som igen er langt over den nøjagtighedsgrænse der er sat. Det vil altså sige hverken modellen eller optimeringen er gået godt. Kun ved den rette learningrate blev optimeringen og modellen god. 

== Optimering uden støj
Vi bruger $alpha$ = 0.01, da det var den mest effektive og brugbare learningrate. Det vides derfor med sikkerhed at gradient descent har mulighed for at ramme minimum, hvilket også er derfor at gradient descent får 30 iterationer. Hvis al støjen fjernes i datasættet kan vi forvente at gradient descent kan se det underliggende mønster i dataen. Gradient descent lykkedes med at se det underliggende mønster i et datasæt med `NOISE = 2`. Derfor må vi antage at uden støj er det s vi fjerner al støj i data, så bliver spørgsmålet egentlig bare om gradient decent kan se mønstret i dataen den får. Vi kan forvente at gradient descent rammer den præcise matematiske model vi har givet data:
Lader vi gradient descent gå mod minimum ser vi:
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  [
  #figure(
    image("/img/6.2/ll_stoj0.png", width: 95%),
    caption: [Loss-landskab, støj=0],
  ) <ll_stoj0>
  ],

  [
  #figure(
    image("/img/6.2/lf_stoj0.png", width: 107%),
    caption: [Kvadratsum pr. iteration, støj=0],
  ) <lf_stoj0>
  ],
)

Her kan vi altså se at gradient descent rammer minimum rigtig hurtigt og effektivt, og ender med parametre som er 0.1 tæt på den matematiske model:
$ f(x,y) = 4.91x + 1.99y $
Gradient descent finder altså minimum effektiv og nøjagtigt, præcis som forventet. Den finder altså de originale parametre. 


== Optimering med stigende støj
Begynder vi at øge støjniveauet i dataen kan vi forvente at gradient descent stadig kan finde minimum af loss landskabet, men da data er så forskudt fra de originale, kan vi forvente at de parametre som gradient descent finder frem til ikke matcher de originale parametre. Hele loss-landskabet kommer til at rykke sig, da minimum rykker sig ift. støjdata. 
=== Optimering med støj niveau på 10
Vi kan forvente at et støjniveau på 10 ikke sætter gradient descent meget af kurs, da vi procentvis ikke ændrer meget på støjdata ift. de originale. På @scatter10 kan vi se at støjdata er længere væk fra de originale data end på @stoj2. 
#figure(
  image("/img/6.3/scatter_stoj10.png", width: 60%),
  caption: [Kvadratsum pr. iteration, støj=10],
) <scatter10>

Det bliver også tydeligt at der er flere outliers ift. den originale data. Ydermere begynder man at kunne se at mønster med data'en ift. støjdata. Lader vi gradient descent konvergere ender vi med vægtgættene:
$ f(x,y) = 4.92x + 1.99y $
Hvilket er inden for nøjagtighedsgrænsen og vi kan se på kvadratsum pr. iteration grafen og loss-landskabet at gradient descent finder minimum:
#figure(
  image("/img/6.3/lf_stoj10.png", width: 60%),
  caption: [Kvadratsum pr. iteration, støj=10],
) <lf_stoj10>

#figure(
  image("/img/6.3/ll_stoj10.png", width: 60%),
  caption: [Kvadratsum pr. iteration, støj=10],
) <ll_stoj10>

Det er altså præcis som forventet. Kører vi nye data ud fra samme støj niveau 4 gange mere får vi matematiske modeller på: 
$ f(x,y) = 4.59x + 2.11y $
$ f(x,y) = 5.07x + 2.62y $
$ f(x,y) = 5.42x + 1.90y $
$ f(x,y) = 5.33x + 2.23y $
Hvilket tegner på at støj = 10 ikke gør at loss-funktionen afviger specielt meget fra det originale data.

=== Optimering med støj niveau på 100
Dog hvis vi skruer op på fx 100 gange mere støj kan vi forvente at støjdata kommer til at rykke minimum for loss, fordi vi ændrer selve tabsfunktionen, og ved 100 gange kan vi forvente procentvis rykkelse:
#figure(
  image("/img/6.3/scatter_stoj100.png", width: 60%),
  caption: [Kvadratsum pr. iteration, støj=100],
) <scatter100>
Her bliver det altså rigtig tydeligt at vores data fra den matematiske model følger et bestemt lineært mønster, men at den støjfyldte data ligger meget mere spredt uden rigtig mønster. Lader vi gradient descent køre får vi denne matematiske model:
$ f(x,y) = 6.80x + 1.56y $
a værdien har altså rykket sig væsentlig fra de originale, hvilket kan skyldes de mange outliers. Dog kan man se på kvadratsum pr. iterations grafen at loss rammer minimum, hvilket også er tydeligt på loss-landskabets grafen:
#figure(
  image("/img/6.3/lf_stoj100.png", width: 60%),
  caption: [Kvadratsum pr. iteration, støj=100],
) <lf_stoj100>

#figure(
  image("/img/6.3/ll_stoj100.png", width: 60%),
  caption: [Kvadratsum pr. iteration, støj=100],
) <ll_stoj100>
Igen laver vi ny data fire gange mere og prøver gradient descent for at se at der faktisk er et mønster, og vi ikke har haft en heldig gang som afviger lidt mere end forventet:
$ f(x,y) = 5.64x + 1.32y $
$ f(x,y) = 4.63x + -0.36y $
$ f(x,y) = 1.02x + -0.67y $
$ f(x,y) = 10.54x + 4.35y $
Her ser vi en generel tendens til at minimum er blevet forskydt, der er dog en outlier hvilket er den sidste kørsel. Her får vi nogle parametre der er langt fra det originale, det kan også ses at gradient descent ik finder minimum men kommer lidt længere:
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  [
  #figure(
    image("/img/6.3/ll_stoj100test4.png", width: 100%),
    caption: [Loss-landskab, støj=0],
  ) <ll_stoj100test4>
  ],

  [
  #figure(
    image("/img/6.3/lf_stoj100test4.png", width: 100%),
    caption: [Kvadratsum pr. iteration, støj=0],
  ) <lf_stoj100test4>
  ],
)
Den er tæt på minimum, men loss funktionen viser at der er fundet minimum. Minimum som gradient kan finde har altså bare rykket sig, og jo mere støj i data desto mere rykker den sig. 
=== Optimering med støj niveau på 200
Fordobler vi støjen til 200, kan vi forvente at data nu har for meget støj til at finde de originale parametre eller nå tæt på. Selv ved flere kørsler kan vi forvente at vi ikke kan gætte på hvad de originale parametre er. Scatterplot af data med støj = 200 kan ses på @scatter200 
#figure(
  image("/img/6.3/scatter_stoj200.png", width: 60%),
  caption: [Kvadratsum pr. iteration, støj=200],
) <scatter200>
Den første kørsel gav en matematisk model på: 
$ f(x,y) = 4.17x + -1.97y $
Hvilket er langt tættere på end forventningen, det kan ses at gradient descent selv finder minimum:

#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  [
  #figure(
    image("/img/6.3/ll_stoj200.png", width: 100%),
    caption: [Loss-landskab, støj=200],
  ) <ll_stoj200>
  ],

  [
  #figure(
    image("/img/6.3/lf_stoj200.png", width: 100%),
    caption: [Kvadratsum pr. iteration, støj=200],
  ) <lf_stoj200>
  ],
)
Kører vi med nye data fire gange mere får vi disse matematiske modeller:
$ f(x,y) = 8.78x + -1.44y $
$ f(x,y) = 8.10x + 17.70y $
$ f(x,y) = 8.45x + -3.84y $
$ f(x,y) = 4.21x + 8.69y $

På kørsel 2 kan det ses at b værdien ryger langt over det som den originale funktion var. På loss landskabet er der en begrænsning på [-10,10] for området hvor loss tegnes. Dette er fordi det er inden for dette rum at vi ved at parametre der ligger op ad den originale kommer til at være. Men i kørsel 2 ligger b lang udover denne begrænsning, hvilket kan ses på loss-landskabet, hvor landskabet stopper, stien for parametrene fortsætter, se @ll_stoj200test2.
#figure(
  image("/img/6.3/ll_stoj200test2.png", width: 60%),
  caption: [Kvadratsum pr. iteration, støj=200],
) <ll_stoj200test2>


