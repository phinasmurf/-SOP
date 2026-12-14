= Analysering af algoritmen
Gradient descent algoritmen kommer til at blive analyseret ud fra den kendte lineære matematiske model, $f(x,y) = 5x+2y$, som al data generes ud fra. Målet er at minimere tabsfunktionen, da den repræsenterer hvor godt modellen passer til data. Før algoritmen analyseres ud fra tabsfunktionen, så sættes der fokus på hvilken effekt startværdier, iterationer og learningrate har for gradient descents evne til at minimere tabsfunktionen. Herefter vil fokus være på hvor hurtigt algoritmen minimere tabsfunktionen med en stigende grad af støj i datasættet. Tabsfunktionen bliver repræsenteret som et tre dimensionel landskab, for at vise grafisk hvordan gradient descent finder rundt i loss landskabet. \

Gradient descent bliver først analyseret ud fra startværdier, iterationer og learningrate for at etablere de bedst mulige forhold til at undersøge dens evne til at navigere i et loss-landskab. Heraf ved vi med større sikkerhed også at det ikke er andre parametre der spiller ind i en dårligere performet gradient descent.
For at opsummere bliver gradient descent algoritmen altså vurderet ud fra om den kovergerer/divergerer, om nøjagtighed ligger inden for *+/- x* ud fra den originale model og om den finder det globale minimum. \

