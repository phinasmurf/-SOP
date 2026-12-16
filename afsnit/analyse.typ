= Analysering af algoritmen
Gradient descent algoritmen bliver analyseret ud fra den kendte lineære matematiske model; 
$ f(x,y) = 5x+2y $ 
Det er ud fra denne model at al data genereres. Målet med algoritmen er at optimere parameterne $a$ og $b$. Der er i den forbindelse to kriterier som algoritmen bliver analyseret ud fra. Et optimeringskriterium og modelkriterium. Det er en vigtig adskillelse da optimeringen af det givne datasæt kan være god, men det underliggende mønster i data er ikke blevet genkendt, og modellen er dermed ikke god. Så algoritmen bliver for det første analyseret ud fra om den konvergerer stabilt mod tabsfunktionens minimum og når det. Det andet punkt den bliver analyseret ud fra er om de estimerede parametre ligger inden for $plus.minus$ 0.5 af den oprindelige model. Dette giver et indblik i om algoritmen har fundet det underliggende mønster, som dataen er generet ud fra. \
Før algoritmen analyseres ud fra effekten af stigende støj i datasættet, så bliver den analyseret ud fra effekten af forskellige værdier af learningrate. Ydermere bliver der kort beskrevet effekten af startværdier og iterationer for algoritmens evne til at finde den oprindelige model. Ved hver del af analysen bliver der vist loss-værdiens graf samt et 3 dimensionel landskab af loss-funktionen, for visuelt at se hvordan gradient descent bevæger sig. Til sidst, bruges der i alle kørsler af gradient descent $100$ datapunkter, da det en mængde stor nok til at det bliver muligt at se det underliggende mønster, uden at være for stort.

Målet er at minimere de kvadrerede afvigelsers sum så tæt på $0$ som overhoved muligt. I alle grafer ligger kvadratsummen fra $ tilde 400$ ved minimum, se @lf_0.01 til $ tilde 0.96 dot 10^6$ ved minimum, se @lf_stoj100test4. Det er ikke muligt at få en kvadratsum på $0$ så længde datapunkterne har en smule støj. Hvert datapunkt, i analysen $n = 100$, bidrager med støj i anden til kvadratsummen. Altså:
$ n dot "støj"^2 = "minimums-kvadratsum" $
De høje og stigende værdier for tabsfunktionen skyldes derfor den stigende mængde støj, som simpelthen skubber tabsfunktionens minimum. Heraf ses det at ved $100$ datapunkter med en støj på $2$ som i @lf_0.01 fås mindste kvadratsum på:
$ 100 dot 2^2 = 400 $
En høj kvadratsum betyder altså ikke en dårlig optimering.


== Implementering af Gradient Descent
Gradient descent algoritmen der bliver brugt er en modificeret version af Hoang Phong's algoritme @GD_algoritme. Modifikationerne har primært været omskrivning af formler og mere overskuelighed af programmet. Der er til sidst tilføjet et afsnit som plotter loss-landskabet for loss-funktionen. Programmet bruger de fire samme biblioteker som er gennemgået i 5. Data. Se bilag @GD_py_algoritme af programkode for hele gradient descent. \
Programmet er delt op i 3 moduler, `theta_init`, `compute_cost` og `gradient_descent` for at gøre koden letlæselig og overskuelig. Datasættet fra `data.csv`-filen bliver indlæst vha. pandas biblioteket. Her bliver variablene, $(x,y)$, lavet til en 2D-matrix på formen $(m,2)$ og $z$ bliver til en output vektor kaldet $y$. Variabel navne skiftene sker for at holde variablene samlet under et overskueligt navn, hvilket fører til at programmet bliver mere letlæseligt hvis $z$ output skifter variabel navn. Data bliver indlæst som 1D- og 2D-matrixformer fremfor Python lister, fordi det gør beregninger for alle $n$-datapunkter hurtigere, da de kan beregnes som matrix multiplikation. \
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
Dette gøres separat for at nemt og overskueligt at gemme første loss-værdi, og resten af loss-værdierne til en liste. `X @ theta` er en matrixmultiplikation som beregner alle forudsigelser for $a dot x_i + b dot y_i$ på en gang for alle $m$-datapunkter. Matrixregning er renere og hurtigere end et for-loop, da det kræver mindre kode og er hurtigere at processere end et loop der skal køre for $m$ gange. 
Det er den faktiske output værdi, $y$, som fratrækkes forudsigelserne, $z$. Hvert residual kvadreres og summeres da der arbejdes med mindste kvadraters metoden.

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
$1/m$ dukker op i denne tabsfunktion for mindste kvadraters afvigelse fordi divisionen med $m$ giver den gennemsnitlige kvadratsum som har præcis samme minimum som kvadratsummen. Men i algoritmen sikrer den at gradienten og skridtstørrelsen ikke vokser med antallet af datapunkter $m$ Ved brug af kædereglen, ($(u^2)'=2u dot u'$), for sammensatte funktioner fås af tabsfunktionen partielt afledt mht. $a$:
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

