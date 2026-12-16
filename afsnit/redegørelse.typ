#set heading(numbering:"1.")
#set text(lang: "da")

= Redegørelse for funktioner af flere variable
En funktion af flere variable, også kaldet en multivariabel funktion, er funktioner der har mere end én uafhængig variabel @webmat_multi. I en klassisk funktion afhænger funktionsværdien kun af en enkelt variabel, nemlig x-værdien. Altså: $ y = f(x) $ 
Man har kun et input og et output, hvilket kan visualiseres i et koordinatsystem med to dimensioner, nemlig x-aksen og y-aksen. Se @graf-xy med graf for $f(x)=x^2$. Se @bilag_2dgrafer for programmet der visualisere den 2 dimensionelle graf.
#figure(
  image("/img/graf_x_y.png", width: 60%),
  caption: [x,y-plot af $f(x)=x^2$],
) <graf-xy>
\ Tages der udgangspunkt i funktioner af to variable, $f(x,y)$, så kræver det et tredimensionelt koordinatsystem for at kunne tegne grafen. Det skyldes at der skal bruges to akser til de to uafhængige variable, og en akse til funktionsværdien. Funktionsværdien er z-aksen, også skrevet $f(x,y)$, og  afbildes oftest lodret opad, således at $z = f(x,y)$. I modsætning til grafen for en funktion af en variable der danner en kurve i planen, danner grafen for en funktion af to variable en flade i rummet. Det tredimensionelle rum er visualiseret i @graf-xyz med graf for $f(x,y) = x^2 + y^2$. Se @bilag_3dgrafer for programmet der visualiserer de 3 dimensionelle grafer.
#figure(
  image("/img/graf_x_y_z.png", width: 60%),
  caption: [x,y,z-plot af $f(x,y)=x^2+y^2$],
) <graf-xyz>
Det er let at se på grafen her hvor minimummet for funktionen ligger, men det er ikke lige så let, når funktionen har flere variable eller når vi skal undersøge hvordan den ændrer sig i forskellige retninger. Derfor bruges differentiation af flere variable til at bestemme hældninger og steder hvor der potentielt er et minimum eller maksimum.

== Differentiation af funktioner af flere variable
Når vi differentiere en funktion af en variable, vil vi finde hældningen i et bestemt punkt. For en funktion af en variabel kræver det at differentialkvotienten har en entydig og endelig grænseværdi når vi lader skridtene gå mod nul: 
$ f'(x_0) = display(lim_(h->0)) (f(x_0 + h)-f(x_0))/h $ 
Her er $x_0$ det valgte punkt at differentiere og $h$ er skridtlængden langs x-aksen. Dette kan også beskrives som en glat graf, uden knæk, når funktionen plottes, se @graf-xy. 

Når der arbejdes med en funktion af flere variable, er målet stadig at undersøge hældningen. Men i stedet for hældningen i et bestemt punkt, undersøges den i én bestemt retning ad gangen. Det gøres ved brug af partielle afledte, hvor man lader en variabel ændrer sig og holder de andre konstante. Det kan visualiseres gennem en snitkurve, som er skæringskurven mellem grafen for funktionen og et plan, hvor $x$ eller $y$ holdes konstant, se @snitkurve. En snitfunktion til snitkurven for konstant $y_0$ er den funktion hvor og vi lader x-variere. Altså $g(x)=f(x,y_0)$ @aimat_snit. Tilsvarende ved konstant $x_0$ og vi lader y variere får man snitfunktionen $h(y)=f(x_0,y)$. Hvis vi derefter vil finde hældningen langs snitkurven differentieres snitfunktionen.

#figure(
  image("../img/snitkurve.png", width: 80%),
  caption: [Snitkurve af funktionen $f(x,-2) = 2⁢x^2−6⁢𝑥−3$, @aimat_snit]
) <snitkurve>
På figuren ses en funktion af flere variable afbidlet i rummet med en lyserød flade. Den blå 2 dimensionelle plan er snittet i grafen ved en konstant $y = -2$, den sorte kurve er selve snitkurven, hvor det sorte punkt er der man kan finde hældningen langs kurven.

