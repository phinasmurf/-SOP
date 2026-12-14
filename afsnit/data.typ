= Data
For at teste min algoritme, blev der lavet et program som kunne lave  data ud fra en given matematisk model. Ved selv at producere data var det muligt at kontrollere støjniveauet præcist og analysere effekten af stigende støj i datasættet. Ydermere gjorde det det muligt at se med sikkerhed hvor tæt på den originale model som gradient descent kommer på. 
Hovedformålet var altså at genere og gemme data som kunnes bruges i gradient descent. Der blev brugt fire biblioteker; numPy som blev brugt til at genere tilfældig data og støj ud fra bestemte paramtre samt til at lave data til vektorer. Pandas til datastruktur således data blev gemt i en CSV fil som gradient descent kunne læse fra. Matplotlib blev brugt til visualisering af data, se @stoj2. \
Programmet generer inputdata til $x "og" y$ ved brug af: \
`y = np.random.uniform(-5, 5, n)` \
Uniform giver en jævn fordeling i intervallet mellem $plus.minus 5$. Inputdata bliver brugt til at beregne den ideelle z-værdi: \
`z_ideal = a*x+b*y` \
Da variablene tidligere er blevet lavet som 1D-vektorer med numPy sker der en vektorisering her. NumPy beregner altså alle z-værdier for n-datapunkter på en gang, i stedet for at lave et for-loop som beregner z-værdierne individuelt og tilføjer dem til en liste.
Efter variablene har fået støj bliver de pakket vha. numPy som 2D-matrix på formen $(n, 2)$, som skal bruges af gradient descent: \
`X = np.column_stack((x, y))` \

Panda biblioteket pakker data som en Dataframe med kolonnerne $x, y, z$ og gemmer dem derefter i en data.csv fil vha.:
`.to_csv(Path(__file__).with_name("data.csv"), index=False)` \
Hvilket er en relativ sti til scriptet så koden virker uanset hvor den køres fra. Til sidst, bruges visualisering med scatterplot til at verificere datageringen med og uden støj, se @stoj2.

== Støj i data
Støjen i datasættet laves vha. disse to linjer: \
`noise =  np.random.normal(0, NOISE, n)` \
`z_data = z_ideal + noise` \
NOISE variablen ligger i en config.py fil, se bilag X, for at gøre den universel tilgænglig i både datagenering og gradient descent algoritmen. Støjen bliver generet ud fra en normalfordeling sådan at værdier tæt på middelværdien forekommer oftere end outliers. Dette efterligner hvad man kan forvente i generelle datasæt hvor der er et underliggende mønster, hvor det kan forventes at ekstreme værdier forekommer sjældent. Støjen ligger altså i et område omkring 0 hvoraf `NOISE` bestemmer hvor langt væk eventuelle outliers må ligge, i de n-datapunkter. Støjen lægges til den ideelle z-værdi med samme vektoriseringstilgang som `z_ideal`. 