Heraf bliver ` 2/m (X.T @ error)` til en $(2,1)$-vektor, $vec((partial L)/(partial a), (partial L)/(partial b))$ ,som kan ganges med `learningrate`som kan ses i linje 3. Lige præcis linje 3 svarer til:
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

Der plottes også et 3D loss-landskab vha. numPy's meshgrid som viser hele tabsfunktionen for det givne datasæt i et gitter af $100 dot 100$ af algoritmens 
`a_his`, `b_his` og `cost_list` . Gitteret er afgrænset til at være i intervallet $[-10, 10]$ fordi parametrene ligger indenfor dette interval. Dette gør at det bliver visuelt synligt i landskabet hvis algoritmen rammer langt væk fra de originale parametre.
Yderligere er et $100 dot 100 dot m$ gitter kun praktisk for få parametre og en moderat datamængde, da det ellers bliver rigtig mange beregninger for hele loss-funktionen at illustrere. Det bliver yderligere også kun sværere at vise flere end 3 dimensioner visuelt. Derfor arbejdes der i analysen kun med 100 datapunkter pr. analyse af en bestemt funktion- 

== Optimering med forskellige parametre af algoritmen
Til at starte med har startværdien ikke en betydning i denne analyse, da funktionen kun har et minimum. Gradient descent kommer altså altid til at pege mod det ene globale minimum. I funktioner hvor der er flere lokale minima, kan startværdien være afgørende for om gradient descent når at pege mod det globale minimum. Yderligere har antallet af iterationer effekt for om gradient descent når minimum. Der bliver dog analyseret for den optimale learningrate, som gør at gradient descent med sikkerhed kan finde minimum inden for det givne antal iterationer.

Til analysen af learningrate generes der et datasæt hvor støj sættes til 2. Dette giver gradient descent mulighed for at undersøge den underliggende sammenhæng uden væsentlig påvirkning af støjen i datasættet. \ Som redegjort for i redegørelsen er learningrate en kritisk parameter, og derfor testes både en lav, en passende og en høj værdi af $alpha$. Et scatterplot af data med `NOISE = 2` kan ses i @stoj2. Her er det tydeligt at det støjfyldte datasæt ligger lidt væk fra den oprindelig model, uden at have outliers der kan påvirke analysen.

#figure(
  image("/img/6.1/stoj2.png", width: 47%),
  caption: [Scatterplot af data ved $"NOISE" = 2$],
) <stoj2>