Notationen for første ordens partielle afledede af $f(x,y)$ med hensyn til henholdsvis $x$ og $y$ skrives som: 
$ frac(partial , partial x) f(x, y) = f_x (x,y) $ 
$ frac(partial , partial y) f(x, y) = f_y (x,y) $
Her kaldes $partial$ for et blødt d. Når man differentiere en funktion af flere variable bruges de samme regneregler som for differentiation af en variabel. Yderligere, når de partielle afledede funktioner $f_x (x,y)$ og $f_y (x,y)$ er veldefineret i alle punkter i et givent område, så er de i sig selv funktioner af to reelle variable @aau2018. 

Snitfunktionen $g(x) = f(x, y_0)$ fra tidligere giver en funktion langs et bestemt snit, men den partielle afledte $f_x (x,y)$ er en generel funktion der viser hældningen i $x$-retningen for vilkårlige $(x,y)$ punkter hvor $y$ er konstant under differentiationen. \ 

Et eksempel på en funktion af to variable kunne være $f(x,y) = x^2 + y^2$. Heraf kan vi finde snitfunktion hvor $y_0 = 2$:
$ f(x,2) = g(x) = x^2 + 4 $ 

Differentierer vi snitfunktionen får vi hældningen i det givne snit:
$ g'(x) = 2x $
Hvis vi derimod finder den partielle afledte med hensyn til x, får vi:
$ (partial)/(partial x) f(x,y)= f_x (x,y) = 2x $
De giver altså begge $2x$ da den ikke afhænger af $y$. Men snitfunktionen er knyttet til en bestemt værdi af $y$ hvor partielle afledte gælder for hele funktionen.

Det er også muligt med funktioner af flere variable at finde anden ordens partielle afledte. Ved at kigge på  Ved første ordens partielle afledte får vi to nye differentierede funktioner som set ovenfor:
$ (partial f)/ (partial x) "&" (partial f)/ (partial y)  $

Ved at differentiere første ordens partielle afledte af en funktion med to variable får man fire ny funktioener som noteres @aau2018:
$ f_"xx" (x,y) = (partial^2 f) /(partial x^2)(x,y) $
$ f_"xy" (x,y) = (partial^2 f) /(partial y partial x)(x,y) $
$ f_"yx" (x,y) = (partial^2 f) /(partial x partial y)(x,y) $
$ f_"yy" (x,y) = (partial^2 f) /(partial y^2)(x,y) $
Man differentierer altså først mht. den ene variabel (den ene partielle afledte) og derefter med den variabel. For kontinuerte funktioner bliver $f_"xy" (x,y) = f_"yx" (x,y)$. Ved bare tre parametre får man $3^2$ anden partielle afledte, hvilket hurtigt opskaleres ved flere parametre.

Netop fordi førsteordens partielle afledte selv er funktioner af to reelle variable, bliver det muligt at finde de partielle afledte af anden orden. Vi kommer nærmere ind på anden ordens partielle afledte når vi snakker om maksima og minima. \
Så partielle afledte bruges altså til at finde hældningen i en bestemt retning, men det er ikke tilstrækkelig information til at finde et minimum eller maksimum. Derfor bruges gradienten, som er en vektor der kan beskrive i hvilken retning en hældning er.

