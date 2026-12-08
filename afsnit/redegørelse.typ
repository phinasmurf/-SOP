#set heading(numbering:"1.")
#set text(lang: "da")

= Redegørelse for funktioner af flere variable
En funktion af flere variable, også kaldet en multivariabel funktion, er funktioner der har mere end én uafhængig variabel @webmat_multi. I en klassisk funktion afhænger funktionsværdien kun af en enkelt variabel, nemlig x-værdien. Altså: $ f(x) = x $ 
Man har kun et input og et output, hvilket kan visualiseres i et koordinatsystem med to dimensioner, nemlig x-aksen og y-aksen. Se @graf-xy med graf for $f(x)=x^2$. 
#figure(
  image("/img/graf_x_y.png", width: 60%),
  caption: [x,y-plot af $f(x)=x^2$],
) <graf-xy>
\ Tager vi udgangspunkt i funktioner af to variable, $f(x,y)$, så kræver det et tredimensionelt koordinatsystem for at kunne tegne grafen. Det skyldes at vi skal bruge to akser til de to uafhængige variable, og en akse til funktionsværdien. Funktionsværdien kaldes typisk for z-aksen og  afbildes oftest lodret opad, således at $z = f(x,y)$. I modsætning til grafen for en funktion af en variable der danner en kurve i rummet, danner grafen for en funktion af to variable en flade i rummet. Det tredimensionelle rum er visualiseret i @graf-xyz med graf for $f(x,y) = x^2 + y^2$
#figure(
  image("/img/graf_x_y_z.png", width: 60%),
  caption: [x,y,z-plot af $f(x,y)=x^2+y^2$],
) <graf-xyz>
Vi kommer til at tage udgangspunkts i en lineær funktion af to variable som ser således ud:
$ f(x,y) = a x + b y + c $
Hvor $a, b, c$ er vores parametre, eller konstanter. $x, y$ er vores variable. Vi kan visualisere denne  funktion i et 3 dimensionelt rum, som kan ses i @3d. Vi ved det er *en lineær sammenhæng og kan derfor forvente en flad plan* - skal dette forklares?

#figure(
  image("../img/axbyc_3d.png", width: 80%),
  caption: [3D graf af funktion f(x,y)],
) <3d>


== Differentiation af funktioner af flere variable
Når vi differentiere en funktion af en variable så ønsker vi at finde ud af hvad hældningen er i præcis det punkt. For en funktion med en variabel er den differentiabel når differentialkvotienten har en entydig og endelig grænseværdi når vi lader skridtene gå mod nul, $f'(x_0) = display(lim_(h->0)) (f(x_0 + h)-f(x_0))/h$, hvilket også beskrives som en glat graf når funktionen plottes. Derimod når vi differentierer med funktioner af flere variable, ønsker vi stadig at finde hældningen, men her er det i én bestemt retning ad gangen. Det er det partielle afledte, altså retningshældningen, for en af variablerne i en bestemt retning. Med andre ord, er den partielle afledte altså differentiationen af en af variablerne mens de andre variabler holdes konstante. Dette kan visualiseres med snitkurver. En snitkurve er en plan som er parallel med enten x- eller y-aksen i en given funktion, skæringen mellem planen og funktionen kaldes snitkurven. Dette kan ses på @snitkurve
#figure(
  image("../img/axbyc_3d.png", width: 80%),
  caption: [Snitkurve af funktionen f(x,y)]
) <snitkurve>

* billede af snitkurve i en funktion* 

\ Dette gøres med de partielle afledte . Det er ikke alle funktioner, af flere variable eller ikke, som er differentiable. At funktionen er differentiabel kræver at man kan beregne differentialet til ethvert punkt @ml_mystery. Kernen af at differentiere funktioner af flere variable er således at man lader en af variablerne være variabel, hvilket er den man differentiere, mens man holder de andre variable konstante @aau2018. Notationen for dette skrives som: 
$ frac(partial , partial x) f(x, y) = f'_x (x,y) $ 
$ frac(partial , partial y) f(x, y) = f'_y (x,y) $
Her kaldes $partial$ for et blødt d. Når man differentiere en funktion af flere variable bruges de samme regneregler som for differentiation af en variabel. 

