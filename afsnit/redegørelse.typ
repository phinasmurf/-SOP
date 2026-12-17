#set heading(numbering:"1.")
#set text(lang: "da")

= Redegørelse for funktioner af flere variable
En funktion af flere variable, også kaldet en multivariabel funktion, er funktioner der har mere end én uafhængig variabel @webmat_multi. En klassisk én variabel funktions graf med 2 dimensioner er illustreret i @graf-xy. Se @bilag_2dgrafer for programmet der visualisere den 2 dimensionelle graf.
#figure(
  image("/img/graf_x_y.png", width: 50%),
  caption: [x,y-plot af $f(x)=x^2$],
) <graf-xy>
\ Tages der udgangspunkt i funktioner af to variable, $f(x,y)$, kræves der et tredimensionelt koordinatsystem til at illustrere planen. I modsætning til grafen for en funktion af én variabel der danner en kurve i planen, danner grafen for en funktion af to variable en flade i rummet. Rummet med fladen er visualiseret i @graf-xyz . Se @bilag_3dgrafer for programmet der visualiserer 3D-grafer.
#figure(
  image("/img/graf_x_y_z.png", width: 50%),
  caption: [x,y,z-plot af $f(x,y)=x^2+y^2$],
) <graf-xyz>

Grafisk er det let at se minimum, men ved flere variable bliver det sværere, derfor bruges partiel differentiation til at undersøge hældninger.

== Differentiation af funktioner af flere variable
Hvor differentiationen af en funktion af én variabel bestemmer hældningen i et punkt (forudsat at grafen er glat uden knæk), undersøges hældningen ved funktioner af flere variable i én akseretning ad gangen. Det gøres via partielle afledte, hvor man lader den variabel man differentierer med hensyn til ændre sig og holder de andre konstante. Differentiation af partielle afledede sker med samme regneregler som for differentiation af én variabel. Det kan visualiseres gennem en snitkurve som er skæringskurven mellem grafen for funktionen og et plan hvor $x$ eller $y$ holdes konstant, se @snitkurve.

#figure(
  image("../img/snitkurve.png", width: 50%),
  caption: [Snitkurve af funktionen $f(x,-2) = 2⁢x^2−6⁢𝑥−3$, @aimat_snit]
) <snitkurve>
På figuren ses en funktion af flere variable afbidlet i rummet med en lyserød flade. Den blå to dimensionelle plan er snittet i grafen ved $y = -2$, den sorte kurve er selve snitkurven, hvor det sorte punkt er der man kan finde hældningen langs kurven. Fastholdes $y = y_0$ eller $x = x_0$, fås snitfunktionerne $h(y)=f(x_0,y)$ og $g(x)=f(x,y_0)$ @aimat_snit, hvis afledede giver hældningen langs snitkurven.

Notationen for førsteordens partielle afledede af $f(x,y)$ med hensyn til henholdsvis $x$ og $y$ skrives som: 
#math.equation(block: true, numbering: "(1)")[
  $ frac(partial , partial x) f(x, y) = f_x (x,y) ,quad  
   frac(partial , partial y) f(x, y) = f_y (x,y) $
] <fo_pa>

$partial$ kaldes for et blødt d. Forskellen på snitfunktioner og partielt afledede er at snitfunktionen $g(x) = f(x, y_0)$ kun gælder for ét fast snit, angiver den partielle afledte $f_x (x,y)$ generelt hældningen i $x$-retningen i ethvert punkt $(x,y)$.

For at illustrere, at snitfunktionens afledede svarer til den partielle afledte i snittet, ses: $f(x,y) = x^2 + y^2$ ved $y_0 = 2$:
$ g(x) = f(x,2) = x^2 + 4 arrow.double g'(x) = 2x quad "og" quad f_x (x,y) = 2x $ 
De giver altså samme resultat ved bestemt $y_0$ eller $x_0$.

Er de to førsteordens partielle afledede i @fo_pa veldefinerede i alle punkter i et givent område, er de selv funktioner af to reelle variable. Ved at differentiere dem partielt endnu en gang fås de fire andenordens partielle afledede, som noteres @aau2018:
#math.equation(block:true, numbering: "(1)")[
  $ f_"xx" (x,y) = (partial^2 f) /(partial x^2)(x,y), quad f_"yy" (x,y) = (partial^2 f) /(partial y^2)(x,y) $
  ]<rene_anden>

#math.equation(block:true, numbering: "(1)")[
  $ f_"xy" (x,y) = (partial^2 f) /(partial y partial x)(x,y), quad f_"yx" (x,y) = (partial^2 f) /(partial x partial y)(x,y) $
]<blandede_anden>