== Gradienter 
Gradienten af en funktion er en vektor som fortæller i hvilken retning funktionen vokser mest i et bestemt punkt. Gradienten er defineret af nabla-operatoren:
$ nabla eq.triple (partial/(partial x), partial/(partial y)) $
Gradienten tager et punkt á to input og giver en 2 dimensionel vektor. Så gradienten af en funktion er lig med vektoren med de partielle afledede @khan_gradient. For at finde gradient kræver det derfor at vi har de partielle afledte af vores givne funktion. 
Gradienten for en given funktion $f(x,y)$ er således:
$ nabla f(x, y) =  (partial/(partial x), partial/(partial y)) f(x,y) = (partial/(partial x)f(x,y), partial/(partial y)f(x,y) ) $
Heraf får vi så at det første koordinat er funktionen partiel afledt med hensyn til x, og det andet koordinat er funktionen partiel afledt med hensyn til y. Nabla-operatoren findes i flere dimensioner end to. Ligeså mange variable man har til en funktion, så mange koordinater har gradienten @khan_gradient. Skrevet matematisk betyder det for en funktion: 
$ f(x_1, x_2, ... , x_n) $ 
At gradienten er:
$ gradient f_(x_1, x_2 dots x_n) = ((partial f)/(partial x_1), (partial f)/(partial x_2), ... , (partial f)/(partial x_n) ) $
Forskellen på nabla-operatoren og gradienten er at gradienten er resultatet af at bruge nabla-operatoren på en funktion af flere variable @webmat_gradient. \
Gradienten er en vektorer der viser hvilken vej funktionen vokser mest. Dette kan illustreres med et vektor felt, se @gradient_vektorfelt, hvor hver vektor svarer til gradienten forskellige punkter. Vektorerne er farvekoordineret således; jo mere rød, desto længere en vektor; jo mere blå, desto mindre vektor. Jo længere fra origo man kommer, desto stejlere bliver grafen hvilket afspejles i vektorerne.

#figure(
  image("../img/gradients_as_vektors.png", width: 80%),
  caption: [Vektorfelt af gradienter ved $f(x,y) = x^2 + y^2$, @khan_gradientvektor]
) <gradient_vektorfelt>

Bruger vi eksemplet $f(x,y) = x^2 + y^2$ får vi gradienten:
$ nabla f(x,y) = (2x,2y) $
Det er også muligt med eksemplet at se at et givent punkt vil give en vektor der peger væk fra origo, vi arbejder i punkt(1,1)
$ nabla f(1,1) = ((partial f)/(partial x), (partial f)/(partial y))= (2dot 1,2 dot 1)=(2,2) $
Vi får altså en vektor der peger væk fra origo. Det er også relativt let at forestille sig at jo længere væk fra origo vi kommer, jo længere bliver vektoren, samtidig med at vi kan se det i @graf-xyz.
Længden af gradienten er defineret som normen af vektoren, og gradienten er nulvektoren i stationære punkter @baeldung_gradient. Dette skrives matematisk som:

#math.equation(block: true, numbering: "(1)")[
  $ nabla f(x,y) = (0,0)  $
] <nulvektor_gradient>


== Globale og lokale minima og maksima
Ekstrema er en betegnelse for både minima og maksima. Når vi snakker om ekstrema i en funktion er det vigtigt at skelne mellem globale og lokale ekstrema. Et globalt minimum er det punkt hvor funktionen har den laveste værdi i hele sin mængde. Et lokalt minimum er derimod et punkt hvor funktionen har den laveste værdi i et bestemt område. Det samme gælder for globale og lokale maksima. 

=== Lokale ekstrema 
Skal der findes et lokalt ekstrema for en funktion af flere variable så bruges gradienten. Ved stationære punkter vides det at gradienten er lig med nulvektoren, se @nulvektor_gradient. Afgrænses et område funktionsmængden af en funktion, er det garanteret at finde et lokalt ekstrema. Dette kan findes ved at finde de punkter hvor gradienten er lig med nulvektoren. Det er samme analytiske tilgang som når man finder lokale ekstrema for funktioner af en variabel, hvor man finder punkter hvor differentialkvotienten er lig med nul. Man undersøger altså hvor tangentlinjen ikke hælder og dermed er flad @khan_partial_test. 
Problemet med funktioner af flere variable er at man ikke udelukkende kigger efter maksimum eller minimum. Der kan også forekomme saddelpunkter, som er et punkt hvor hvis man går en vej er der lokalt maksimum, men vender man $90 degree $ og tager et skridt så er der lokalt minimum, se @saddle-point. I origo, punkt $(0,0)$, midt på fladen bøjer funktionen opad langs x-aksen, lokalt minimum. Men fladen bøjer nedad langs y-aksen, lokalt maksimum.
Ved at finde de stationære punkter er der nu indblik i hvor funktionen er flad, men som ved en variabel er dette stadig ikke nok. Man undersøger derfor hvordan de omkringliggende punkter hælder.