Hvis vi vender tilabage til snitkurven, er det netop den vi kan bruge til at illustrere hvordan vi finder de partielle afledede. Når vi holder en variabel konstant og kun differentierer den anden variabel, får vi nemlig snitkurven så vi kan finde du af hvad hældningen er i det punkt.

En funktion af flere variable kan f.eks. se således ud: $ f(x)=a x+b y +c $
Her er $x$ og $y$ to forskellige variable. Når man skal differentiere funktioner af flere variable, hedder det partiel differentiation. Kernen i partiel differentiation er at man holder den ene af variablerne konstante mens man differentiere den anden @aau2018.

Det er også muligt med funktioner af flere variable at finde anden ordens partielle afledte. Ved at kigge på  Ved første ordens partielle afledte får vi to nye differentierede funktioner som set ovenfor:
$ (partial f)/ (partial x) "&" (partial f)/ (partial y)  $

Ved at differentiere første ordens partielle afledte får man fire ny funktioener som noteres @aau2018 :
$ f_"xx"(x,y) = (partial^2 f) /(partial x^2)(x,y) $
$ f_"xy"(x,y) = (partial^2 f) /(partial y partial x)(x,y) $
$ f_"yx"(x,y) = (partial^2 f) /(partial x partial y)(x,y) $
$ f_"yy"(x,y) = (partial^2 f) /(partial y^2)(x,y) $

Vi kommer nærmere ind på anden ordens partielle afledte når vi snakker om maksima og minima.

== Gradienter 
Gradienten af en funktion er en vektor som fortæller i hvilken retning funktionen vokser mest i et bestemt punkt. Det er altså den som gør vi kan finde hældningen af funktioner af flere variable @ml_mystery. For at finde gradient kræver det derfor at vi har differentialet af vores givne funktion. Gradienten er defineret af nabla-operatoren:
$ nabla eq.triple (nabla/(nabla x), nabla/(nabla y)) $
Dette er altså definitioen på gradienten, det er en vektor som betegner vektoren i to dimensioner. Gradienten for vores tidligere funktion $f(x,y)$ er således:
$ nabla f(x, y) =  (nabla/(nabla x), nabla/(nabla y)) f(x,y) = (nabla/(nabla x)f(x,y), nabla/(nabla y)f(x,y) ) $
Heraf får vi så at det første koordinat er funktionen partiel afledt med hensyn til x, og det andet koordinat er funktionen partiel afledt med hensyn til y. Nabla-operatoren findes i flere dimensioner. Forskellen på nabla-operatoren og gradienten er at gradienten er resultatet af at bruge nabla-operatoren på en funktion af flere variable@webmat_gradient.


== Globale og lokale minima og maksima
Minima og maksima er de punkter hvor der enten lokalt eller globalt er den højeste værdi af en funktion. Når vi arbejder med flere variable opstår der dog nogle problemer med at finde minima og maksima. Der opstår nemlig lokale minima og maksima, som kan gøre det svært at finde det globale minima eller maksima. Der kan f.eks. forekommer saddelpunkter, som kan være svære at komme over for at finde globalt punkt. Se *figur*:

Men den analytiske tilgang til at finde ekstrema er meget lig med den man bruger når man finder det i funktioner af en variable. Men det kommer i lidt flere steps. Vi starter med at prøve at finde lokalt maksima/minima. Til at starte med gør man som med en variabel. Af en funktion, $f(x,y)$, ønsker vi at finde de input punkter hvor gradienten er nul. Det vil vise hvor tangent planen er flad @khan_partial_test. Altså, gradienten har sin nul vektor: 
$ nabla f(x,y) = 0 $
Men dette er ikke nok for at finde ud af om vi har lokalt minima, maksima eller endda et sadelpunkt. Her kommer 2. ordens partielle afledte ind i billedet. Disse bruger vi til at finde ud af hvordan en hældning hælder.
Dette kaldes andens ordens partielle afledte test, og den kan bruges til analytisk at verificere om vores fundne punkt tidligere er lokalt minima, maksima eller sadelpunkt @khan_partial_test. \
Man udregner for sin funktion af andens ordens partielle afledte denne:
$ H = f_"xx"(x_0, y_0)f_"yy"(x_0, y_0) - f_"xy" (x_0, y_0)^2 $
Ud fra resultatet sammenligner man resultatet med 0. Hvis $H<0$ så er $(x_0,y_0)$ et saddelpunkt. Hvis $H>0$ så er $(x_0,y_0)$ enten maksima eller minima. Her kigger man så på om $f_"xx"$ eller $f_"yy"$ er mindre end 0, så er der et lokalt maksimum. Hvis det derimod er højere end 0, så er der lokalt minima. Til sidst hvis H = 0, så har vi ikke nok information om funktion til at vide mere. \
Det bliver dog langt mere kompliceret og i nogle tilfælde umuligt at finde et globalt ekstrema, i hvert fald uden afgrænsning. Ved at sætte en afgrænsning er man garanteret et globalt ekstrema  

