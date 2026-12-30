---
title: >-
  Cargar y explorar datos de la encuesta Casen 2022 en R, usando factor de
  expansión
author: Bastián Olea Herrera
date: '2024-11-10'
format: hugo-md
slug: []
categories:
  - Tutoriales
tags:
  - dplyr
  - Chile
  - datos
  - estadísticas
freeze: true
excerpt: >-
  Este tutorial ejemplifica tres formas de cargar y explorar los datos de la
  encuesta Casen 2022 en R, obteniendo resultados a nivel de país, región y
  comuna con dos formas de aplicar el factor de expansión.
---


Este post ejemplifica tres formas de cargar y explorar los datos de la encuesta Casen 2022, la [Encuesta de caracterización socioeconómica nacional](https://observatorio.ministeriodesarrollosocial.gob.cl/encuesta-casen-2022).

Veremos cómo obtener resultados de la Casen a nivel de país, región y comuna, usando dos formas de aplicar el factor de expansión. El factor de expansión es necesario de aplicar para transformar los resultados de la muestra de la encuesta a cifras que tienen representación a los distintos niveles de agrupación geográfica.

Para seguir las instrucciones, primero debes descargar los datos originales de la encuesta desde [este enlace](https://observatorio.ministeriodesarrollosocial.gob.cl/encuesta-casen-2022) (presionar *Bases de datos*) en formato Stata, junto con la base de datos complementaria de provincia y comuna. Crea un nuevo proyecto de RStudio, y dentro de la carpeta del proyecto ubica ambos archivos.

Los archivos necesarios son:

- *Base de datos Casen 2022 STATA*
- *Base de datos provincia y comuna Casen 2022 STATA*

Primero, cargamos los paquetes que usaremos a través de este tutorial:

``` r
library(haven) # carga datos formato Stata (.dta)
library(dplyr) # manipulación de datos
library(tidyr) # ordenamiento y limpieza de datos
library(srvyr) # análisis de encuestas complejas, entre otros
library(scales) # crear porcentajes a partir de proporciones
```

## Cargar datos de Casen

Cargar base de datos principal de la encuesta Casen, en formato Stata (`.dta`):

``` r
casen <- read_dta("casen_2022.dta")
```

Explorar los datos cargados:

``` r
casen |> select(1:20) |> glimpse()
```

    Rows: 202,231
    Columns: 20
    $ id_vivienda  <dbl> 1000901, 1000901, 1000901, 1000902, 1000902, 1000902, 100…
    $ folio        <dbl> 100090101, 100090101, 100090101, 100090201, 100090201, 10…
    $ id_persona   <dbl> 1, 2, 3, 1, 2, 3, 4, 1, 2, 3, 1, 2, 1, 1, 2, 3, 4, 1, 2, …
    $ region       <dbl+lbl> 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 1…
    $ region_geo   <dbl+lbl> 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 1…
    $ area         <dbl+lbl> 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2,…
    $ cod_upm      <dbl> 10009, 10009, 10009, 10009, 10009, 10009, 10009, 10009, 1…
    $ nse          <dbl+lbl> 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4,…
    $ estrato      <dbl> 1630324, 1630324, 1630324, 1630324, 1630324, 1630324, 163…
    $ hogar        <dbl> 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, …
    $ expr         <dbl> 43, 43, 44, 51, 51, 52, 51, 42, 42, 42, 38, 38, 33, 56, 5…
    $ expr_osig    <dbl> 54, NA, 122, NA, 131, NA, 44, 101, 47, NA, 81, 56, 43, 84…
    $ varstrat     <dbl> 751, 751, 751, 751, 751, 751, 751, 751, 751, 751, 751, 75…
    $ varunit      <dbl> 12041, 12041, 12041, 12041, 12041, 12041, 12041, 12041, 1…
    $ fecha_entrev <date> 2023-01-28, 2023-01-28, 2023-01-28, 2022-12-29, 2022-12-…
    $ p1           <dbl+lbl> 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,…
    $ p2           <dbl+lbl> 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2,…
    $ p3           <dbl+lbl> 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4,…
    $ p4           <dbl+lbl> 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4,…
    $ p9           <dbl> 3, 3, 3, 4, 4, 4, 4, 3, 3, 3, 2, 2, 1, 4, 4, 4, 4, 2, 2, …

Notamos que las columnas que corresponden a preguntas de la encuesta vienen en formato `<bls+lbl>`, un formato propio del paquete `{haven}`, que combina los valores numéricos de las variables con las etiquetas de sus categorías de respuesta.

Cargar la base de datos complementaria que contiene columnas de factor de expansión, comuna y provincia:

``` r
casen_comunas <- read_dta("casen_2022_provincia_comuna.dta")
```

Revisar contenidos del segundo archivo:

``` r
casen_comunas
```

    # A tibble: 202,231 × 6
           folio id_persona  expp  expc provincia     comuna        
           <dbl>      <dbl> <dbl> <dbl> <dbl+lbl>     <dbl+lbl>     
     1 100090101          1    51    52 163 [Punilla] 16303 [Ñiquén]
     2 100090101          2    50    53 163 [Punilla] 16303 [Ñiquén]
     3 100090101          3    51    52 163 [Punilla] 16303 [Ñiquén]
     4 100090201          1    51    52 163 [Punilla] 16303 [Ñiquén]
     5 100090201          2    50    52 163 [Punilla] 16303 [Ñiquén]
     6 100090201          3    51    52 163 [Punilla] 16303 [Ñiquén]
     7 100090201          4    51    52 163 [Punilla] 16303 [Ñiquén]
     8 100090301          1    51    52 163 [Punilla] 16303 [Ñiquén]
     9 100090301          2    51    52 163 [Punilla] 16303 [Ñiquén]
    10 100090301          3    51    52 163 [Punilla] 16303 [Ñiquén]
    # ℹ 202,221 more rows

Ahora que tenemos cargadas la base de datos principal de la encuesta, y la base secundaria que contiene las columnas sobre datos comunales, debemos unir ambas a partir de las variables que identifican las observaciones únicas de la encuesta: `folio` e `id_persona`.

``` r
casen_2 <- left_join(casen,
                     casen_comunas,
                     by = join_by(folio, id_persona))
```

Obtenemos un nuevo dataframe que contiene las columnas de ambas bases. Debemos confirmar que la unión se realizó correctamente, comparando que la cantidad de filas de la base resultante sea igual a la de la base original.[^1]

``` r
nrow(casen) == nrow(casen_2)
```

    [1] TRUE

## Obtener frecuencias y porcentajes de variables de la Casen

A modo de ejemplo, realizaremos tres formas distintas de obtener conteos de variables a partir de la encuesta: [sin aplicar factor de expansión](#conteo-sin-aplicar-factor-de-expansión), [usando factor de expansión con `uncount()`](#conteo-usando-factor-de-expansión) y [con diseño de encuestas complejas](#conteo-con-diseño-de-encuestas-complejas). Con esto nos referimos, por ejemplo, a obtener la cantidad de casos bajo cada nivel de pobreza económica, calcular la frecuencia de cada nivel educacional, etc.

### Conteo sin aplicar factor de expansión

Primero realizaremos un conteo básico de los casos de una variable, sin realizar ninguna consideración metodológica respecto al muestreo de la encuesta. Es decir, solamente contar las filas de la base de datos. Esto lo haremos a pesar de ser **incorrecto** porque es la forma más básica de realizar la operación, y también para poder compararlo más adelante a las formas correctas de contar los casos en la encuesta que Casen.

{{< aviso "No es metodológicamente apropiado realizar conteos de casos sobre una encuesta sin usar su factor de espansión ni tener en consideración su diseño de muestreo complejo. Esta explicación es sólo ilustrativa." >}}

Según la documentación de la encuesta, los resultados sin factor de expansión no son representativos de la población, y si llegan a incluirse en un documento deben señalar explícitamente que son resultados no ponderados.[^2] Más adelante veremos cómo aplicar el factor de expansión en [Conteo usando factor de expansión](#conteo-usando-factor-de-expansión).

Contar la frecuencia de una variable a nivel nacional, sin factor de expansión (inexacto):

``` r
casen_2 |> 
  count(pobreza) |> 
  mutate(p = round(n/sum(n), 2)) |> 
  mutate(porcentaje = percent(p))
```

    # A tibble: 4 × 4
      pobreza                       n     p porcentaje
      <dbl+lbl>                 <int> <dbl> <chr>     
    1  1 [Pobreza extrema]      19831  0.1  10%       
    2  2 [Pobreza no extrema]   27033  0.13 13%       
    3  3 [Fuera de la pobreza] 155247  0.77 77%       
    4 NA                          120  0    0%        

Contar la frecuencia de una variable a nivel regional, sin factor de expansión (inexacto):

``` r
casen_2 |> 
  group_by(region) |> 
  count(pobreza) |> 
  mutate(p = round(n/sum(n), 2)) |> 
  mutate(porcentaje = percent(p))
```

    # A tibble: 63 × 5
    # Groups:   region [16]
       region                    pobreza                      n     p porcentaje
       <dbl+lbl>                 <dbl+lbl>                <int> <dbl> <chr>     
     1 1 [Región de Tarapacá]     1 [Pobreza extrema]      1041  0.12 12%       
     2 1 [Región de Tarapacá]     2 [Pobreza no extrema]   1315  0.15 15%       
     3 1 [Región de Tarapacá]     3 [Fuera de la pobreza]  6331  0.73 73%       
     4 1 [Región de Tarapacá]    NA                           4  0    0%        
     5 2 [Región de Antofagasta]  1 [Pobreza extrema]       862  0.1  10%       
     6 2 [Región de Antofagasta]  2 [Pobreza no extrema]   1055  0.12 12%       
     7 2 [Región de Antofagasta]  3 [Fuera de la pobreza]  7110  0.79 79%       
     8 2 [Región de Antofagasta] NA                           2  0    0%        
     9 3 [Región de Atacama]      1 [Pobreza extrema]       921  0.1  10%       
    10 3 [Región de Atacama]      2 [Pobreza no extrema]   1139  0.13 13%       
    # ℹ 53 more rows

Contar la frecuencia de una variable a nivel comunal, sin factor de expansión (inexacto):

``` r
casen_2 |> 
  filter(region == 13) |> 
  select(-region) |> 
  group_by(comuna) |> 
  count(pobreza) |> 
  mutate(p = round(n/sum(n), 2)) |> 
  mutate(porcentaje = percent(p))
```

    # A tibble: 165 × 5
    # Groups:   comuna [52]
       comuna              pobreza                     n     p porcentaje
       <dbl+lbl>           <dbl+lbl>               <int> <dbl> <chr>     
     1 13101 [Santiago]    1 [Pobreza extrema]       118  0.07 7%        
     2 13101 [Santiago]    2 [Pobreza no extrema]    179  0.1  10%       
     3 13101 [Santiago]    3 [Fuera de la pobreza]  1496  0.83 83%       
     4 13102 [Cerrillos]   1 [Pobreza extrema]        35  0.09 9%        
     5 13102 [Cerrillos]   2 [Pobreza no extrema]     45  0.11 11%       
     6 13102 [Cerrillos]   3 [Fuera de la pobreza]   321  0.8  80%       
     7 13103 [Cerro Navia] 1 [Pobreza extrema]        35  0.06 6%        
     8 13103 [Cerro Navia] 2 [Pobreza no extrema]     59  0.11 11%       
     9 13103 [Cerro Navia] 3 [Fuera de la pobreza]   461  0.83 83%       
    10 13104 [Conchalí]    1 [Pobreza extrema]        59  0.11 11%       
    # ℹ 155 more rows

### Conteo usando factor de expansión

Para aplicar el factor de expansión a la base de datos, usamos las columnas `expr` y `expc`, que contienen el factor de expansión regional y comunal, respectivamente. En términos sencillos, esta cifra indica la cantidad de personas que debiese representar cada observación de la encuesta, si se pretende que la encuesta represente a la población real.

El factor regional (`expr`) es el que corresponde utilizar para obtener resultados a nivel nacional, por área (urbano y rural) y regional. El factor comunal (`expc`) viene en la base complementaria, y está pensado para quienes quieran producir sus propias estimaciones comunales.[^3]

{{< aviso "La Casen 2022 está diseñada para ser representativa a nivel nacional, nacional urbano, nacional rural y regional. Las comunas y las provincias no son dominios de representación de la encuesta, por lo que sus estimaciones no son representativas y pueden ser poco confiables. El Ministerio de Desarrollo Social y Familia no recomienda publicarlas; si se hace, hay que indicar explícitamente que no son representativas y evaluar su calidad (cantidad de casos y coeficiente de variación). Los ejemplos comunales de este tutorial son solo para fines didácticos." >}}

Estas indicaciones están en los documentos metodológicos de la encuesta.[^4]

Primero seleccionamos las columnas de la base que utilizaremos:

``` r
casen_3 <- casen_2 |> 
  select(region, comuna, 
         pobreza,
         starts_with("exp"))
```

Aplicaremos el factor de expansión usando la función `uncount()` del paquete `{tidyr}`, que básicamente multiplica las filas por el factor de expansión indicado en una variable. Por ejemplo,
si una fila de la base tiene un factor de expansión 53, entonces al aplicar `uncount()`, dicha fila se repetirá 53 veces.

Esto significa que nuestra base de datos aumentará considerablemente su tamaño, potencialmente alcanzando la cantidad de filas cercana a la población nacional. Esta puede ser una cantidad de datos demasiado grande para ciertos computadores, por lo que se recomienda primero filtrar por la región o comuna que se utilizará para el análisis.

``` r
casen_antofagasta <- casen_3 |> 
  filter(region == 2)
```

Realizar expansión de las filas de la base filtrada. Como vamos a obtener resultados regionales, usamos el factor de expansión regional (`expr`). Nótese la cantidad de observaciones que resulta de este procedimiento.

``` r
library(tidyr)

casen_antofagasta_exp <- casen_antofagasta |> 
  # aplicar factor de expansión regional
  uncount(expr)

casen_antofagasta_exp
```

    # A tibble: 710,921 × 6
       region                    comuna        pobreza         expr_osig  expp  expc
       <dbl+lbl>                 <dbl+lbl>     <dbl+lbl>           <dbl> <dbl> <dbl>
     1 2 [Región de Antofagasta] 2201 [Calama] 3 [Fuera de la…        81    68    69
     2 2 [Región de Antofagasta] 2201 [Calama] 3 [Fuera de la…        81    68    69
     3 2 [Región de Antofagasta] 2201 [Calama] 3 [Fuera de la…        81    68    69
     4 2 [Región de Antofagasta] 2201 [Calama] 3 [Fuera de la…        81    68    69
     5 2 [Región de Antofagasta] 2201 [Calama] 3 [Fuera de la…        81    68    69
     6 2 [Región de Antofagasta] 2201 [Calama] 3 [Fuera de la…        81    68    69
     7 2 [Región de Antofagasta] 2201 [Calama] 3 [Fuera de la…        81    68    69
     8 2 [Región de Antofagasta] 2201 [Calama] 3 [Fuera de la…        81    68    69
     9 2 [Región de Antofagasta] 2201 [Calama] 3 [Fuera de la…        81    68    69
    10 2 [Región de Antofagasta] 2201 [Calama] 3 [Fuera de la…        81    68    69
    # ℹ 710,911 more rows

Obtener frecuencia y porcentaje de una variable de la Casen, a nivel regional, aplicando factor de expansión:

``` r
casen_antofagasta_exp |> 
  # contar variable
  count(pobreza) |> 
  # calcular porcentaje
  mutate(p = n/sum(n)) |> 
  mutate(porcentaje = percent(p))
```

    # A tibble: 4 × 4
      pobreza                       n         p porcentaje
      <dbl+lbl>                 <int>     <dbl> <chr>     
    1  1 [Pobreza extrema]      61359 0.0863    8.6%      
    2  2 [Pobreza no extrema]   77516 0.109     10.9%     
    3  3 [Fuera de la pobreza] 571977 0.805     80.5%     
    4 NA                           69 0.0000971 0.0%      

Para obtener resultados a nivel comunal debemos expandir la base usando el factor de expansión comunal (`expc`) en vez del regional:[^5]

``` r
casen_antofagasta_comunas_exp <- casen_antofagasta |> 
  # aplicar factor de expansión comunal
  uncount(expc)
```

Obtener frecuencia y porcentaje de una variable de la Casen, a nivel comunal, aplicando factor de expansión comunal:

``` r
casen_antofagasta_comunas_exp |> 
  # agrupar por comuna
  group_by(region, comuna) |> 
  # contar variable
  count(pobreza) |> 
  # calcular porcentaje
  mutate(p = n/sum(n)) |> 
  mutate(porcentaje = percent(p))
```

    # A tibble: 26 × 6
    # Groups:   region, comuna [8]
       region                    comuna             pobreza      n      p porcentaje
       <dbl+lbl>                 <dbl+lbl>          <dbl+l>  <int>  <dbl> <chr>     
     1 2 [Región de Antofagasta] 2101 [Antofagasta] 1 [Pob…  36855 0.0840 8.4%      
     2 2 [Región de Antofagasta] 2101 [Antofagasta] 2 [Pob…  41941 0.0955 9.6%      
     3 2 [Región de Antofagasta] 2101 [Antofagasta] 3 [Fue… 360150 0.820  82.0%     
     4 2 [Región de Antofagasta] 2102 [Mejillones]  1 [Pob…    935 0.0603 6%        
     5 2 [Región de Antofagasta] 2102 [Mejillones]  2 [Pob…   3021 0.195  19%       
     6 2 [Región de Antofagasta] 2102 [Mejillones]  3 [Fue…  11543 0.745  74%       
     7 2 [Región de Antofagasta] 2103 [Sierra Gord… 1 [Pob…    104 0.0582 5.82%     
     8 2 [Región de Antofagasta] 2103 [Sierra Gord… 2 [Pob…    100 0.0559 5.59%     
     9 2 [Región de Antofagasta] 2103 [Sierra Gord… 3 [Fue…   1584 0.886  88.59%    
    10 2 [Región de Antofagasta] 2104 [Taltal]      1 [Pob…   1893 0.136  13.62%    
    # ℹ 16 more rows

Obtener frecuencia y porcentaje de una variable creada a partir de la Casen, aplicando factor de expansión. Para este ejemplo, crearemos una nueva variable que unifique los dos niveles de pobreza en uno solo, generando una variable económica *pobre/no pobre:*

``` r
casen_antofagasta_comunas_exp |> 
  # crear variable dicotómica
  mutate(pobreza_2 = ifelse(pobreza %in% c(1, 2), "pobre", "no pobre")) |> 
  # conteo
  group_by(region, comuna) |> 
  count(pobreza_2) |> 
  # calcular porcentaje
  group_by(region, comuna) |> 
  mutate(p = n/sum(n)) |> 
  mutate(porcentaje = percent(p)) |> 
  # filtrar
  filter(pobreza_2 == "pobre")
```

    # A tibble: 8 × 6
    # Groups:   region, comuna [8]
      region                    comuna             pobreza_2     n      p porcentaje
      <dbl+lbl>                 <dbl+lbl>          <chr>     <int>  <dbl> <chr>     
    1 2 [Región de Antofagasta] 2101 [Antofagasta] pobre     78796 0.180  18%       
    2 2 [Región de Antofagasta] 2102 [Mejillones]  pobre      3956 0.255  26%       
    3 2 [Región de Antofagasta] 2103 [Sierra Gord… pobre       204 0.114  11%       
    4 2 [Región de Antofagasta] 2104 [Taltal]      pobre      3886 0.280  28%       
    5 2 [Región de Antofagasta] 2201 [Calama]      pobre     40304 0.207  21%       
    6 2 [Región de Antofagasta] 2203 [San Pedro d… pobre      2780 0.256  26%       
    7 2 [Región de Antofagasta] 2301 [Tocopilla]   pobre     11227 0.397  40%       
    8 2 [Región de Antofagasta] 2302 [María Elena] pobre       459 0.0690 7%        

------------------------------------------------------------------------

### Conteo con diseño de encuestas complejas

Usando el paquete `{srvyr}` podemos crear un objeto de diseño de encuestas complejas, que utilice variables acerca del diseño y muestreo de la Casen para poder calcular correctamente los estadísticos que necesitemos, incluyendo la aplicación del factor de expansión.

Para esto, la Casen incluye en su base de datos dos variables especialmente creadas para estimar la varianza de sus resultados: `varstrat` y `varunit`.[^6]

{{< definicion "Pseudo-estratos y pseudo-conglomerados" "`varstrat` (pseudo-estratos de varianza) agrupa los estratos de la muestra para que cada uno contenga al menos dos conglomerados, y `varunit` (pseudo-conglomerados) reagrupa los conglomerados donde se lograron entrevistas, para estabilizar las estimaciones de varianza. Son las variables que se usan en las estimaciones oficiales de la encuesta." >}}

Establecer el diseño de encuestas complejas para la Casen, usando el factor de expansión regional, tal como lo indica el manual de la encuesta:[^7]

``` r
casen_diseño_regional <- casen_2 |> 
  as_survey_design(ids = varunit, 
                   strata = varstrat, 
                   weights = expr)
```

Para los resultados comunales, creamos un segundo diseño idéntico, pero que utiliza el factor de expansión comunal. La documentación no especifica un diseño particular para las estimaciones comunales, por lo que aquí mantenemos las mismas variables de estratos y conglomerados:

``` r
casen_diseño_comunal <- casen_2 |> 
  as_survey_design(ids = varunit, 
                   strata = varstrat, 
                   weights = expc)
```

Luego, podemos utilizar este diseño para calcular frecuencias y porcentajes, entre otros, de la forma metodológicamente correcta.

Calcular frecuencia y porcentaje de una variable a nivel país, usando diseño de encuestas complejas, con factor de expansión:

``` r
casen_diseño_regional |> 
  group_by(pobreza) |> 
  summarize(n = survey_total(),
            p = survey_mean()) |> 
  # select(pobreza, n, p) |> 
  mutate(porcentaje = percent(p, accuracy = 0.01))
```

    # A tibble: 4 × 6
      pobreza                         n    n_se        p      p_se porcentaje
      <dbl+lbl>                   <dbl>   <dbl>    <dbl>     <dbl> <chr>     
    1  1 [Pobreza extrema]      1683730  30999. 0.0847   0.00150   8.47%     
    2  2 [Pobreza no extrema]   2386965  40308. 0.120    0.00190   12.01%    
    3  3 [Fuera de la pobreza] 15793963 117554. 0.795    0.00237   79.45%    
    4 NA                          13915   1543. 0.000700 0.0000776 0.07%     

Notamos que éste método de calcular los estadísticos también nos ofrece los errores estándar de los conteos y los porcentajes.

Calcular frecuencia y porcentaje de una variable a nivel regional, usando diseño de encuestas complejas, con factor de expansión:

``` r
casen_diseño_regional |> 
  filter(region == 2) |> 
  group_by(pobreza) |> 
  summarize(n = survey_total(),
            p = survey_mean()) |> 
  select(pobreza, n, p) |> 
  mutate(porcentaje = percent(p, accuracy = 0.01))
```

    # A tibble: 4 × 4
      pobreza                       n         p porcentaje
      <dbl+lbl>                 <dbl>     <dbl> <chr>     
    1  1 [Pobreza extrema]      61359 0.0863    8.63%     
    2  2 [Pobreza no extrema]   77516 0.109     10.90%    
    3  3 [Fuera de la pobreza] 571977 0.805     80.46%    
    4 NA                           69 0.0000971 0.01%     

Calcular frecuencia y porcentaje de una variable a nivel comunal, usando diseño de encuestas complejas, con factor de expansión comunal (recordando que estos resultados no son representativos a nivel comunal):

``` r
casen_diseño_comunal |> 
  filter(region == 13) |> 
  group_by(comuna, pobreza) |> 
  summarize(n = survey_total(),
            p = survey_mean()) |> 
  select(pobreza, n, p) |> 
  mutate(porcentaje = percent(p, accuracy = 0.01)) |> 
  print(n = 15)
```

    Adding missing grouping variables: `comuna`

    # A tibble: 165 × 5
    # Groups:   comuna [52]
       comuna              pobreza                      n      p porcentaje
       <dbl+lbl>           <dbl+lbl>                <dbl>  <dbl> <chr>     
     1 13101 [Santiago]    1 [Pobreza extrema]      35290 0.0665 6.65%     
     2 13101 [Santiago]    2 [Pobreza no extrema]   49498 0.0933 9.33%     
     3 13101 [Santiago]    3 [Fuera de la pobreza] 445740 0.840  84.02%    
     4 13102 [Cerrillos]   1 [Pobreza extrema]       7761 0.0863 8.63%     
     5 13102 [Cerrillos]   2 [Pobreza no extrema]    9614 0.107  10.69%    
     6 13102 [Cerrillos]   3 [Fuera de la pobreza]  72535 0.807  80.68%    
     7 13103 [Cerro Navia] 1 [Pobreza extrema]       8861 0.0628 6.28%     
     8 13103 [Cerro Navia] 2 [Pobreza no extrema]   14839 0.105  10.51%    
     9 13103 [Cerro Navia] 3 [Fuera de la pobreza] 117423 0.832  83.21%    
    10 13104 [Conchalí]    1 [Pobreza extrema]      14527 0.105  10.51%    
    11 13104 [Conchalí]    2 [Pobreza no extrema]   27186 0.197  19.67%    
    12 13104 [Conchalí]    3 [Fuera de la pobreza]  96519 0.698  69.82%    
    13 13105 [El Bosque]   1 [Pobreza extrema]      17880 0.105  10.46%    
    14 13105 [El Bosque]   2 [Pobreza no extrema]   26351 0.154  15.42%    
    15 13105 [El Bosque]   3 [Fuera de la pobreza] 126657 0.741  74.12%    
    # ℹ 150 more rows

Repetimos el ejemplo anterior, pero creando una variable dicotómica de pobreza para agrupar los dos niveles de pobreza:

``` r
casen_diseño_comunal |> 
  filter(region == 13) |> 
  # crear variable dicotómica
  mutate(pobreza_2 = ifelse(pobreza %in% c(1, 2), "pobre", "no pobre")) |> 
  # calcular
  group_by(comuna, pobreza_2) |> 
  summarize(n = survey_total(),
            p = survey_mean()) |> 
  select(pobreza_2, comuna, n, p) |>
  mutate(porcentaje = percent(p, accuracy = 0.01)) |> 
  filter(pobreza_2 == "pobre") |> 
  print(n = 15)
```

    # A tibble: 52 × 5
    # Groups:   comuna [52]
       pobreza_2 comuna                       n      p porcentaje
       <chr>     <dbl+lbl>                <dbl>  <dbl> <chr>     
     1 pobre     13101 [Santiago]         84788 0.160  15.98%    
     2 pobre     13102 [Cerrillos]        17375 0.193  19.32%    
     3 pobre     13103 [Cerro Navia]      23700 0.168  16.79%    
     4 pobre     13104 [Conchalí]         41713 0.302  30.18%    
     5 pobre     13105 [El Bosque]        44231 0.259  25.88%    
     6 pobre     13106 [Estación Central] 36185 0.166  16.56%    
     7 pobre     13107 [Huechuraba]       20023 0.172  17.20%    
     8 pobre     13108 [Independencia]    32076 0.213  21.27%    
     9 pobre     13109 [La Cisterna]      20018 0.198  19.76%    
    10 pobre     13110 [La Florida]       57964 0.143  14.26%    
    11 pobre     13111 [La Granja]        34882 0.289  28.88%    
    12 pobre     13112 [La Pintana]       63001 0.333  33.29%    
    13 pobre     13113 [La Reina]          5954 0.0596 5.96%     
    14 pobre     13114 [Las Condes]        9010 0.0265 2.65%     
    15 pobre     13115 [Lo Barnechea]      9072 0.0703 7.03%     
    # ℹ 37 more rows

Realizar conteos obteniendo intervalos de confianza, el coeficiente de variación (`cv`) y la cantidad de casos de la muestra sin expandir (`unweighted(n())`). Estos dos últimos sirven para evaluar la calidad de las estimaciones comunales: el Ministerio de Desarrollo Social y Familia sugiere que cada celda tenga al menos 50 casos muestrales, y el INE considera confiables las estimaciones con un coeficiente de variación igual o inferior a 15%.[^8]

``` r
casen_diseño_comunal |> 
  filter(region == 2) |> 
  group_by(region, comuna, pobreza) |> 
  summarize(n = survey_total(),
            p = survey_mean(vartype = c("se", "ci", "cv")),
            casos = unweighted(n()))
```

    # A tibble: 26 × 11
    # Groups:   region, comuna [8]
       region        comuna     pobreza      n   n_se      p    p_se    p_low  p_upp
       <dbl+lbl>     <dbl+lbl>  <dbl+l>  <dbl>  <dbl>  <dbl>   <dbl>    <dbl>  <dbl>
     1 2 [Región de… 2101 [Ant… 1 [Pob…  36855 3.73e3 0.0840 0.00798  0.0683  0.0996
     2 2 [Región de… 2101 [Ant… 2 [Pob…  41941 4.74e3 0.0955 0.0102   0.0754  0.116 
     3 2 [Región de… 2101 [Ant… 3 [Fue… 360150 1.10e4 0.820  0.0138   0.793   0.848 
     4 2 [Región de… 2102 [Mej… 1 [Pob…    935 3.82e2 0.0603 0.0275   0.00632 0.114 
     5 2 [Región de… 2102 [Mej… 2 [Pob…   3021 1.52e3 0.195  0.0680   0.0614  0.328 
     6 2 [Región de… 2102 [Mej… 3 [Fue…  11543 1.39e3 0.745  0.0497   0.647   0.842 
     7 2 [Región de… 2103 [Sie… 1 [Pob…    104 7.00e1 0.0582 0.0392  -0.0189  0.135 
     8 2 [Región de… 2103 [Sie… 2 [Pob…    100 6.41e1 0.0559 0.0370  -0.0167  0.129 
     9 2 [Región de… 2103 [Sie… 3 [Fue…   1584 2.90e2 0.886  0.0707   0.747   1.02  
    10 2 [Región de… 2104 [Tal… 1 [Pob…   1893 9.96e2 0.136  0.0543   0.0295  0.243 
    # ℹ 16 more rows
    # ℹ 2 more variables: p_cv <dbl>, casos <int>

Repetir el ejemplo, pero utilizando otra variable:

``` r
casen_diseño_comunal |> 
  filter(region == 2) |> 
  group_by(region, comuna, v4) |> 
  summarize(n = survey_total(),
            p = survey_mean(vartype = c("se", "ci", "cv")),
            casos = unweighted(n()))
```

    # A tibble: 43 × 11
    # Groups:   region, comuna [8]
       region      comuna     v4           n   n_se       p    p_se    p_low   p_upp
       <dbl+lbl>   <dbl+lbl>  <dbl+l>  <dbl>  <dbl>   <dbl>   <dbl>    <dbl>   <dbl>
     1 2 [Región … 2101 [Ant… 1 [1. …  76458  5467. 0.174   1.18e-2  1.51e-1 0.197  
     2 2 [Región … 2101 [Ant… 2 [2. … 329105 11106. 0.750   1.35e-2  7.23e-1 0.776  
     3 2 [Región … 2101 [Ant… 3 [3. …   3340  1066. 0.00761 2.44e-3  2.82e-3 0.0124 
     4 2 [Región … 2101 [Ant… 4 [4. …  11945  2364. 0.0272  5.35e-3  1.67e-2 0.0377 
     5 2 [Región … 2101 [Ant… 5 [5. …  17370  2842. 0.0396  6.34e-3  2.71e-2 0.0520 
     6 2 [Región … 2101 [Ant… 6 [6. …    728   401. 0.00166 9.18e-4 -1.45e-4 0.00346
     7 2 [Región … 2102 [Mej… 1 [1. …   1272   980. 0.0821  6.57e-2 -4.71e-2 0.211  
     8 2 [Región … 2102 [Mej… 2 [2. …  13516  3086. 0.872   8.92e-2  6.97e-1 1.05   
     9 2 [Región … 2102 [Mej… 5 [5. …    648   409. 0.0418  2.75e-2 -1.23e-2 0.0959 
    10 2 [Región … 2102 [Mej… 6 [6. …     63    63  0.00406 4.21e-3 -4.20e-3 0.0123 
    # ℹ 33 more rows
    # ℹ 2 more variables: p_cv <dbl>, casos <int>

------------------------------------------------------------------------

## Comparación de resultados

Luego de haber visto tres métodos para calcular frecuencias y porcentajes desde la encuesta, dos de los cuales utilizan factor de expansión, para cerrar compararemos sus resultados usando la región de Valparaíso y el factor de expansión regional: el [conteo sin expansión](#conteo-sin-aplicar-factor-de-expansión), el [conteo con `uncount()`](#conteo-usando-factor-de-expansión) y el [diseño de encuestas complejas](#conteo-con-diseño-de-encuestas-complejas).

**Conteo simple, sin expansión:**

``` r
casen_2 |> 
  filter(region == 5) |> 
  count(pobreza) |> 
  mutate(p = round(n/sum(n), 4)) |> 
  mutate(porcentaje = percent(p))
```

    # A tibble: 4 × 4
      pobreza                      n      p porcentaje
      <dbl+lbl>                <int>  <dbl> <chr>     
    1  1 [Pobreza extrema]      1819 0.0885 8.8%      
    2  2 [Pobreza no extrema]   2629 0.128  12.8%     
    3  3 [Fuera de la pobreza] 16098 0.783  78.3%     
    4 NA                           6 0.0003 0.0%      

**Conteo y porcentaje con factor de expansión:**

``` r
casen_2 |> 
  filter(region == 5) |> 
  uncount(expr) |> 
  count(pobreza) |> 
  mutate(p = round(n/sum(n), 4)) |> 
  mutate(porcentaje = percent(p, accuracy = 0.001))
```

    # A tibble: 4 × 4
      pobreza                        n      p porcentaje
      <dbl+lbl>                  <int>  <dbl> <chr>     
    1  1 [Pobreza extrema]      172003 0.0859 8.590%    
    2  2 [Pobreza no extrema]   247060 0.124  12.350%   
    3  3 [Fuera de la pobreza] 1581719 0.790  79.040%   
    4 NA                           495 0.0002 0.020%    

**Conteo y porcentaje con factor de expansión y diseño de encuesta compleja:**

``` r
casen_diseño_regional |> 
  filter(region == 5) |> 
  group_by(pobreza) |> 
  summarize(n = survey_total(),
            p = survey_mean()) |> 
  select(pobreza, n, p) |> 
  mutate(porcentaje = percent(p, accuracy = 0.001))
```

    # A tibble: 4 × 4
      pobreza                        n        p porcentaje
      <dbl+lbl>                  <dbl>    <dbl> <chr>     
    1  1 [Pobreza extrema]      172003 0.0859   8.595%    
    2  2 [Pobreza no extrema]   247060 0.123    12.345%   
    3  3 [Fuera de la pobreza] 1581719 0.790    79.035%   
    4 NA                           495 0.000247 0.025%    

Los resultados de los tres métodos difieren, especialmente los del primer método con los del segundo y tercero. El segundo y tercer método solo difieren en sus decimales, pues el diseño de encuesta compleja no cambia las estimaciones de frecuencias y porcentajes, sino el cálculo de su varianza (errores estándar e intervalos de confianza). Aún así, es importante comparar ambos y tomar la decisión apropiada antes de realizar el análisis:

1.  El primer método *no debe usarse,* pues no aplica la metodología de la encuesta: sus resultados no son representativos de la población, y si se presentan deben indicar explícitamente que son resultados sin ponderar.[^9]
2.  El segundo método, usando `tidyr::uncount()`, si bien puede parecer más conveniente de aplicar, tiene un peor desempeño, y consume una *muy alta* cantidad de memoria para calcular resultados a nivel nacional, o incluso regiones o comunas de gran población. En computadores con menos de 24 GB de memoria, probablemente no pueda ser posible calcular estadísticos a nivel nacional sin realizar pasos intermediarios para disminuir el consumo de memoria (como separar el cálculo por regiones y luego realizar las sumas entre ellas). Además, solo entrega frecuencias y porcentajes, sin errores estándar ni intervalos de confianza.
3.  Entre los tres métodos, el más adecuado es el tercero, usando el paquete `{srvyr}`. Además de entregar los resultados con mayor eficiencia y velocidad, incorpora la estructura del muestreo de la encuesta (`varstrat` y `varunit`), por lo que calcula correctamente los errores estándar, intervalos de confianza y coeficientes de variación. Ignorar el diseño muestral subestima las varianzas, lo que puede llevar a concluir que existen diferencias significativas donde no las hay.[^10]

[^1]: *Nota uso bases de datos Casen 2022*, sección 3 «Cruce entre ambas bases de datos», pp. 3-4: la llave de cruce son las variables `folio` (identificación del hogar) e `id_persona` (identificación de la persona en el hogar).

[^2]: *Manual para la investigación Casen 2022*, sección 4.2 «Expansión de los datos muestrales y representatividad de la encuesta», p. 20; y *Nota uso bases de datos Casen 2022*, sección 2, p. 2.

[^3]: *Manual para la investigación Casen 2022*, sección 4.2, pp. 19-20, donde se describen el factor regional (`expr`) y el factor comunal (`expc`), este último incluido en la base auxiliar de provincia y comuna. Ver también *Nota uso bases de datos Casen 2022*, sección 2, p. 2.

[^4]: *Manual para la investigación Casen 2022*, sección 4.2, Tabla 1 «Uso de factores de expansión en Casen 2022», p. 21; y *Nota uso bases de datos Casen 2022*, sección 2, pp. 1-3 y Tabla 01, p. 3.

[^5]: *Manual para la investigación Casen 2022*, Anexo 5 «Preguntas frecuentes», p. 183: «todas las estimaciones realizadas a nivel comunal deben considerar siempre el uso del factor de expansión comunal (expc)».

[^6]: *Manual para la investigación Casen 2022*, Anexo 1 «Estimación de parámetros a partir de muestras complejas», p. 167; y *Informe Diseño Muestral Casen 2022*, sección VIII.4 «Creación de pseudo-estratos (varstrat)» y «Creación de pseudo-conglomerados (varunit)», pp. 120-121.

[^7]: *Manual para la investigación Casen 2022*, sección 4.1 «Paso 1: Diseño de muestras complejas», p. 18, que indica para `{srvyr}`: `as_survey_design(ids = varunit, strata = varstrat, weights = expr)`. El *Informe Diseño Muestral Casen 2022*, p. 124, señala que las estimaciones oficiales de pobreza y sus márgenes de error se calculan con `varstrat`, `varunit` y `expr`.

[^8]: *Manual para la investigación Casen 2022*, Anexo 5 «Preguntas frecuentes», p. 183, que además indica que no se publican datos comunales obtenidos de estimaciones directas de la encuesta. Los criterios de precisión se describen en la sección 4.6 «Paso 6: Evaluación de la calidad y precisión de las estimaciones», pp. 25-26.

[^9]: *Manual para la investigación Casen 2022*, sección 4.2, p. 20; y *Nota uso bases de datos Casen 2022*, sección 2, p. 2.

[^10]: *Manual para la investigación Casen 2022*, sección 4.1, p. 18: no considerar el diseño muestral produce «varianzas subestimadas».