\ Gradient descent starter med at blive analyseret ud fra $alpha = 0,01$. Valget af 0,01 er baseret på at det er et klassisk valg når der arbejdes med små machine learning modeller, samtidig med at algoritmen er programmeret til ikke at vokse med datasættet. Det er stort nok til at kunne nå minimum inden for 30 steps uden at være så stor at den divergerer. Den kan altså forventes at algoritmen konvergere stabilt og når minimum inden for 30 iterationer. Se @lf_0.01 for loss-værdiens graf af kvadratsum. pr. iteration:
#figure(
  image("/img/6.1/lf_alpha0.01.png", width: 70%),
  caption: [Lossværdi pr. iteration ved $alpha$=0.01],
) <lf_0.01>
Her kan vi se at loss funktionen rammer minimum som forventet. Gradient descent finder frem til en matematisk model der er:
$ f(x,y) = 4,91x + 2,13y $
Hvilket er indenfor den nøjagtighedsgrænse og betyder at algoritmen har fundet det underliggende mønster. Det kan yderligere ses på @ll_0.01 af loss-landskabet at algoritmen konvergere pænt og roligt ned af bakken:
#figure(
  image("/img/6.1/ll_alpha0.01.png", width: 60%),
  caption: [Loss-landskab ved $alpha$=0.01],
) <ll_0.01>

\
\
\

Sættes learningrate for højt, f.eks. $alpha = 0,12$, kan det forventes at gradient descent divergerer. Skridtene er altså for store til at ramme ned i bakkens minimum. Der er generet nye data ud fra samme matematiske model og gradient descent får lov til at køre.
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
    caption: [Lossværdi pr. iteration ved $alpha$=0.12],
  ) <lf_0.12>
  ]
)
Det kan ses på @lf_0.12 at kvadratsumsafvigelsen falder indtil omkring 7 iterationer hvorfra den kun stiger. På @ll_alpha0.12 kan det også ses at gradient descent har divergeret. Den glider ikke længere ned af bakken, men springer fra side til side indtil den rammer et punkt hvor skridtet går forbi det minimum som gradienten peger mod. Det er altså som forventet ved en for høj learningrate.
Det kan også ses på algoritmens estimerede parametergæt: 
$ f(x,y) = -1,98x + -1,40y $
Hvilket er langt over de $ plus.minus 0,5$ parametrerne måtte ligge fra den oprindelige model. 
Til sidst, hvis $alpha$ er for lille, går det meget langsomt med at finde minimum. Det kan forventes at gradient descent ved en $alpha = 0,001$ konvergerer stabilt mod minimum, men tager for små skridt til at nå minimum på 30 iterationer. 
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

Der sker præcis det forventede, gradient descent når ikke til minimum på det givne antal iterationer. Gradient descents estimerede parametergæt bliver på:
$ f(x,y) = -2,53x + -2,42y $
Som igen er langt over den nøjagtighedsgrænse der er sat. Det vil altså sige hverken modellen eller optimeringen er gået godt. Kun ved den rette learningrate blev optimeringen og modellen god. 

== Optimering uden støj
Den mest effektive learningrate var $alpha = 0.01$, så det er den der bliver brugt i resten af analysen. Det vides derfor med sikkerhed også at gradient descent har mulighed for at ramme minimum, hvilket også er derfor at gradient descent får 30 iterationer. Gradient descent kunne se det underliggende mønster i et datasæt med en `NOISE = 2`. Deraf kan det forventes at ved ingen støj, så finder gradient descent minimum og forventeligt endnu tættere på den oprindelige model end da datasættet havde støj. Scatterplottet for datasæt uden støj er udelukkende prikker der ligger oven i hinanden, se @scatter0 . 
#figure(
    image("/img/6.2/scatter_stoj0.png", width: 60%),
    caption: [Scatterplot ved støj = 0],
  ) <scatter0>

Lader vi gradient descent køre, ses:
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