#figure(
  image("../img/saddelpunkt.png", width: 60%),
  caption: [Saddelpunkt af funktionen $f(x,y) = x^2-y^2$],
) <saddle-point>


For at finde ud af analytisk om der er lokalt maksimum, minimum eller et saddelpunkt skal man finde anden ordens partielle afledte. Dette svarer til at man ved en variabel finder det punkt hvor differentialkvotienten er nul, hvorefter man differentiere en gang til. Her viser et positivt resultat at der er lokalt minimum og modsat viser et negativ resultat at der er lokalt maksimum. De anden ordens partielle afledte bruges altså til at finde ud af hvordan en hældning hælder. Man kan bla.a. bruge det som kaldes andens ordens partielle afledte test, der netop verificere hvordan et givent punkt hælder @khan_partial_test. 

Man udregner for sin funktion af andens ordens partielle afledte denne formel:
$ H = f_"xx" (x_0, y_0)f_"yy" (x_0, y_0) - (f_"xy" (x_0, y_0))^2 $
Her samles $f_"xy" (x,y) $ og $ f_"yx" (x,y)$ til $(f_"xy" (x_0, y_0))^2$ som fortalt i differentiation af funktioner af flere variable. $(x_0,y_0)$ er det stationære punkt. Ud fra resultatet sammenligner man resultatet med 0. Hvis $H<0$ så er $(x_0,y_0)$ et saddelpunkt. Hvis $H>0$ så er $(x_0,y_0)$ enten maksima eller minima. Her kigger man så på om $f_"xx"$ eller $f_"yy"$ er mindre end 0, så er der et lokalt maksimum. Hvis det derimod er højere end 0, så er der lokalt minima. Til sidst hvis H = 0, så har vi ikke nok information om funktion til at vide mere @khan_partial_test. Hvilket jo ligner metoden til at finde ud af hvordan en hældning hælder ved en variabel. \

=== Globale ekstrema
Målet med optimering er at finde et globalt ekstrema, men dette kan være svært at finde da der opstår lokale ekstrema. På en funktions hele mængde er det ikke garanteret at finde et globalt ekstrema, da funktionen kan uendelig mange bakker og dale. Metoden til at finde et globalt ekstrema er at finde alle lokale ekstrema og sammenligne dem, men det kan være svært og nogle gange umulig med komplicerede funktioner at gøre. Derfor bruges der i stedet optimeringsalgoritmer til at finde et globalt ekstrema, som er en numerisk tilgang til at finde et minimum eller maksimum.

= Optimeringsalgoritme
I maskinlæring anvendes optimeringsalgoritmer til at finde de parametre, der giver den bedst mulige model ud fra store mængder data. I fx billedgenkendelse, er der typisk mange tusinde eller millioner af input, altså variable, fremfor de to, $(x,y)$ som vi har arbejdet med. Man kan deraf forestille sig hvor kompliceret det er at skulle finde andens ordens partielle afledte af alle tusinde parametre og undersøge hvor funktionen har maksimum eller minimum. Yderligere i maskinlæring er der ikke en begrænset funktionsmængde. Den analytiske metode til at finde et ekstrema er derfor ikke en reel mulighed i den virkelig verdenen, da det ville tage for meget tid og ressourcer ift. en numerisk tilgang. Sådan en tilgang finder ikke eksakte værdier, men estimater som er tæt nok på. Optimeringsalgoritmer bygger på matematikken af multivariable funktioner med fokus på partielle afledte og gradienter. 

