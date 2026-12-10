= Data
For at teste min algoritme, valgte jeg at lave et program som kunne lave  data ud fra en given matematisk model. Dette gjorde det muligt at styre mængden af støj samt vide med sikkerhed hvor tæt på den originale funktion som gradient descent kommer. 
I datagenereringsprogrammet er det muligt at styre de forudsatte parametre, støj niveauet og antal datapunkter. Se koden i bilag 1.
Jeg starter med at generer inputdata, som derefter bliver forurenet med støjen. Til sidst plottes data i et scatterplot, sådan at forskellen mellem originale data og data med støj bliver synligt, se @alpha_0.2.
== Støj i data
Støjen i data laves vha. denne linje: \
`noise =  np.random.normal(0, noise_std, n)`
Her bestemmer jeg hvor meget støj, noise_std. Den styrer området i hvor meget støjdata må variere fra det originale. Det beslutter altså også hvor meget en outlier må ligge væk fra normalen.