Her kan det altså ses at gradient descent rammer minimum og ender med parametre som er $0,1$ tæt på den oprindelige model:
$ f(x,y) = 4,91x + 1,99y $
Gradient descent finder altså minimum og kommer endnu tættere på den oprindelige funktion end ved `NOISE = 2` præcis som forventet. Køres algoritmen yderligere 4 gange med nye datasæt pr. kørsel, sikres det at det ikke udelukkende var én heldig kørsel, men at der tegner sig et mønster:

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, center, center),
    inset: 8pt,
    stroke: 0.5pt + luma(180),
    fill: (_, y) => if y == 0 { rgb("#dbeafe") },
    table.header(
      [*Kørsel*], [*$a$-værdi*], [*$b$-værdi*],
    ),
    [Kørsel 2], [4,93], [1,92],
    [Kørsel 3], [4,96], [1,97],
    [Kørsel 4], [4,96], [1,94],
    [Kørsel 5], [4,91], [1,94],
  ),
  caption: [Estimerede værdier for $a$ og $b$, ved støj = 0],
) <tabel-stoj0>

Der tegner sig altså et mønster af at gradient descent kan se det underliggende mønster og finder frem til den oprindelige model inden for $-0,1$ af de oprindelige værdier.

== Optimering med stigende støj
Når støjniveauet stiger, kan det forventes at jo mere støj der kommer, desto dårligere end model finder gradient descent. Det kan forventes at selve optimeringen stadig går godt, altså at gradient descent fortsætter med at kunne finde minimum for tabsfunktionen. Jo mere støj og jo flere outliers der kommer i datasættet, desto mere forskudt bliver det fra det oprindelige datasæt. Derfor rykkes det underliggende mønster og bliver sværere for gradient descent at finde frem til.

=== Optimering med støjniveau på 10
Det kan forvente at et støjniveau på 10 ikke sætter gradient descent meget af kurs. Det er for det første grundet at de ideelle $z$-værdier spænder mellem $[-35,35]$, hvilket betyder at det lineære mønster stadig er tydeligt ift. støjen. Ydermere fordi støjen er normalfordelt omkring $0$, så vil positive og negative afvigelser i høj grad udligne sig selv henover $100$ datapunkter. På @scatter10 kan det ses at støjdata er længere væk fra de originale data end på @stoj2. 

#figure(
  image("/img/6.3/scatter_stoj10.png", width: 60%),
  caption: [Scatterplot ved støj=10],
) <scatter10>

Det bliver også tydeligt på scatterplottet at der er flere outliers ift. den oprindelige data. Køres gradient descent ender den med parametergættene:
$ f(x,y) = 4,92x + 1,99y $
Hvilket er inden for nøjagtighedsgrænsen, præcis som forventet. Yderligere ses det på kvadratsum pr. iteration grafen og loss-landskabet at gradient descent finder minimum:

#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  [
  #figure(
      image("/img/6.3/ll_stoj10.png", width: 101%),
      caption: [loss-landskab ved støj=10],
    ) <ll_stoj10>
  ],
  [
  #figure(
    image("/img/6.3/lf_stoj10.png", width: 114%),
    caption: [Kvadratsum pr. iteration, støj=10],
  ) <lf_stoj10>
  ]
)
#pagebreak()
Køres der 4 gange mere ud fra nye data og samme støjniveau fås: 
#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, center, center),
    inset: 8pt,
    stroke: 0.5pt + luma(180),
    fill: (_, y) => if y == 0 { rgb("#dbeafe") },
    table.header(
      [*Kørsel*], [*$a$-værdi*], [*$b$-værdi*],
    ),
    [Kørsel 2], [4,59], [2,11],
    [Kørsel 3], [5,07], [2,62],
    [Kørsel 4], [5,42], [1,90],
    [Kørsel 5], [5,30], [2,23],
  ),
  caption: [Estimerede værdier for $a$ og $b$, ved støj = 10],
) <tabel-stoj10>
Hvilket tegner på at `NOISE = 10` ikke gør at loss-funktionen afviger specielt meget fra den oprindelige data.

