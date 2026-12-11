= Analysering af algoritmen
Jeg kommer til at analysere Gradient Descent algoritmen ud fra en kendt matematisk model, som jeg selv har generet data ud fra. Den matematiske model som jeg analyserer modellen ud fra er en lineær funktion af to variable. Målet er at minimere tabsfunktionen, da den repræsenterer hvor godt modellen passer til data. Før algoritmen analyseres ud fra tabsfunktionen, så sættes der fokus på hvilken effekt startværdier, iterationer og learningrate har for gradient descents evne til at minimere tabsfunktionen. Herefter vil fokus være på hvor hurtigt algoritmen minimere tabsfunktionen med en stigende grad af støj i datasættet. Tabsfunktionen bliver repræsenteret som et tre dimensionel landskab, for at vise grafisk hvordan gradient descent finder rundt i loss landskabet. \

Gradient descent bliver først analyseret ud fra startværdier, iterationer og learningrate for at etablere de bedst mulige forhold til at undersøge dens evne til at navigere i et loss-landskab. Heraf ved vi med større sikkerhed også at det ikke er andre parametre der spiller ind i en dårligere performet gradient descent.
For at opsummere bliver gradient descent algoritmen altså vurderet ud fra om den kovergerer/divergerer, om nøjagtighed ligger inden for *+/- x* ud fra den originale model og om den finder det globale minimum.

== Optimering med forskellige parametre af algoritmen
Til at starte med kigger vi på et datasæt med minimal støj, det gør vi fordi det ikke giver mening at lade gradient descent finde minimere noget som er på minimum.*uddyb* \
Den første og mest kritiske parameter er learningrate $alpha$. Det er netop denne som kan gøre optimeringen god eller ødelægge gradient descents mulighed for at finde minimum. Som nævnt tidligere. Alle gennemgange har en noise på 2, det giver en smule variation således at gradient descent kan arbejde, men giver stadig mulighed for at finde og se fejl. Som visualiseret i @alpha_0.2 er data lidt væk fra den originale, uden at have outliers og lignende.
#figure(
  image("/img/6.1/stoj2.png", width: 70%),
  caption: [Scatterplot af data ved $"støj" = 0.2$],
) <alpha_0.2>
\ Gradient descent starter ud med at bruge en $alpha = 0.01$ som gæt. Den matematiske model som gradient descent skal finde er: 
$ f(x,y) = 5x + 2y $ Se @loss_0.2 under for kvadratsum pr. iteration, altså loss funktionens udvikling ved $alpha = 0.01$:
#figure(
  image("/img/6.1/lf_alpha0.01.png", width: 70%),
  caption: [Scatterplot af data ved $alpha = 0.2$],
) <loss_0.2>
Her kan vi se at loss funktionen rammer et minimum. Gradient descent finder frem til en matematisk model der er:
$ f(x,y) = 4.91x + 2.13y $
Hvilket er indenfor den nøjagtighedsgrænse som er sat på $+ - 0.5$. Vi kan se på loss landskabet med de indtegnede skridt:
#figure(
  image("/img/6.1/ll_alpha0.01.png", width: 60%),
  caption: [Scatterplot af data],
) <loss_landskab_0.2>
Vi kan for det første se at der kun er et minima, så gradienten kommer altid til at stile efter det globale minima. For det andet, kan vi se at gradient descent rammer bunden, med pæne skridt, den "glider" altså ned ad bakken og overshooter ikke i processen. $alpha$ er dog ikke for høj, så der kommer ikke divergens hvoraf gradient descent slet ikke kan finde minimum. \
Sættes $alpha$ for højt, f.eks. $alpha = 0.00108$, tager gradient descent for store skridt og kan simpelthen ikke komme ned i bakken og ramme minimum. Jeg har lavet nye data ud fra samme matematiske model og lader gradient descent konvergere:
#figure(
  image("/img/lossland_0.00108.png", width: 60%),
  caption: [Scatterplot af data],
) <lossland_0.00108>

#figure(
  image("/img/loss_0.00108.png", width: 60%),
  caption: [Scatterplot af data],
) <loss_0.00108>
Gradient descent tager altså for lange skridt og kan ikke nå minimum. Det kan også ses på algoritmens estimerede vægtegæt: 
$ f(x,y) = -0.09x + -1.38y $
Hvilket er mere end 0.5 fra nøjagtigheden der stiles efter. Det kan også ses på @lossland_0.00108 at der er sket divergence, hvor algoritmen simpelthen bare går mellem to punkter uden mulighed for at ramme minimum.

Yderligere, hvis ikke gradient descent får nok iterationer til at nå at konvergere mod minimum, kan den heller ikke nå det, se FIGUR X. 
*loss + losslandskab, men det giver vel sig selv?*

Man kan se at gradient descent tager små skridt og bruger mange iterationer på at nå til minimum. Men den når minimum. Hvis vi sætter $alpha = 2$ så kan vi se at steppene bliver alt for høje og gradient descent overshooter.



- Undersøg hvordan algoritmens evne til at finde en optimal model påvirkes af forskellige startværdier, learning rates og antal iterationer. Learning rate er dog den der har mest direkte sammenhæng med matematikken.
FORVENTNING!!!

== Optimering uden støj
Hvis vi fjerner al støj i data, så bliver spørgsmålet egentlig bare om gradient decent kan se mønstret i dataen den får. Vi kan forvente at gradient descent rammer den præcise matematiske model vi har givet data:
Lader vi gradient descent gå mod minimum ser vi:

#figure(
  image("/img/ingen_støj_alpha_0.01.png", width: 60%),
  caption: [Losslandskab, støj=0],
) <llstoj_0>
#figure(
  image("/img/lstoj_0.png", width: 60%),
  caption: [Losslandskab, støj=0],
) <lstoj_0>
her kan vi altså se at gradient descent rammer minimum rigtig hurtigt og effektivt, og ender med parametre som er 0.1 tæt på den matematiske model:
$ f(x,y) = 4.99x + 1.99y $
Gradient descent finder altså minimum effektiv og nøjagtigt, præcis som forventet. Den finder altså de originale parametre. 

- hvor vigtig er koden, ift. hjælp med ai og helt selvlavet?
- Giver dette mening at gøre i analyse rækkefølge?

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