== Lineær regression
Regression er den måde man modellerer og undersøger sammenhænge mellem input og output på baggrund af data, for at forudsige nye værdier. Når vi specifikt arbejder med lineær regression, betyder det at vi bruger en lineær model som tolkning/forventning af det mønster vi kommer til at se i dataene. En linear model ser således ud:
$ y = a x+b $
I regressionen er det så a og b som parametre som vi skruer på for at få x og y til at have den bedste sammenhæng. Men hvad betyder bedst og hvordan definerer vi hvornår noget er godt? Vi kan vurdere om modellens parametre er gode vha. mindste kvadraters metode, som snakkes mere om i næste afsnit. For at vurdere funktionen er god, ser man på afvigelsen mellem vores forventede output og det faktiske output. Dette kaldes residualer og betegnes: $ r_i = y_i - hat(y)_i $ Her er $r_i$ afvigelsen mellem forventet output og faktiske output, $y_i$ er den observerede y-værdi ud fra datasættet og $hat(y)_i$ er den estimerede y-værdi ud fra modellen. Målet er altså at finde den model der beskriver et datasæt bedst. 

== Mindste kvadrats metode
Formålet med mindste kvadraters metode er at mindske residualet for hvert datapunkt. Man prøver altså at gøre summen af de kvadrerede lodrette afstande mellem datapunkterne og regressionslinjen mindst muligt, se @MKM @fb2013.

#figure(
  image("../img/data_regression.png", width: 60%),
  caption: [Afbildning af datapunkter om en regressionslinje, @fb2013],
) <MKM>

På @MKM er den blå linje afstanden der ønskes minimeret. Der findes mange måder at mindske afstanden og finde parametrene. Vi bruger mindste kvadraters metode da det er en simpel og effektiv måde. Den tager højde for at datapunkter kan have forskellige fortegn og dermed udligne hinanden, dette gøres ved at tage kvadratet. Yderligere gør kvadratet også at større fejl spiller en større rolle end små fejl.
Ved mindste kvadraters metode opstilles en anden funktion end den vi arbejder med, da det nu er parametrene som er i fokus. Hvis vi f.eks. ønsker at finde værdien for en funktion af en parameter, $g(x)=a$, så er fremgangsmåden følgende; vi starter med at finde summen af alle kvadrerede afvigelser mellem de målte data og funktionen, her er det så kun a vi kan ændre på for at gøre funktionen mindre:
$ q(a) = (g(1)-"data"_1)^2 + (g(2)-"data"_2)^2 + (g(3)-"data"_3)^2 $
Heraf kan $g(1), g(2) "&" g(3)$ skrives som a, hvilket er defineret ovenover ved $g(x)=a$. $1,2,3$ er tre eksempel datapunkter med tilhørende målte værdier; $"data"_1, "data"_2, "data"_3$. Så vil vi gerne differentiere funktionen, fordi vi ønsker at minimere funktionen da det er det som giver den bedst mulige funktion @fb2013. Vi differentierer funktionen og sætter den lig nul, ligesom da vi skulle finde minima af en funktion af flere variable. Nu gør vi det så kun med en variabel og med en førsteordens differentiation, men tanken bag er lidt det samme. Ved at løse:
$ q'(a) = 0 $
Finder man der hvor funktionen er mindst og heraf hvad $a$ som parameter bør være for at få mindst mulige kvadrater @fb2013.

== Mindste kvadrats metode med flere variable
Udvider vi mindste kvadraters metode til at indeholde flere variable kan vi f.eks. omskrive funktion g til:
$ g(x) = a_1 dot f_1(x) + a_2 dot f_2(x) $
Hvoraf $f_1(x) = x^2$ og $f_2(x)=x$, men kan selvfølgelige være hvilken som helst given funktion som afhænger af x. Heraf er vores g(x) en funktion som afhænger af to parametre og af to funktioner som begge afhænger af x. Igen sætter vi q til at være summen af kvadraterne på afvigelserne:

#math.equation(block: true, numbering: "(1)")[
  $ q(a_1, a_2) = (g(x_1)-y_1)^2 +(g(x_2)-y_2)^2 +...+ (g(x_n)-y_n)^2 $
] <sum_kvadrat_afvigelser>


Forskellen er nu at q er en funktion af to variable, som vi ønsker at finde minimum af. Dette gør vi ved at finde de partielle afledte mht. $a_1 "&" a_2$ @fb2013: 
$ (partial q)/(partial a_1) "&" (partial q)/(partial a_2) $
Hvorefter vi finder: 
$ (partial q)/(partial a_1) = 0 \ (partial q)/(partial a_2)=0 $
Dette kan også skrives som en mere generel formel:
#math.equation(block: true, numbering: "(1)")[
  $ q(a_1, a_2) = sum_(i=1)^n (g(x_i)-y_i)^2 $
] <MK_LF>