=== Optimering med støjniveau på 100
Hvis støjniveauet skrues op på `NOISE = 100`, kan det forventes at tabsfunktionens minimum forskubbes markant væk fra de oprindelige parametre. Det skyldes signal-til-støj rationen forværres kraftigt, da støjens spredning bliver langt større end spredningen i de ideelle værdier. Samtidig bliver afstanden til ydrepunkter endnu større og fordi mindste kvadraters metode kvadrerer afvigelserne, bliver outliers vægtet endnu mere og trække tabsfunktionens minimum væk fra den oprindelige model. I @scatter100 nedenunder kan det ses tydeligt at de ideelle data fra den matematiske model ligger i et samlet bånd med en spredning på $[-35,35]$, mens de støjfyldte datapunkter ligger meget mere spredt, således bliver det underliggende mønster i høj grad overdøvet af støjen.

#figure(
  image("/img/6.3/scatter_stoj100.png", width: 60%),
  caption: [Scatterplot ved  støj = 100],
) <scatter100>

Køres gradient descent fås denne matematiske model:
$ f(x,y) = 6,80x + 1,56y $
Parameterne $a$ og $b$ har rykket sig fra de oprindelige parameterværdier på $a = 5, b=2$. Det er præcis som forventet. Nøjagtigheden er oversteget grænsen, hvilket betyder modellen altså ikke beskriver det underliggende mønster specielt godt. Det er dog stadig til at gætte på hvad de originale parameter kunne være. På den anden side kan man se på kvadratsum pr. iterationer grafen at loss rammer minimum, hvilket også er tydeligt i loss-landskabet, se @lf_stoj100 og @ll_stoj100:

#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  [
  #figure(
    image("/img/6.3/ll_stoj100.png", width: 96%),
    caption: [Loss-landskab, støj=100],
  ) <ll_stoj100>
  ],
  [
  #figure(
  image("/img/6.3/lf_stoj100.png", width: 118%),
  caption: [Kvadratsum pr. iteration, støj=100],
  ) <lf_stoj100>
  ]
)

Igen laves der nye datasæt fire gange mere og kører gradient descent for at se at der faktisk er et mønster, se @tabel-stoj100 for værdierne af parameterne $a$ og $b$ gennem fire kørsler:
#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, center, center),
    inset: 8pt,
    stroke: 0.5pt + luma(180),
    fill: (_, y) => if y == 0 { rgb("#dbeafe") },
    table.header(
      [*Kørsel*], [*$a$-værdi*], [*$b$-værdi*],
    ),
    [Kørsel 2], [5,64], [1,32],
    [Kørsel 3], [4,63], [-0,36],
    [Kørsel 4], [1,02], [-0,67],
    [Kørsel 5], [10,54], [4,35],
  ),
  caption: [Estimerede værdier for $a$ og $b$, ved støj = 100],
) <tabel-stoj100>
Her ses en generel tendens til at loss funktionen er blevet forskudt, ligesom det sås i den første kørsel. Kørsel nummer 4 skiller sig dog ud fra resten, ved at parameter $a$ er blevet dobbelt så stor. Det kan ses på loss landskabet at gradient descent rammer udover den givne afgrænsning på $[-10,10]$. Denne afgrænsning er der fordi det er inden for dette rum at det vides at parametergæt der ligger op ad den originale kommer til at være. Ud fra parameterværdien a i kørsel 4 kan det konkluderes ud fra @ll_stoj100test4 at minimum er blevet skubbet for loss funktion til netop en parameterværdi ($a = 10,54$) som er udenfor afgrænsningen. Ud fra loss funktionen kan det dog konkluderes at algoritmen finder et stabilt minimum uden at divergere, se @lf_stoj100test4.:
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  [
  #figure(
    image("/img/6.3/ll_stoj100test4.png", width: 95%),
    caption: [Loss-landskab, støj=100, kørsel 4],
  ) <ll_stoj100test4>
  ],

  [
  #figure(
    image("/img/6.3/lf_stoj100test4.png", width: 113%),
    caption: [Kvadratsum pr. iteration, støj=100, kørsel 4],
  ) <lf_stoj100test4>
  ],
)
Generelt er det som forventet, der har bare været et datasæt med nogle kraftige positive eller negative x-værdier, som mindste kvadraters metoden straffer endnu kraftigere hvilket har resulteret i et ryk i tabsfunktionens minimum.  

