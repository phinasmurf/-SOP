= Analysering af algoritmen
Jeg kommer til at analysere Gradient Descent algoritmen ud fra en kendt matematisk model, som jeg selv har generet data ud fra. Den matematiske model som jeg analyserer modellen ud fra er en lineær funktion af to variable. Målet er at minimere tabsfunktionen, da den repræsenterer hvor godt modellen passer til data. Før algoritmen analyseres ud fra tabsfunktionen, så sættes der fokus på hvilken effekt startværdier, iterationer og learningrate har for gradient descents evne til at minimere tabsfunktionen. Herefter vil fokus være på hvor hurtigt algoritmen minimere tabsfunktionen med en stigende grad af støj i datasættet. Tabsfunktionen bliver repræsenteret som et tre dimensionel landskab, for at vise grafisk hvordan gradient descent finder rundt i loss landskabet. \

Gradient descent bliver først analyseret ud fra startværdier, iterationer og learningrate for at etablere de bedst mulige forhold til at undersøge dens evne til at navigere i et loss-landskab. Heraf ved vi med større sikkerhed også at det ikke er andre parametre der spiller ind i en dårligere performet gradient descent.
For at opsummere bliver gradient descent algoritmen altså vurderet ud fra om den kovergerer/divergerer, om nøjagtighed ligger inden for *+/- x* ud fra den originale model og om den finder det globale minimum.

== Optimering med forskellige parametre af algoritmen
Til at starte med kigger vi på et datasæt med minimal støj, det gør vi fordi det ikke giver mening at lade gradient descent finde minimere noget som er på minimum.*uddyb* \
Den første og mest kritiske parameter er learningrate $alpha$. Det er netop denne som kan gøre optimeringen god eller ødelægge gradient descents mulighed for at finde minimum. Som nævnt tidligere. Alle gennemgange har en noise på 2, det giver en smule variation således at gradient descent kan arbejde, men giver stadig mulighed for at finde og se fejl. Som visualiseret i @alpha_0.2 er data lidt væk fra den originale, uden at have outliers og lignende.
#figure(
  image("/img/6.1/stoj2.png", width: 70%),
  caption: [Scatterplot af data ved $"støj" = 2$],
) <alpha_0.2>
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
Begynder vi at øge støjniveauet i dataen kan vi forvente at gradient descent stadig kan finde minimum af loss landskabet, men da data er så forskudt fra de originale, kan vi forvente at de parametre som gradient descent finder frem til ikke matcher de originale parametre. Vi kan forvente at et støjniveau på 10 ikke sætter gradient descent meget af kurs, da vi procentvis ikke ændrer meget på støjdata ift. de originale. Vi starter med at øge støj niveauet til 10 og lader gradient descent konvergere:




- Analyser hvordan algoritmen optimerer parametrene i en multivariabel model, og undersøg hvordan dens evne til at finde en optimal model påvirkes af stigende støj i datasættet.
- Sammenlign med hvordan den opførte sig uden støj.
- hav grafisk repræsentation af hvordan støj påvirker optimeringen.
- gør det samme som under "optimeringen" men med forskellige støjniveauer, og undersøg hvordan algoritmen opfører sig.
- kør flere gange med samme støjniveau, og undersøg om algoritmen finder det samme minimum hver gang. Så sætter jeg ikke alle penge på et støjdatasæt, men bliver mere videnskablig