Dette bliver generelle formel for mindste kvadraters metode med to parametre som skal optimeres. $q$ bliver til en funktion af parametrene $a_1, a_2$ fordi datapunkterne $x_1, y_1$ er faste konstanter. Her er $q(a_1, a_2)$ funktionen, n er antal datapunkter, $i = 1$ betyder at summationen starter ved datapunkt 1, altså $y_1 "og" x_1$ og til sidst er $(y_i - g(x_i))^2$ kvadrerede afvigelse for det i'te punkt @sum_kvadrat_afvigelser. 

== Matematikken bag Gradient Descent
Gradient Descent er den mest basale optimeringsalgoritme. Den bruger direkte gradienten af en funktion til iterativt og numerisk at tilnærme sig minimum. Til forskel af at finde ekstrema analytisk, er at gradient descent har en numerisk tilgang som kun bruger førsteordens partielle afledte. Dette gør algoritmen meget hurtigere og den undgår ressourcekrævende beregninger af anden ordens partielle afledte. Det er en simpel, effektiv og anerkendt metode til at fit lineære modeller. Gradient descent formlen ser således ud:
$ x_(n+1) = x_n - alpha gradient f(x_n) $
Her er $x_n$ den nuværende værdi, $x_(n+1)$ er den næste værdi, $alpha$ er skridtlængden, også kaldet learningrate, der tages hen mod minimum og $gradient f(x_n)$ er gradienten af funktionen i det nuværende punkt. Der står minus i formlen da gradienten peger i den retning hvor funktionen vokser mest, ved at trække den fra bevæger algoritmen sig modsat, altså i den retning hvor funktionen aftager mest hvilket er vejen til minimum.  \ 

Gradient descent starter med en tilfældig værdi for $x$ og beregner derefter gradienten i dette punkt. Derefter opdateres værdien af $x_n$ ved at trække gradienten fra den nuværende værdi, multipliceret med skridtlængden. Dette gentages indtil gradienten er tæt på nul, hvilket indikerer at der er fundet et minimum. 

=== Loss funktion
Loss funktionen bruges i maskinlæring til at vurdere hvor godt en model passer til data. Jo mindre loss funktionen er, desto tættere på minimum. Gradient descents mål er at minimere loss funktionen, man vil altså gerne komme så tæt på at alle kvadrater for hvert datapunkt er lig 0. Alt efter hvilken model man vil tilpasse sin data til, bruges forskellige loss funktioner. Men da der i denne opgave arbejdes med lineær modeller, bruges mindste kvadraters loss funktion, se @MK_LF. 

=== Begrænsninger med Gradient Descent
Selvom Gradient descent er en effektiv metode til at minimere loss funktionen for lineære modeller, så har den flere begrænsninger. En af de vigtigeste ting er at den er meget følsom overfor learningrate, $alpha$. Ved for lille learningrate konvergerer gradient descent rigtig langsomt, og bruger unødvendig tid og iterationer. Derimod ved en for stor learning rate risikerer man divergens, hvor gradient descent "hopper" over minimum. Gradient descent laver altså overshoot, og risikerer aldrig at ramme minimum, hvilket kort undersøges i analysen @medium_alpha .  \
Yderligere kan gradient descent ikke nødvendigvis finde det globale minimum. Den tager kun et skridt mod et minimum, uden at vide om det er lokalt eller globalt. Derfor findes der flere variationer af den basale gradient descent, som har fokus på f.eks. at lede efter globale minimum. På den måde kan startgættet for startværdien blive afgørende for algoritmens evne og mulighed for at finde globalt minimum.
Endelig kræver gradient descent, at funktionen er differentiabel. Rammes et punkt, hvor funktionen ikke er differentiabel, som ved et knæk, eksisterer gradienten ikke og algoritmen kan ikke beregne et nyt skridt.