= Optimeringsalgoritme
I maskinlæring anvendes optimeringsalgoritmer til at finde de parametre, der giver den bedst mulige model ud fra store mængder data. I maskinlæring, fx billedgenkendelse, er der typisk mange tusinde input, fremfor de to, $(x,y)$ som vi har arbejdet med. Man kan deraf forestille sig hvor kompliceret det er at skulle finde andens ordens partielle afledte af alle tusinde parametre og undersøge om funktion har maksimum eller minimum. Yderligere i maskinlæring er der ikke en begrænset region. Den analytiske metode til at finde et ekstrema er derfor ikke en reel mulighed i den virkelig verdenen, da det ville tage for meget energi ift. en numerisk tilgang. Sådan en tilgang finder ikke eksakte værdier, men estimater som er tæt nok på. Derfor bygger optimeringsalgoritmer netop på matematikken bag multivariable funktioner og differentiation af disse. 

== Lineær regression
Regression er den måde man modellerer og undersøger sammenhænge mellem input og output på baggrund af data, for at forudsige nye værdier. Når vi specifikt arbejder med lineær regression, betyder det at vi bruger en linear model som tolkning/forventning af det mønster vi kommer til at se i dataene. En linear model ser således ud:
$ y = a x+b $
I regressionen er det så a og b som parametre som vi skruer på for at få x og y til at have den bedste sammenhæng. Men hvad betyder bedst og hvordan definerer vi hvornår noget er godt? Vi kan vurdere om modellens parametre er gode vha. mindste kvadraters metode, som vi snakker mere om i næste afsnit. For at vurdere funktionen er god, ser vi på afvigelsen mellem vores forventede output og faktiske output. Dette kaldes residualer og betegnes: $ r_i = y_i - hat(y)_i $ Her er $r_i$ afvigelsen mellem forventet output og faktiske output, $y_i$ er den observerede y-værdi ud fra datasættet og $hat(y)_i$ er den estimerede y-værdi ud fra modellen. Målet er altså at finde den model, herefter "indstille" parametrene ud fra dataen for at få det mindste residual.

== Mindste kvadrats metode
residualet mellem hver x & y, i anden (kvadrat) og summen af dem alle giver en funktion, den diff. og diff = 0
Formålet med mindste kvadraters metode er at mindske residualet for hvert datapunkt. Vi ønsker altså at gøre afstanden mellem vores datapunkter og regressionslinje mindst mulig på flest mulige datapunkter @fb2013. Der findes mange måder at mindske afstanden og finde paramatrene. Vi bruger mindste kvadraters metode da det er en simpel og effektiv måde. Den tager højde for at datapunkter kan have forskellige fortegn og dermed udligne hinanden, dette gøres ved at tage kvadratet. Herefter gør kvadratet også at større fejl spiller en større rolle en små fejl.
Ved mindste kvadraters metode opstilles en anden funktion end den vi arbejder med, da det nu er parametrene som er i fokus. Hvis vi f.eks. ønsker at finde værdien for en funktion af en paramter, $f(x)=a$, så er fremgangsmåden følgende. Vi starter med at finde summen af alle kvadrerede afvigelser mellem de målte data og funktionen, f.eks g(x)=a, her er det så kun a vi kan ændre på for at gøre funktionen mindre:
$ q(a) = (g(1)-"data"_1) + (g(2)-"data"_2) + (g(3)-"data"_3) $
Heraf kan $g(1), g(2) "&" g(3)$ skrives som a, da noget med konstant. Så vil vi gerne differentiere funktionen, fordi vi ønsker at minimere funktionen da det er det som giver den bedst mulige funktion @fb2013. Vi differentiere funktionen og sætter den lig nul, ligesom da vi skulle finde minima af en funktion af flere variable. Nu gør vi det så kun med en variabel og med en førsteordens differentiation, men tanken bag er lidt det samme. Ved at løse: $ q'(a) = 0 $
Finder man der hvor funktionen er mindst og heraf hvad a som parameter bør være for at få mindst mulige kvadrater @fb2013.