*I @rene_anden ses de rene og i @blandede_anden ses de blandede andenordens partielle afledede. Når de blandede afledede er kontinuerte, gælder $f_"xy" (x,y) = f_"yx" (x,y)$ @aau2018. For en funktion af $n$ variable findes $n^2$ andenordens partielle afledte (fx $3^2 = 9$ ved tre variable), så antallet vokser hurtigt med antallet af variable. menneskelig gør* Andenordens partielle afledede bruges til at se hvordan en hældning hælder.

Da førsteordens partielle afledede er funktioner af to reelle variable, er det muligt at finde de partielle afledte af andenorden. Dette beskrives yderligere under afsnit om maksima & minima. \
Dermed bruges partielle afledte til at finde hældningen i en bestemt retning, men for at finde minimum eller maksimum bruges gradienten. 

== Gradienten
Gradienten af en funktion er en vektor bestående af funktionens partielle aflede, som peger i den retning hvor funktionen vokser mest i et givent punkt @khan_gradient. For en funktion af to variable $(x,y)$, skrives gradienten ved hjælp af nabla-operatoren $nabla$ som en todimensionel vektor:

$ nabla f(x, y) = partial/(partial x)f(x,y), partial/(partial y)f(x,y)  $

Her er første koordinat den partielle afledede med hensyn til $x$, og anden koordinat den partielle afledede med hensyn til $y$. Princippet kan generaliseres til en funktion $f(x_1, x_2, ... , x_n)$ med $n$ variable, hvor gradienten bliver en $n$-dimensionel vektor:

$ gradient f_(x_1, x_2 dots x_n) = ((partial f)/(partial x_1), (partial f)/(partial x_2), ... , (partial f)/(partial x_n) ) $

Gradientens retning og størrelse kan visualiseres genenem et vektorfelt i planen, hvor hver pil svarer til gradienten i det pågældende punkt, se @gradient_vektorfelt. Pilene er farvekodet efter længde, jo mere rød, desto længere vektor (stejlere graf) og jo mere blå, desto mindre vektor. For $f(x,y) = x^2 + y^2$ peger alle vektorerne væk fra origo og bliver længere væk fra midten, da fladen bliver mere stejl.

#figure(
  image("../img/gradients_as_vektors.png", width: 60%),
  caption: [Vektorfelt af gradienter ved $f(x,y) = x^2 + y^2$, @khan_gradientvektor]
) <gradient_vektorfelt>

For $f(x,y) = x^2 + y^2$ fås gradienten:
$ nabla f(x,y) = (2x,2y) $
*I punkt $(1,1)$ giver $nabla f(1,1) = (2 dot 1,2 dot 1)$ - en vektor som peger væk fra origo. Ved at øge $x,y$ kan det let ses at vektoren bliver længere og gradienten deraf stejlere.
Gradienten svarer til nulvektoren i et givent stationært punkt som  matematisk skrives @stationær: menneskelig gør*
#math.equation(block: true, numbering: "(1)")[
  $ nabla f(x,y) = (0,0)  $
] <nulvektor_gradient>


== Globale og lokale minima og maksima
Ekstrema er en fælles betegnelse for minima og maksima, som inddeles i lokale og globale ekstrema. Et globalt minimum er det punkt hvor funktionen har den laveste værdi i hele sin definitionsmængde. Et lokalt minimum er derimod et punkt hvor funktionen har den laveste værdi i et bestemt område. Tilsvarende gælder for maksima. 

=== Lokale ekstrema 
Lokalt ekstrema for en funktion af flere variable findes ved brug af gradienten. Ved at sætte gradienten lig med nulvektoren findes  punkter hvor tangentplanen er flad, altså stationære punkter som i @nulvektor_gradient, hvilket svarer til $f'(x) = 0$ ved én variabel.
Ved stationære punkter findes maksimum og minimum. I modsætning til funktioner af én variabel forekommer der saddelpunkter, som er et punkt der har lokalt minimum i en retning men lokalt maksimum i en anden. I origo på @saddle-point bøjer fladen opad langs x-aksen, men nedad langs y-aksen.
#figure(
  image("../img/saddelpunkt.png", width: 50%),
  caption: [Saddelpunkt af funktionen $f(x,y) = x^2-y^2$],
) <saddle-point>
For analytisk at afgøre typen af det stationære punkt $(x_0, y_0)$ bruges andenordens partielle afledte, som svarer til $f''(x)$ ved én variabel, i formlen @khan_partial_test: 

