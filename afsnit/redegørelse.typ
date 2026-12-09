#set heading(numbering:"1.")
#set text(lang: "da")

= Redegørelse for funktioner af flere variable
En funktion af flere variable, også kaldet en multivariabel funktion, er funktioner der har mere end én uafhængig variabel @webmat_multi. I en klassisk funktion afhænger funktionsværdien kun af en enkelt variabel, nemlig x-værdien. Altså: $ y = f(x) $ 
Man har kun et input og et output, hvilket kan visualiseres i et koordinatsystem med to dimensioner, nemlig x-aksen og y-aksen. Se @graf-xy med graf for $f(x)=x^2$. 
#figure(
  image("/img/graf_x_y.png", width: 60%),
  caption: [x,y-plot af $f(x)=x^2$],
) <graf-xy>
\ Tager vi udgangspunkt i funktioner af to variable, $f(x,y)$, så kræver det et tredimensionelt koordinatsystem for at kunne tegne grafen. Det skyldes at vi skal bruge to akser til de to uafhængige variable, og en akse til funktionsværdien. Funktionsværdien er z-aksen, også skrevet $f(x,y)$, og  afbildes oftest lodret opad, således at $z = f(x,y)$. I modsætning til grafen for en funktion af en variable der danner en kurve i planen, danner grafen for en funktion af to variable en flade i rummet. Det tredimensionelle rum er visualiseret i @graf-xy med graf for $f(x,y) = x^2 + y^2$
#figure(
  image("/img/graf_x_y_z.png", width: 60%),
  caption: [x,y,z-plot af $f(x,y)=x^2+y^2$],
) <graf-xyz>
Det er let at se på grafen her hvor minimummet for funktionen ligger, men det er ikke lige så let, når funktionen har flere variable eller når vi skal undersøge hvordan den ændrer sig i forskellige retninger. Derfor bruges differentiation af flere variable til at bestemme hældninger og steder hvor der potentielt er et minimum eller maksimum.

\


== Differentiation af funktioner af flere variable
Når vi differentiere en funktion af en variable, vil vi finde hældningen i et bestemt punkt. For en funktion af en variabel kræver det at differentialkvotienten har en entydig og endelig grænseværdi når vi lader skridtene gå mod nul: $ f'(x_0) = display(lim_(h->0)) (f(x_0 + h)-f(x_0))/h $ Hvilket også kan beskrives som en glat graf, uden knæk, når funktionen plottes, se @graf-xy. 

Når vi har en funktion af flere variable, vil vi stadig undersøge hældningen. Men i stedet for hældningen i et bestemt punkt, vil vi undersøge den i én bestemt retning ad gangen. Det gør vi ved brug af partielle afledte, hvor vi lader en variabel ændrer sig og holder de andre konstante. Det kan visualiseres gennem en snitkurve, som er skæringskurven mellem grafen for funktionen og et plan, hvor $x$ eller $y$ holdes konstant, se @snitkurve. En snitfunktion til snitkurven for konstant $y_0$ er den funktion hvor og vi lader x-variere. Altså $g(x)=f(x,y_0)$ @aimat_snit. Tilsvarende ved konstant $x_0$ og vi lader y variere får man snitfunktionen $h(y)=f(x_0,y)$. Hvis vi derefter vil finde hældningen langs snitkurven differentieres snitfunktionen.

#figure(
  image("../img/axbyc_3d.png", width: 80%),
  caption: [Snitkurve af funktionen f(x,y)]
) <snitkurve>

Notationen for første ordens partielle afledede af $f(x,y)$ med hensyn til henholdsvis $x$ og $y$ skrives som: 
$ frac(partial , partial x) f(x, y) = f_x (x,y) $ 
$ frac(partial , partial y) f(x, y) = f_y (x,y) $
Her kaldes $partial$ for et blødt d. Når man differentiere en funktion af flere variable bruges de samme regneregler som for differentiation af en variabel. Yderligere, når de partielle afledede funktioner $f_x (x,y)$ og $f_y (x,y)$ er veldefineret i alle punkter i et givent område, så er de i sig selv funktioner af to reelle variable @aau2018. 