== Implementering af Gradient Descent
Gradient descent algoritmen der bliver brugt er en modificeret version af XXX's algoritme. Modifikationerne har primært været omskrivning af formler og mere overskuelighed af programmet. Der er til sidst tilføjet en del som plotter loss-landskabet for loss-funktionen. Programmet bruger de fire samme biblioteker som er gennemgået i 5. Data. Se bilag X for programkode for hele gradient descent. \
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
gradients = (2/m)*(X.T @ error
theta -= learningrate * gradients
``` 
Linje 1 starter med at beregne residualet mellem forudsigelserne af output og det faktiske output. Dette beregnes i starten af loopet, da det primære formål er at mindske kvadratsummen af residualet, og have styr på mindskelsen for hver iteration. Matematisk skrives `error` som: 
$ e_i = (a x_i + b y_i - z_i) $
Herefter beregnes gradienten, som vektoren med de to partielle afledte af $a$ og $b$. Det er tabsfunktionen af kvadratsummens afvigelse der differentieres, hvor de partielle afledte mht. $a$ og $b$ skal findes. Tabsfunktionen er:
$ L(a,b) = 1/m sum_(i=1)^m (a dot x_i + b dot y_i - z_i)^2 $
Ved brug af kædereglen, ($f(u)=2u dot u'$), for opløftede funktioner fås af tabsfunktionen partielt afledt mht. $a$:
$ partial / (partial a) (a dot x_i + b dot y_i - z_i)^2 = 2(a x_i + b y_i - z_i) dot (a x_i) $
$ =2 e_i dot x_i $
X matrixen (x_i, y_i data) multipliceret med error matrixen giver altså de partielle afledte som vektor, heraf gradienten. Inden X matrixen og error matrixen kan matrixmultipliceret, transformeres X matrixen fra (m, 2) til (2, m) som kan matrixmultipliceres med error der er på formen (1,m), visuelt sker dette:
$ X = mat(x_1, y_1; x_2, y_2; dots.v, dots.v; x_m, y_m) $ 
$ X.T = mat(x_1, x_2, dots.h x_m; y_1, y_2, dots.h y_m) $
$ e_i = mat(e_1; e_2; dots.v; e_m) $
$ X.T dot e_i = mat(x_1 e_1+, x_2e_2 +, dots.h + x_m e_m; y_1 e_1+, y_2e_2+, dots.h + y_m e_m) $
Heraf bliver `X.T @ error` til en $(2,1)$-vektor, 
\
\
\
\
 Derefter beregnes gradienten. \
```python gradients = (2/m)*(X.T @ error) ``` \ 
Her svarer `X.T @ error` til beregningen af de partielle afledte med hensyn til $a$ og $b$ samlet i en samlet vektor. Hvis vi starter med at kigge på differentiationen. Tabsfunktionen ser således ud:
* $ L(a,b) = 1/m sum_(i=1)^m (a dot x_i + b dot y_i - z_i)^2 $
Det er netop denne vi som nævnt vil minimere, det derfor også denne som skal differentieres. Her kommer $1/m$ ind da gradienten beregnes ud fra den gennemsnitlige kvadratsum, som  har præcis samme minimum som den samlede kvadratsum, men sikrer at learningrate ikke vokser med antallet af datapunkter. Ifølge kædereglen differentieres en funktion i anden således:
$ 2u dot u' $
I denne situation svarer u i førnævnte tabsfunktion til: 
$ a dot x_i + b dot y_i - z_i $ 
Som netop svarer til residualet i `error` variablen. $u$ er altså lig med `error`, som vi nu beskriver $e_i$ for at gøre de næste udregner mere overskuelige. Partielt afledes $a$ hvor $b$ er konstant får vi: 
$ partial / (partial a) (a dot x_i + b dot y_i - z_i)^2 $
Ydre afledt: 
$ 2(a dot x_i + b dot y_i - z_i) = 2 e_i $
Indre afledt: *
$ partial/(partial a) (a dot  x_i) = x_i $
Da $(b dot y_i)$ og $z_i$ er konstanter hvis afledte bliver lig $0$.
Ganges det sammen får vi:
$ 2 e_i dot x_i $
Partielt afledes $b$ hvor $a$ er konstant får vi:
$ 2 e_i dot y_i $
Skrevet med sumtegnet bliver de:
$ (partial L )/(partial a) = (2/m) dot sum_(i=1)^m (x_i dot e_i) $
$ (partial L )/(partial b) = (2/m) dot sum_(i=1)^m (y_i dot e_i) $
X matrixen er sat op på formen $(m,2)$, altså:
$ X = mat(x_1, y_1; x_2, y_2; dots.v, dots.v; x_m, y_m)  $
Hvor `X.T` transponerer matrixen til at (2, m) som netop ganges på med `error` der er på formen (m,1). Heraf bliver matrixmultiplikationen:
$ (2,m) dot (m,1) = (2,1) $
Og der udregnes netop $(2/m) dot sum(y_i dot e_i)$, som netop udregner begge partielle afledte samtidig i en vektor. 


Til sidst bliver parametrene opdateret ud fra learningraten og gradienterne. \
```python theta -= learningrate * gradients ``` \ 
Netop denne linje er den som svarer til:
$ x_(n+1) = x_n - alpha gradient f(x_n) $
I gradient descents formelle formel. Her bliver theta opdateret så det nye residual kan udregnes, og loopet kører det givne antal iterationer. I loopet bliver parametrene $a$, $b$ og tabsværdien gemt for hver iteration, så algoritmens bevægelse kan følges i loss-landskabet.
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

``
== Optimering med forskellige parametre af algoritmen
Til at starte med kigger vi på et datasæt med minimal støj, det gør vi fordi det ikke giver mening at lade gradient descent finde minimere noget som er på minimum.*uddyb* \
Den første og mest kritiske parameter er learningrate $alpha$. Det er netop denne som kan gøre optimeringen god eller ødelægge gradient descents mulighed for at finde minimum. Som nævnt tidligere. Alle gennemgange har en noise på 2, det giver en smule variation således at gradient descent kan arbejde, men giver stadig mulighed for at finde og se fejl. Som visualiseret i @stoj2 er data lidt væk fra den originale, uden at have outliers og lignende.
#figure(
  image("/img/6.1/stoj2.png", width: 70%),
  caption: [Scatterplot af data ved $"støj" = 2$],
) <stoj2>
\ Gradient descent starter ud med at bruge en $alpha = 0.01$ som gæt. Den matematiske model som gradient descent skal finde er: 
$ f(x,y) = 5x + 2y $ Se @lf_0.01 under for kvadratsum pr. iteration, altså loss funktionens udvikling ved $alpha = 0.01$:
#figure(
  image("/img/6.1/lf_alpha0.01.png", width: 70%),
  caption: [Loss pr. iteration ved $alpha$=0.01],
) <lf_0.01>
Her kan vi se at loss funktionen rammer et minimum. Gradient descent finder frem til en matematisk model der er:
$ f(x,y) = 4.91x + 2.13y $
Hvilket er indenfor den nøjagtighedsgrænse som er sat på $+ - 0.5$. Vi kan se på loss landskabet med de indtegnede skridt:
#figure(
  image("/img/6.1/ll_alpha0.01.png", width: 60%),
  caption: [Loss-landskab ved $alpha$=0.01],
) <ll_0.01>
Vi kan for det første se at der kun er et minima, så gradienten kommer altid til at stile efter det globale minima. For det andet, kan vi se at gradient descent rammer bunden, med pæne skridt, den "glider" altså ned ad bakken og overshooter ikke i processen. $alpha$ er dog ikke for høj, så der kommer ikke divergens hvoraf gradient descent slet ikke kan finde minimum. \
Sættes $alpha$ for højt, f.eks. $alpha = 0.12$, tager gradient descent for store skridt og kan simpelthen ikke komme ned i bakken og ramme minimum. Jeg har lavet nye data ud fra samme matematiske model og lader gradient descent konvergere:
#figure(
  image("/img/6.1/ll_alpha0.12.png", width: 60%),
  caption: [Loss-landskab ved $alpha$=0.12],
) <ll_alpha0.12>

#figure(
  image("/img/6.1/lf_alpha0.12.png", width: 60%),
  caption: [Scatterplot af data],
) <loss_0.00108>
Gradient descent tager altså for lange skridt og kan ikke nå minimum. Gradient descent rammer et punkt hvor gradienten peger ned ad, men bakken er for lille ift. skridtet der bliver taget, og gradient descent rammer højere oppe ad bakken. Det kan også ses på algoritmens estimerede vægtegæt: 
$ f(x,y) = -1.98x + -1.40y $
Hvilket er mere end 0.5 fra nøjagtigheden der stiles efter. Det kan også ses på @ll_alpha0.12 at der er sket divergence, hvor algoritmen simpelthen bare går mellem to punkter uden mulighed for at ramme minimum.
Til sidst, hvis $alpha$ er for lille, går det meget langsomt med at finde minimum. Se Bilag X for loss pr. iteration ved $alpha$ = 0.001.

Yderligere, hvis ikke gradient descent får nok iterationer til at nå at konvergere mod minimum, kan den heller ikke nå det, se FIGUR X. 
*loss + losslandskab, men det giver vel sig selv?*

FORVENTNING!!!

== Optimering uden støj
Vi bruger $alpha$ = 0.01, da det var den mest effektive og brugbare learningrate. Gradient descent får 30 iterationer da det har været nok i tidligere prøver. Hvis vi fjerner al støj i data, så bliver spørgsmålet egentlig bare om gradient decent kan se mønstret i dataen den får. Vi kan forvente at gradient descent rammer den præcise matematiske model vi har givet data:
Lader vi gradient descent gå mod minimum ser vi:
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  [
  #figure(
    image("/img/6.2/ll_stoj0.png", width: 100%),
    caption: [Loss-landskab, støj=0],
  ) <ll_stoj0>
  ],

  [
  #figure(
    image("/img/6.2/lf_stoj0.png", width: 100%),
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


