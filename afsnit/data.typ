= Data
For at teste gradient descent algoritmen, blev der lavet et program som kunne lave  data ud fra en given matematisk model, se bilag X. Ved selv at producere data var det muligt at kontrollere støjniveauet præcist og analysere effekten af stigende støj i datasættet. Ydermere gjorde det det muligt at se med sikkerhed hvor tæt på den originale model som gradient descent kommer. 
Hovedformålet var altså at generere og gemme data som kunnes bruges i gradient descent. Der blev brugt fire biblioteker; numPy som bliver brugt til at generere tilfældig data og støj ud fra bestemte paramtre og til at lave data til vektorer. Pandas til datastruktur således data bliver gemt i en CSV fil som gradient descent kan læse fra. Matplotlib bliver brugt til visualisering af data, se @stoj2. Sidst bliver pathlib brugt til at lave en uafhængig fil-sti. \
Programmet genererer inputdata til $x "og" y$ ved brug af: \

```python y = np.random.uniform(-5, 5, n) ``` \

Uniform giver en jævn fordeling i intervallet $[-5,5]$. Inputdata bliver brugt til at beregne den ideelle z-værdi: \
```python z_ideal = a*x+b*y ``` \
$a$ og $b$ er sat i starten af programmet til $a=2, b=5$ sammen med antal datapunkter $n$: \

```python a = 5 ``` \
```python b = 2 ``` \
```python n = 100 ``` \ 

Da variablene, ($x,y$) tidligere er blevet lavet som 1D-vektorer med numPy sker der en vektorisering i `z_ideal`. NumPy beregner alle z-værdier for $n$-datapunkter på en gang, i stedet for at lave et for-loop som beregner z-værdierne individuelt og tilføjer dem til en liste.

== Støj i data
Støjen i datasættet laves vha. disse to linjer: \

```python noise =  np.random.normal(0, NOISE, n) ``` \
```python z_data = z_ideal + noise ``` \

NOISE variablen ligger i en `config.py`-fil, se bilag X, for at gøre den fælles tilgænglig i både datagenering og gradient descent algoritmen. Støjen bliver generet ud fra en normalfordeling sådan at værdier tæt på middelværdien forekommer oftere end outliers. Dette efterligner hvad man kan forvente i generelle datasæt hvor der er et underliggende mønster, hvor det kan forventes at ekstreme værdier forekommer sjældent. `NOISE` angiver standardafvigelsen som styrer spredningen omkring middelværdien $0$. Jo højere `NOISE` bliver, jo større bliver sandsynligheden for markante afvigelser. Støjen lægges til den ideelle z-værdi med samme vektoriseringstilgang som `z_ideal`. 

== Eksport og visualisering

Pandas-biblioteket pakker data som en DataFrame med kolonnerne $x, y, z$ og gemmer dem derefter i en `data.csv`-fil vha.: \

```python .to_csv(Path(__file__).with_name("data.csv"), index=False) ``` \

Dette giver en relativ sti til scriptet så koden virker uanset hvor den køres fra. Til sidst, bruges visualisering med scatterplot til at verificere datageneringen med og uden støj, se @stoj2.