Snitfunktionen $g(x) = f(x, y_0)$ fra tidligere giver en funktion langs et bestemt snit, men den partielle afledte $f_x (x,y)$ er en generel funktion der viser hældningen i $x$-retningen for vilkårlige $(x,y)$ punkter hvor $y$ er konstant under differentiationen. \ *Giv f.eks. eksempel via. snitkurven*

Et hurtigt eksempel på en funktion af to variable kunne være $f(x,y) = x^2 + y^2$. Heraf kan vi finde snitfunktion hvor $y_0 = 2$:
$ f(x,2) = g(x) = x^2 + 4 $ 
Differentierer vi snitfunktionen får vi hældningen i det givne snit:
$ g'(x) = 2x $
Hvis vi derimod finder den partielle afledte med hensyn til x, får vi:
$ (partial)/(partial x) f_x (x,y) = 2x $
De giver altså begge $2x$ da den ikke afhænger af $y$. Men snitfunktionen er knyttet til en bestemt værdi af $y$ hvor partielle afledte gælder for hele funktionen.

Det er også muligt med funktioner af flere variable at finde anden ordens partielle afledte. Ved at kigge på  Ved første ordens partielle afledte får vi to nye differentierede funktioner som set ovenfor:
$ (partial f)/ (partial x) "&" (partial f)/ (partial y)  $

Ved at differentiere første ordens partielle afledte får man fire ny funktioener som noteres @aau2018 :
$ f_"xx"(x,y) = (partial^2 f) /(partial x^2)(x,y) $
$ f_"xy"(x,y) = (partial^2 f) /(partial y partial x)(x,y) $
$ f_"yx"(x,y) = (partial^2 f) /(partial x partial y)(x,y) $
$ f_"yy"(x,y) = (partial^2 f) /(partial y^2)(x,y) $

Netop fordi førsteordens partielle afledte selv er funktioner af to reelle variable, bliver det muligt at finde de partielle afledte af anden orden.Vi kommer nærmere ind på anden ordens partielle afledte når vi snakker om maksima og minima. \
Så partielle afledte bruges altså til at finde hældningen i en bestemt retning, men det er ikke tilstrækkelig information til at finde et minimum eller maksimum. Derfor bruges gradienten, som er en vektor der kan beskrive i hvilken retning en hældning er.

== Gradienter 
Gradienten af en funktion er en vektor som fortæller i hvilken retning funktionen vokser mest i et bestemt punkt. Længden af gradienten er defineret som normen af vektoren, og gradienten er nulvektoren i stationære punkter @baeldung_gradient. Gradienten er defineret af nabla-operatoren:
$ nabla eq.triple (partial/(partial x), partial/(partial y)) $
Gradienten tager et punkt á to input og giver en 2 dimensionel vektor. Så gradienten af en funktion er lig med vektoren med de partielle afledede @khan_gradient. For at finde gradient kræver det derfor at vi har de partielle afledte af vores givne funktion. 
Gradienten for en given funktion $f(x,y)$ er således:
$ nabla f(x, y) =  (partial/(partial x), partial/(partial y)) f(x,y) = (partial/(partial x)f(x,y), partial/(partial y)f(x,y) ) $
Heraf får vi så at det første koordinat er funktionen partiel afledt med hensyn til x, og det andet koordinat er funktionen partiel afledt med hensyn til y. Nabla-operatoren findes i flere dimensioner end to. Ligeså mange variable man har til en funktion, så mange koordinater har gradienten @khan_gradient. Skrevet matematisk betyder det:
$ f(x_1, x_2, ... , x_n) = gradient f_n = ((partial f)/(partial x_1), (partial f)/(partial x_2), ... , (partial f)/(partial x_n) ) $
Forskellen på nabla-operatoren og gradienten er at gradienten er resultatet af at bruge nabla-operatoren på en funktion af flere variable @webmat_gradient. \
Bruger vi eksemplet $f(x,y) = x^2 + y^2$ får vi gradienten:
$ nabla f(x,y) = (2x,2y) $
Det er også muligt med eksemplet at se at et givent punkt vil give en vektor der peger væk fra origo, vi arbejder i punkt(1,1)
$ nabla f(1,1) = ((partial f)/(partial x), (partial f)/(partial y))= (2dot 1,2 dot 1)=(2,2) $
Vi får altså en vektor der peger væk fra origo. Det er også relativt let at forestille sig at jo længere væk fra origo vi kommer, jo længere bliver vektoren, samtidig med at vi kan se det i @graf-xyz.