== Mindste kvadrats metode med flere variable
Udvider vi mindste kvadraters metode til at indeholde flere variable kan vi f.eks. omskrive funktion g til:
$ g(x) = a_1 dot f_1(x) + a_2 dot f_2(x) $
Hvoraf $f_1(x) = x^2$ og $f_2(x)=x$, men kan selvfølgelige være hvilken som helst given funktion som afhænger af x. Heraf er vores g(x) en funktion som afhænger af to parametre og af to funktioner som begge afhænger af x. Igen sætter vi q til at være summen af kvadraterne på afvigelserne:
$ q(a_1, a_2) = (g(1)-y_1)^2 +(g(2)-y_2)^2 +...+ (g(n)-y_n)^2 $
Forskellen er nu at q er en funktion af to variable, som vi ønsker at finde minimum af. Dette gør vi ved at finde de partielle afledte mht. $a_1 "&" a_2$ @fb2013: 
$ (partial q)/(partial a_1) "&" (partial q)/(partial a_2) $
Hvorefter vi finder: 
$ (partial q)/(partial a_1) = 0 \ (partial q)/(partial a_2)=0 $
Dette kan også skrives som en mere generel formel:
$ q(a_1, a_2) = sum_(i=1)^n (y_i - g(x_i))^2 $
Dette bliver generelle formel for mindste kvadraters metode med to parametre som skal optimeres. N er datapunkter osv..

== Matematikken bag Gradient Descent
Gradient Descent er den mest basale og mest anvendte optimeringsalgortime, den bruger direkte gradienten af en funktion til iterativt og numerisk at tilnærme sig en værdi. Det er en simpel og effektiv metode til at. . Gradient descent formlen ser således ud:
$ x_(n+1) = x_n - alpha gradient f(x_n) $
En af de forskel fra at finde lokale ekstrema analytisk og numerisk gennem gradient descent, er at gradient descent ikke bruger andenordens partielle afledte. Den bruger bare gradienten med førsteordens partielle afledte, hvilket gør den meget hurtigere og kræver mindre "regnekraft". 

Den vigtigeste parameter i gradient descent at vælge rigtig er $alpha$, da den kan ødelægge optimeringen. $alpha$ er skridt størrelsen. Hvis den er for stor divergerer modellen, er den for lille går det alt for langsomt til at gradient descent er en fordel at bruge @medium_GD. 

https://www.khanacademy.org/math/multivariable-calculus/applications-of-multivariable-derivatives/optimizing-multivariable-functions/a/what-is-gradient-descent 


Vi bruger mindste kvadraters metode som loss function til lineær regression da det er en meget let og anderkendt metode til netop lineær regression.
- Inkluder f(x,y) = x^2 + y^2 som eksempel, og forklar hvordan gradienten bruges til at finde minimum.
- Vis matematikken og kobl det på mindste kvadrats metode, og hvordan man kan bruge gradient descent til at finde minimum af kvadratsums afvigelsen. 
- kvadratssums afvigelsen som loss funktion
, så kan vi skrive den som: $ L(a) = sum_(i=1)^n (y_i - (a))^2 $
Til at starte med, den nye funktion er med ord egentlig bare vores residual for det givne datapunkt. 

== Hvorfor er optimering vigtigt i machine learning
- Forklar at optimering er vigtigt i machine learning, fordi det bruges til at finde de parametre, der giver den bedst mulige model ud fra store mængder data.
- Det er ikke muligt med analytisk optimering, når der er mange variable, derfor er numerisk optimering nødvendig.