=== Optimering med støj niveau på 200
Fordobles støjen til 200, kan det forventes at datasættet nu har for meget støj til at gradient descent finde de oprindelige parametre. Det forventes altså ikke at gradient descent kan finde det underliggende mønster i det givne støjfyldte datasæt, hvilket illustreres i @scatter200. Her ses det at der er et tydeligt mønster i den oprindelige data, men at det støjfyldte data ligger spredt meget mere tilfældigt. Selv ved flere kørsler kan det forventes at gradient descent ikke kan finde de oprindelige parametre.
#figure(
  image("/img/6.3/scatter_stoj200.png", width: 60%),
  caption: [Kvadratsum pr. iteration, støj=200],
) <scatter200>
Den første kørsel gav en matematisk model på: 
$ f(x,y) = 4,17x + -1,97y $
Hvilket er langt tættere på end forventningen. Parameteren $a$ er kun $-0,83$ fra den oprindelige værdi. Hvoraf paramteren $b$ ligger lidt mere forventeligt længere væk. Det kan forventes at denne kørsel tilfældigt har ramt tæt på $a$, men at det ikke fortsætter i de næste kørsler. Det kan ses at gradient descent finder et minimum som også ligger inden for den givne afgrænsning på @ll_stoj200 og @lf_stoj200:

#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  [
  #figure(
    image("/img/6.3/ll_stoj200.png", width: 96%),
    caption: [Loss-landskab, støj=200],
  ) <ll_stoj200>
  ],

  [
  #figure(
    image("/img/6.3/lf_stoj200.png", width: 110%),
    caption: [Kvadratsum pr. iteration, støj=200],
  ) <lf_stoj200>
  ],
)
For at være sikker på at der ikke tegner sig et lignende mønster som i første kørsel, men at den lavede forventning stadig holder og vil danne det sande mønster så kører gradient descent fire gange mere på fire forskellige datasæt, se @tabel-stoj200:

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, center, center),
    inset: 8pt,
    stroke: 0.5pt + luma(180),
    fill: (_, y) => if y == 0 { rgb("#dbeafe") },
    table.header(
      [*Kørsel*], [*$a$-værdi*], [*$b$-værdi*],
    ),
    [Kørsel 2], [8,78], [-1,44],
    [Kørsel 3], [8,10], [17,70],
    [Kørsel 4], [8,45], [-3,84],
    [Kørsel 5], [4,21], [8,69],
  ),
  caption: [Estimerede værdier for $a$ og $b$, ved støj = 200],
) <tabel-stoj200>
Det kan ses at der tegnes et mønster i at begge parameterværdierne afviger kraftigt, ofte med mere end $3$ og helt op til over $15$ fra de oprindelige værdier. Det er som forventet at det afviger med de lidt iver $3$ fra de oprindelige.
På kørsel 2 kan det ses at $b$ værdien, på $b = 17,70$, ryger langt over det som den originale parameterværdi er på. På loss landskabet er der stadig en begrænsning på [-10,10] for området hvor loss tegnes. Men i kørsel 2 ligger b lang udover denne begrænsning, hvilket kan ses på loss-landskabet, hvor landskabet stopper, stien for parametrene fortsætter, se @ll_stoj200test2. Det ligner dog stadig at gradient konvergere og rammer sit forskudte minimum. 
#figure(
  image("/img/6.3/ll_stoj200test2.png", width: 60%),
  caption: [Loss-landskab, støj=200, kørsel 2],
) <ll_stoj200test2>

Det viser sig at tegne det mønster som var forventet, hvilket netop er derfor der bliver kørt samme algoritme på nye datasæt fire gange yderligere.

Det kan altså konkluderes på baggrund af analysen af gradient descents evne til at finde underliggende mønstre i datasæt med stigende støj, at det  lykkedes algoritmen at finde minimum for tabsfunktion underordnet støjen. Det var dog ikke muligt ved meget støj at for algoritmen at finde den optimale model til datasættet.