== Globale og lokale minima og maksima
Ekstrema er en betegnelse for både minima og maksima. Når vi snakker om ekstrema i en funktion er det vigtigt at skelne mellem globale og lokale ekstrema. Et globalt minimum er det punkt hvor funktionen har den laveste værdi i hele sin mængde. Et lokalt minimum er derimod et punkt hvor funktionen har den laveste værdi i et bestemt område. Det samme gælder for globale og lokale maksima. 

=== Lokale ekstrema 
Vil vi finde et lokalt ekstrema for en funktion af flere variable kan vi bruge gradienten. Vi ved at ved stationære punkter er gradienten lig med nulvektoren. Afgrænser vi et område funktionsmængden af en funktion, er vi garanteret at finde et lokalt ekstrema. Som vi kan finde ved at finde de punkter hvor gradienten er lig med nulvektoren. Det er samme tilgang som når vi finder lokale ekstrema for funktioner af en variabel, hvor differentialkvotienten er lig med nul. 

\ Matematisk kan det skrives som:
$ nabla f(x,y) = 0 $

Der kan f.eks. forekommer saddelpunkter, som kan være svære at komme over for at finde globalt punkt. Se *figur*:

Men den analytiske tilgang til at finde ekstrema er meget lig med den man bruger når man finder det i funktioner af en variable. Men det kommer i lidt flere steps. Vi starter med at prøve at finde lokalt maksima/minima. Til at starte med gør man som med en variabel. Af en funktion, $f(x,y)$, ønsker vi at finde de input punkter hvor gradienten er nul. Det vil vise hvor tangent planen er flad @khan_partial_test. Altså, gradienten har sin nul vektor: 
$ nabla f(x,y) = 0 $
Ligesom med en funktion af en variabel, kan man ikke vide om det er et lokalt minimum eller maksimum man finder ved nulvektoren. Yderligere, når man arbejder med flere variable kan der også forekomme saddelpunkter, som er et punkt hvor funktionen har en højere værdi end de omkringliggende punkter i en retning, men lavere værdi i en anden retning, se @saddle-point .

#figure(
  image("../img/saddle_point.svg", width: 80%),
  caption: [Saddelpunkt af funktionen f(x,y) - billede wikipedia],
) <saddle-point>

Det er derfor nødvendigt at bruge andre metoder til at bestemme om der er lokalt maksimum, minimum eller saddelpunkt. Der findes forskellige metoder, men alle analytiske tilgange kræver at man finder de partielle afledte af anden orden. Man kan nemlig bruge anden ordens partielle afledte til at finde ud af hvordan en hældning hælder. Man kan bla.a. bruge det som kaldes andens ordens partielle afledte test, der netop verificere hvordan et givent punkt hælder @khan_partial_test. 


Man udregner for sin funktion af andens ordens partielle afledte denne:
$ H = f_"xx" (x_0, y_0)f_"yy" (x_0, y_0) - f_"xy" (x_0, y_0)^2 $
Ud fra resultatet sammenligner man resultatet med 0. Hvis $H<0$ så er $(x_0,y_0)$ et saddelpunkt. Hvis $H>0$ så er $(x_0,y_0)$ enten maksima eller minima. Her kigger man så på om $f_"xx"$ eller $f_"yy"$ er mindre end 0, så er der et lokalt maksimum. Hvis det derimod er højere end 0, så er der lokalt minima. Til sidst hvis H = 0, så har vi ikke nok information om funktion til at vide mere @khan_partial_test. \