$ H = f_"xx" (x_0, y_0)f_"yy" (x_0, y_0) - (f_"xy" (x_0, y_0))^2 $

Da $f_"xy" = f_"yx" $ (som beskrevet ved @blandede_anden), kan det 
samles til $(f_"xy" (x_0, y_0))^2$.

Ved $H<0$ så er $(x_0,y_0)$ et saddelpunkt. Hvis $H>0$ så er $(x_0,y_0)$ enten maksima eller minima, hvorefter man kigger på værdien af $f_"xx"$. Ved $f_"xx" < 0$ er der lokalt maksimum, og ved $f_"xx" > 0$ er der lokalt minimum. Man kan også bruge $f_"yy"$ i stedet. Hvis $H = 0$ er der ikke nok information til at afgøre typen af stationært punkt @khan_partial_test. Dette ligner metoden ved én variable hvor ved $f''(x)$ afgører fortegnet om der er tale om minimum eller maksimum.
Afgrænses et område funktionsmængden af en funktion, er det garanteret at finde et lokalt ekstrema. 

=== Globale ekstrema
Målet med optimering er at finde det globale minimum. På en uafgrænset definitionsmængde er det ikke garanteret at der findes globalt ekstremum, da $"Vm"(f) = ]-infinity ; infinity[ $. Ydermere skal man analytisk ved en afgrænset definitionsmængde finde og sammenligne alle lokale minima. Hvilket hurtigt bliver uoverskueligt eller endda umulige ved komplekse funktioner med mange bakker og dale. Derfor bruges en numerisk tilgang ved hjælp af optimeringsalgoritmer til at finde globalt minimum

= Optimeringsalgoritme
I maskinlæring anvendes optimeringsalgoritmer til at finde de parametre, der giver den bedst mulige model ud fra store mængder data. Maskinlærings-modeller har typisk tusindvis eller millioner af variable, hvilket gør det kompliceret og beregningsmæssigt uoverkommelig at finde alle ekstrema analytisk med andensordens partielle afledte. Derfor anvendes i praksis numeriske metoder, som er langt mere effektive og finder en tilstrækkelig præcis tilnærmelse af minimum. Optimeringsalgoritmer bygger på matematikken af multivariable funktioner med fokus på partielle afledte og gradienter. 

== Lineær regression
Regression er  måden man modellerer og undersøger sammenhængen mellem input og output på baggrund af data, for at forudsige nye værdier. Ved lineær regression beskrives denne sammenhæng med en ret linje, en regressionslinje, som ses som  den sorte linje på @MKM.

#figure(
  image("../img/data_regression.png", width: 60%),
  caption: [Afbildning af datapunkter om en regressionslinje, @fb2013],
) <MKM>

Regressionslinjen beskrives matematisk ved den lineære model i  @lineær_model:

#math.equation(block: true, numbering: "(1)")[
$ y = a x+b $
]<lineær_model>

Ved lineær regression optimeres parametrene $a$ og $b$, så modellen beskriver sammenhængen mellem $x$ og $y$ bedst muligt. Men hvad betyder bedst? Man kan f.eks. se på residualet, også kaldet afvigelsen, som er den lodrette afstand mellem modellens forudsigelse, $hat(y)_i$, og datapunktet, $y_i$, se  de blå streger i @MKM. Residualet beregnes ved: 
$ r_i = hat(y)_i - y_i $
$r_i$ er residualet for de $i$'te datapunkt. Den bedste rette linje er den som gør alle afvigelserne mindst mulig. Men ved udelukkende at kigge på forskelle i y-værdier, vil punkter hhv. over og under regressionslinjen udligne sig hinanden @fb2013. Derfor anvendes mindste kvadraters metode.

== Mindste kvadrats metode
Mindste kvadraters metode benyttes i denne opgave da det er den optimale minimeringsmetode til lineær fit af modeller. Ved at kvadrere afvigelserne bliver alle bidrag positive og formålet med mindste kvadraters metode bliver dermed at mindske summen af de kvadrerede afvigelser @fb2013. Samtidig får store fejl en større rolle i kvadratsummen end små fejl,  de vægte altså mere. 

Ved mindste kvadraters metode opstilles en kvadratsumsfunktion $q$, som er en funktion af modellen parametre, mens datapunkterne er konstanter. For en simpel model med en parameter, $g(x)=a$, er kvadratsummen summen af de kvadrerede afvigelser mellem $g(x_i)$, modellens forudsigelse, og de målte værdier $y_i$.
$ q(a) = (g(x_1) - y_1)^2 + (g(x_2) - y_2)^2 + dots.c + (g(x_n) - y_n)^2 $
For at minimere afvigelsen differentieres funktionen, og den optimale parameterværdi findes ved $q'(a) = 0$
Ved at løse ligningen findes den optimale værdi af $a$, som minimerer kvadratsummen @fb2013.