=== Globale ekstrema
Målet med optimering er at finde et globalt ekstrema, men dette kan være svært at finde da der opstår lokale ekstrema. På en funktions hele mængde er det ikke garanteret at finde et globalt ekstrema, da funktionen kan uendelig mange bakker og dale. Metoden til at finde et globalt ekstrema er at finde alle lokale ekstrema og sammenligne dem, men det kan være svært og nogle gange umulig med komplicerede funktioner at gøre. Derfor bruges der i stedet optimeringsalgoritmer til at finde et globalt ekstrema, som er en numerisk tilgang til at finde et minimum eller maksimum.

= Optimeringsalgoritme
I maskinlæring anvendes optimeringsalgoritmer til at finde de parametre, der giver den bedst mulige model ud fra store mængder data. I fx billedgenkendelse, er der typisk mange tusinde eller millioner af input, altså variable, fremfor de to, $(x,y)$ som vi har arbejdet med. Man kan deraf forestille sig hvor kompliceret det er at skulle finde andens ordens partielle afledte af alle tusinde parametre og undersøge hvor funktionen har maksimum eller minimum. Yderligere i maskinlæring er der ikke en begrænset funktionsmængde. Den analytiske metode til at finde et ekstrema er derfor ikke en reel mulighed i den virkelig verdenen, da det ville tage for meget tid og ressourcer ift. en numerisk tilgang. Sådan en tilgang finder ikke eksakte værdier, men estimater som er tæt nok på. Optimeringsalgoritmer bygger på matematikken af multivariable funktioner med fokus på partielle afledte og gradienter. 

== Lineær regression
Regression er den måde man modellerer og undersøger sammenhænge mellem input og output på baggrund af data, for at forudsige nye værdier. Når vi specifikt arbejder med lineær regression, betyder det at vi bruger en lineær model som tolkning/forventning af det mønster vi kommer til at se i dataene. En linear model ser således ud:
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
Gradient Descent er den mest basale og mest anvendte optimeringsalgortime, den bruger direkte gradienten af en funktion til iterativt og numerisk at tilnærme sig en værdi.En af de forskel fra at finde lokale ekstrema analytisk og numerisk gennem gradient descent, er at gradient descent ikke bruger andenordens partielle afledte. Den bruger bare gradienten med førsteordens partielle afledte, hvilket gør den meget hurtigere og kræver mindre "regnekraft". Det er en simpel, effektiv og anerkendt metode til at fit lineære modeller. Gradient descent formlen ser således ud:
$ x_(n+1) = x_n - alpha gradient f(x_n) $
Hvor $x_n$ er den nuværende værdi, $x_(n+1)$ er den næste værdi, $alpha$ er skridtlængden, også kaldet learning rate, og $gradient f(x_n)$ er gradienten af funktionen i det nuværende punkt. Gradient descent starter med en tilfældig værdi for $x_0$ og beregner derefter gradienten i dette punkt. Derefter opdateres værdien af $x_n$ ved at trække gradienten fra den nuværende værdi, multipliceret med skridtlængden. Dette gentages indtil gradienten er tæt på nul, hvilket indikerer at vi har fundet et minimum. 

=== Loss funktion
er mindste kvadraters metodes funktion  
"I maskinlæring bruges loss funktioner til at vurdere hvor godt en model passer til data. Loss funktioner måler forskellen mellem de forudsagte værdier og de faktiske værdier, og jo mindre forskellen er, jo bedre passer modellen til data. I lineær regression bruges mindste kvadraters metode som loss funktion, da det er en simpel og effektiv måde at minimere afvigelsen mellem de forudsagte og faktiske værdier." no trust andet citat"

=== Begrænsninger med Gradient Descent
Gradient descent har flere begrænsninger. Den er yderst sensitiv overfor learningrate, og den er ikke optimal til at finde globale minimum. Det er den ikke da gradienten kun peger direkte hvor den står nu, det første gæt er altså også et make og break for om gradient descent kan finde det globale minimum.
Den er vigtigt i gradient descent at vælge  $alpha$ helt rigtig, da den kan ødelægge optimeringen. Hvis den er for stor divergerer(forklar) modellen, er den for lille går det alt for langsomt til at gradient descent er en fordel at bruge @medium_GD. 
Yderligere, er gradient descent ikke garanteret at finde 
- learning rate er vigtig (evt. med grafik)
- local minimum er issue
- differntiavle funktioner kun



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