== Mindste kvadrats metode med flere variable
Udvider vi mindste kvadraters metode til at indeholde flere variable kan vi f.eks. omskrive funktion g til:
$ g(x,y) = a_1 dot x + a_2 dot y $
Heraf er g(x) den funktion som afhænger af to parametre og af to variable. Igen sætter vi q til at være summen af kvadraterne på afvigelserne:

//#math.equation(block: true, numbering: "(1)")[
  $ q(a_1, a_2) = (g(x_1,y_1)-z_1)^2 +(g(x_2,y_2)-z_2)^2 +...+ (g(x_n,y_n)-z_n)^2 $
//] <sum_kvadrat_afvigelser>


Her betegner $z_i$ den målte outputværdi for det $i$'te datapunkt, svarende til $y_i$ i tilfældet med én variabel. Forskellen er nu at q er en funktion af to variable, som skal minimeres. Analytisk er det samme tilgang som med en parameter; funktionen partielt afledes mht. hhv. $a_1$ og $a_2$ hvorefter man løser @fb2013:
$ (partial q)/(partial a_1) = 0, quad (partial q)/(partial a_2)=0 $

Kvadratsumsfunktionen for en model med to parametre kan skrives som generel sumformel:
#math.equation(block: true, numbering: "(1)")[
  $ q(a_1, a_2) = sum_(i=1)^n (g(x_i, y_i)-z_i)^2 $
] <MK_LF>
Her er $n$ antal datapunkter, og hvert led $(g(x_i, y_i)-z_i)^2$ er den kvadrerede afvigelse for det $i$'te datapunkt.

== Matematikken bag Gradient Descent
Gradient descent er en basal iterativ optimeringsalgoritme, som udelukkende bruger førsteordens partielle afledte, altså gradienten, til numerisk at tilnærme sig en funktions minimum. Algoritmens opdateringsformel ser således ud:
#math.equation(block: true, numbering: "(1)")[
  $ x_(n+1) = x_n - alpha gradient f(x_n) $
] <GD_MATH>

Her er $x_n$ det nuværende punkt, $x_(n+1)$ er den næste værdi, $alpha$ er skridtlængden, også kaldet learningrate, og $gradient f(x_n)$ er gradienten af funktionen i det nuværende punkt. Der står minus i formlen da gradienten peger i den retning hvor funktionen vokser mest, ved at trække den fra bevæger algoritmen sig modsat, altså i den retning hvor funktionen aftager mest.  \ 

Gradient descent starter med en tilfældig værdi for $x_n$ og beregner derefter gradienten i dette punkt. Derefter opdateres værdien af $x_n$ ved at trække gradienten fra den nuværende værdi, multipliceret med skridtlængden. Dette gentages indtil gradienten er tæt på nul, hvilket indikerer at der er fundet et minimum. 

=== Loss funktion
Loss-funktionen (også kaldet tabsfunktionen) bruges i maskinlæring til at vurdere, hvor godt en model passer til data: jo lavere værdi, desto bedre model. Valget af loss-funktionen afhænger af modellen og opgaven, da denne opgave arbejder med lineære modeller, bruges mindste kvadraters funktion i @MK_LF. Gradient descents mål er at minimere denne funktion, så summen af de kvadrerede afvigelser bliver minimeret mest muligt.  

=== Begrænsninger med Gradient Descent
Selvom Gradient descent er en effektiv metode til at minimere loss-funktionen for lineære modeller, så har den flere begrænsninger. 
Algoritmen er meget følsom overfor learningrate, $alpha$. ved for lille $alpha$ bruges unødige iterationer for at gradient descent når minimum. Derimod ved for stor $alpha$ risikerer man divergens, som betyder at algoritmen overshooter og tager for store skridt ift. bakkedalen, hvilket resulterer i at algoritmen ikke kan nå minimum @IBM_GD. 
Gradient descent garanterer ikke at finde det globale minimum. Algoritmen kan sætte sig fast i lokalt minimum eller saddelpunkt, ved uheldig startværdi $x_n$. Til sidst kræver optimeringen at funktionen er differentiabel, da algoritmen ellers risikerer at ramme et udefineret punkt hvor gradienten ikke eksisterer.