---
title: Cargar y explorar datos de la encuesta Casen 2024 en R
subtitle: Análisis de datos de encuestas de diseño complejo y con factor de expansión
author: Bastián Olea Herrera
date: '2026-12-30'
slug: []
categories: 
  - Tutoriales
tags:
  - dplyr
  - Chile
  - datos
  - estadísticas
draft: false
freeze: true
format:
  hugo-md:
    output-file: index
    output-ext: md
execute:
  message: false
  warning: false
excerpt: "Tutorial para cargar los datos de la encuesta Casen 2024 en R y obtener conteos de personas y porcentajes a nivel nacional, regional y comunal, usando el diseño de encuestas complejas que indica la metodología de la encuesta. Calculamos pobreza multidimensional y acceso al agua, con sus errores estándar, intervalos de confianza y coeficientes de variación."
links:
  - icon: file-download
    icon_pack: fas
    name: Casen 2024
    url: https://observatorio.ministeriodesarrollosocial.gob.cl/encuesta-casen-2024
---

{{< aviso "Publicación en desarrolo y pendiente de revisión" >}}

La [Encuesta de caracterización socioeconómica nacional (Casen)](https://observatorio.ministeriodesarrollosocial.gob.cl/encuesta-casen-2024) es la principal fuente de datos sobre pobreza y condiciones de vida de los hogares en Chile. En este tutorial veremos cómo cargar los datos de la Casen 2024 en R y cómo obtener **conteos de personas y porcentajes** de la forma que indica la metodología de la encuesta: aplicando el factor de expansión por medio de un diseño de encuestas complejas.

Usaremos dos ejemplos: la pobreza multidimensional y la forma en que las personas obtienen el agua en sus viviendas. Para ambos calcularemos resultados a nivel nacional y regional, evaluaremos qué tan confiables son las cifras, y al final veremos cómo obtener resultados comunales.

Para seguir el tutorial, descarga los datos de la encuesta desde [el sitio de la Casen 2024](https://observatorio.ministeriodesarrollosocial.gob.cl/encuesta-casen-2024) (sección _Bases de datos_) en formato R, y guárdalos en la carpeta de tu [proyecto de RStudio](/blog/r_introduccion/proyectos/). Los archivos son:

- `casen_2024.RData`: base de datos principal
- `casen_2024_provincia_comuna.RData`: base complementaria de provincia y comuna

Cargamos los paquetes que usaremos:


``` r
library(dplyr) # manipulación de datos
library(srvyr) # análisis de encuestas complejas
library(haven) # etiquetas de las variables
library(scales) # formato de porcentajes
library(territorial) # nombres y orden de regiones
```

El paquete `{srvyr}` nos permite analizar encuestas con las mismas funciones de `{dplyr}` que usamos siempre, como `group_by()` y `summarize()`. El paquete [`{territorial}`](/blog/territorial/) lo usaremos al final de cada cálculo para ponerle nombres a las regiones y ordenarlas de norte a sur.


## Cargar datos

Los datos vienen en formato `.RData`, así que los cargamos con `load()`. Esta función crea en nuestro entorno un objeto llamado `casen_2024`.


``` r
load("casen_2024.RData")

dim(casen_2024)
```

```
## [1] 218367    877
```

La base tiene una fila por cada persona encuestada, y más de 800 columnas. Para trabajar con mayor comodidad, seleccionamos solamente las columnas que vamos a necesitar: las que identifican a cada persona, las de región y área, las del diseño muestral, y las dos variables que queremos analizar.


``` r
casen <- casen_2024 |> 
  select(folio, id_persona, nucleo, # identificación
         region, area, # territorio
         expr, varstrat, varunit, # diseño muestral
         pobreza_multi, # pobreza multidimensional
         v21) # obtención del agua

casen
```

```
## # A tibble: 218,367 × 10
##        folio id_persona nucleo region             area     expr varstrat varunit
##        <dbl>      <dbl>  <dbl> <dbl+lbl>          <dbl+l> <dbl>    <dbl>   <dbl>
##  1 100020301          1      1 13 [Región Metrop… 1 [Urb…   264  1312712  1.31e8
##  2 100020301          2      1 13 [Región Metrop… 1 [Urb…   264  1312712  1.31e8
##  3 100020401          1      1 13 [Región Metrop… 1 [Urb…   295  1312712  1.31e8
##  4 100020401          2      1 13 [Región Metrop… 1 [Urb…   295  1312712  1.31e8
##  5 100020401          3      1 13 [Región Metrop… 1 [Urb…   295  1312712  1.31e8
##  6 100020401          4      1 13 [Región Metrop… 1 [Urb…   295  1312712  1.31e8
##  7 100020501          1      1 13 [Región Metrop… 1 [Urb…   373  1312712  1.31e8
##  8 100020801          1      1 13 [Región Metrop… 1 [Urb…   266  1312712  1.31e8
##  9 100020801          2      1 13 [Región Metrop… 1 [Urb…   266  1312712  1.31e8
## 10 100020801          3      1 13 [Región Metrop… 1 [Urb…   266  1312712  1.31e8
## # ℹ 218,357 more rows
## # ℹ 2 more variables: pobreza_multi <dbl+lbl>, v21 <dbl+lbl>
```

Las columnas en formato `<dbl+lbl>` son columnas con etiquetas: contienen el código numérico de cada respuesta junto al texto de su categoría. Más adelante usaremos la función `as_factor()` de `{haven}` para convertir los códigos a sus etiquetas.


## Diseño de encuestas complejas

La Casen se aplica a una muestra de hogares, por lo que cada fila de la base representa a muchas personas más. Además, la muestra tiene un diseño probabilístico, estratificado y bietápico:[^diseno-muestral] primero se seleccionan grupos de viviendas dentro de distintos estratos, y luego viviendas dentro de esos grupos.

{{< definicion "Factor de expansión" "Cifra que indica la cantidad de personas de la población a las que representa cada persona encuestada. En la Casen 2024, el factor de expansión regional es la variable `expr`, y es el que se usa para obtener resultados representativos a nivel nacional, por área urbana o rural, y regional." >}}

{{< definicion "Diseño muestral complejo" "Forma de seleccionar la muestra de una encuesta en más de una etapa y dentro de estratos, en vez de sortear personas al azar entre toda la población. Las personas de un mismo grupo de viviendas se parecen entre sí, por lo que el cálculo del error de las estimaciones tiene que considerar a qué estrato y a qué grupo pertenece cada caso." >}}

Esto implica dos cosas. Los resultados que se obtengan sin aplicar el factor de expansión no son representativos de la población,[^sin-expansion] y si no se considera el diseño de la muestra, los errores de las estimaciones salen más pequeños de lo que realmente son, lo que puede llevar a encontrar diferencias que en realidad no son estadísticamente significativas.[^varianza-subestimada]

Para declarar el diseño se necesitan tres variables, que vienen en la base de datos: el factor de expansión (`expr`), los estratos (`varstrat`) y los conglomerados (`varunit`).[^tres-variables]

{{< definicion "Pseudo-estratos y pseudo-conglomerados" "`varstrat` (pseudo-estratos) agrupa los estratos de la muestra para que cada uno contenga al menos dos conglomerados, y `varunit` (pseudo-conglomerados) reagrupa los conglomerados donde se lograron entrevistas, para que las estimaciones de varianza sean más estables. La Casen 2024 tiene 756 pseudo-estratos y 12.512 pseudo-conglomerados, y son las variables que se usan en las estimaciones oficiales de la encuesta." >}}

Creamos el diseño con la función `as_survey_design()`, con los mismos argumentos que indica el manual de la encuesta:[^diseno]


``` r
casen_diseño <- casen |> 
  as_survey_design(ids = varunit, 
                   strata = varstrat, 
                   weights = expr)
```

El objeto `casen_diseño` contiene los mismos datos, pero ahora R sabe cómo fue construida la muestra.[^varstrat] Todos los cálculos los haremos sobre este objeto.


## Pobreza multidimensional

Nuestro primer ejemplo es la variable `pobreza_multi`, que indica si cada persona vive en un hogar en situación de pobreza multidimensional.

{{< definicion "Pobreza multidimensional" "Medida de pobreza que, en vez de mirar los ingresos, identifica carencias de los hogares en cinco dimensiones: educación, salud, trabajo y seguridad social, vivienda y entorno, y redes y cohesión social. Cada dimensión pesa 20% y tiene cuatro indicadores de 5% cada uno. Desde la Casen 2024, un hogar está en pobreza multidimensional si la suma de sus carencias es mayor a 20%." >}}

Esta definición corresponde a la metodología actualizada que se estrena en la Casen 2024.[^pobreza-multi]

### Conteo y porcentaje a nivel nacional

Para calcular, agrupamos el diseño por la variable que nos interesa y usamos dos funciones dentro de `summarize()`: la función `survey_total()` estima la **cantidad de personas** en cada categoría, y la función `survey_mean()` estima la **proporción** de personas en cada categoría.


``` r
pobreza_nacional <- casen_diseño |> 
  # excluir casos sin información de pobreza
  filter(!is.na(pobreza_multi)) |> 
  group_by(pobreza_multi) |> 
  summarize(n = survey_total(),
            p = survey_mean())

pobreza_nacional
```

```
## # A tibble: 2 × 5
##   pobreza_multi                                      n   n_se     p    p_se
##   <dbl+lbl>                                      <dbl>  <dbl> <dbl>   <dbl>
## 1 0 [Hogar fuera de pobreza multidimensional] 16165763 88350. 0.823 0.00261
## 2 1 [Hogar en pobreza multidimensional]        3472261 57674. 0.177 0.00261
```

Obtenemos cuatro columnas de resultados: `n` es la cantidad estimada de personas, `p` es la proporción, y `n_se` y `p_se` son los errores estándar de cada estimación, que veremos en [la sección de precisión](#precisión-de-las-estimaciones).

{{< definicion "Error estándar (`_se`)" "Indica cuánto podría variar la estimación si se hubiera encuestado a otra muestra con el mismo diseño. Mientras más pequeño, más precisa es la cifra. Se expresa en la misma unidad que la estimación: personas para `n`, proporción para `p`." >}}

Antes de calcular, filtramos los casos que **no tienen información** de pobreza multidimensional. Hacemos el **filtro sobre el diseño**, y no sobre los datos antes de crear el diseño, para que `{srvyr}` siga considerando la estructura completa de la muestra al calcular los errores. Estos casos sin información representan al 2,5% de la población, y el manual recomienda informar cuando se excluyen casos de una estimación.[^faltantes]

Para que el resultado sea más fácil de leer, convertimos los códigos de la variable a sus etiquetas con `as_factor()`, y la proporción a porcentaje con `percent()`:


``` r
pobreza_nacional |> 
  mutate(situacion_pobreza = as_factor(pobreza_multi)) |> 
  mutate(porcentaje = percent(p, accuracy = 0.1, decimal.mark = ",")) |> 
  select(situacion_pobreza, n, porcentaje)
```

```
## # A tibble: 2 × 3
##   situacion_pobreza                              n porcentaje
##   <fct>                                      <dbl> <chr>     
## 1 Hogar fuera de pobreza multidimensional 16165763 82,3%     
## 2 Hogar en pobreza multidimensional        3472261 17,7%
```

{{< cuadro "En Chile, un 17,7% de la población vive en hogares en situación de pobreza multidimensional, de acuerdo a al encuesta Casen 2024." >}}

### Conteo y porcentaje a nivel regional

Para obtener resultados por región, agregamos `region` como primera variable de agrupación. Con dos variables en `group_by()`, la función `survey_mean()` calcula la proporción de la última variable _dentro_ de las anteriores; es decir, el porcentaje de personas en situación de pobreza dentro de cada región.


``` r
pobreza_regional <- casen_diseño |> 
  filter(!is.na(pobreza_multi)) |> 
  group_by(region, pobreza_multi) |> 
  summarize(n = survey_total(),
            p = survey_mean()) |> 
  ungroup()
```

Luego limpiamos el resultado: convertimos la variable a sus etiquetas, y [usando el paquete `{territorial}`](https://bastianolea.github.io/territorial/articles/territorial.html) agregamos los nombres de las regiones y las ordenamos geográficamente.


``` r
pobreza_regional_2 <- pobreza_regional |> 
  # etiquetas de la variable
  mutate(situacion_pobreza = as_factor(pobreza_multi)) |> 
  # nombres de regiones
  mutate(codigo_region = as.numeric(region)) |> 
  mutate(nombre_region = as_nombre_region(codigo_region)) |> 
  # ordenar de norte a sur
  ordenar_regiones() |> 
  relocate(ends_with("region"), .before = 1) |> 
  select(-region)

pobreza_regional_2 |> 
  filter(pobreza_multi == 1) |> 
  mutate(porcentaje = percent(p, accuracy = 0.1, decimal.mark = ",")) |> 
  select(nombre_region, n, porcentaje)
```

```
## # A tibble: 16 × 3
##    nombre_region                                   n porcentaje
##    <fct>                                       <dbl> <chr>     
##  1 Arica y Parinacota                          47556 18,7%     
##  2 Tarapacá                                    88026 22,2%     
##  3 Antofagasta                                121962 17,3%     
##  4 Atacama                                     61857 20,2%     
##  5 Coquimbo                                   144895 17,0%     
##  6 Valparaíso                                 317831 15,9%     
##  7 Metropolitana de Santiago                 1625885 19,7%     
##  8 Libertador General Bernardo O'Higgins      181276 17,9%     
##  9 Maule                                      156299 13,7%     
## 10 Ñuble                                       85943 17,0%     
## 11 Biobío                                     257549 15,5%     
## 12 La Araucanía                               157511 15,9%     
## 13 Los Ríos                                    57328 14,4%     
## 14 Los Lagos                                  144590 16,3%     
## 15 Aysén del General Carlos Ibáñez del Campo   12570 12,1%     
## 16 Magallanes y de la Antártica Chilena        11183 6,1%
```

Con esto tenemos la cantidad y el porcentaje de personas en situación de pobreza multidimensional para las 16 regiones del país.

{{< relacionada "/blog/ordenar_regiones/" >}}


## Precisión de las estimaciones

Como la Casen es una **muestra**, cada cifra que calculamos es una **estimación** que tiene un **margen de error**. La ventaja de usar un diseño de encuestas complejas es que podemos obtener ese error correctamente. 

Para pedir más medidas de precisión a `{srvyr}` usamos el argumento `vartype`:


``` r
pobreza_precision <- casen_diseño |> 
  filter(!is.na(pobreza_multi)) |> 
  group_by(region, pobreza_multi) |> 
  summarize(n = survey_total(vartype = c("se", "ci", "cv")),
            p = survey_mean(vartype = c("se", "ci", "cv"))) |> 
  ungroup()

pobreza_precision |> 
  filter(pobreza_multi == 1) |> 
  select(region, starts_with("p_"))
```

```
## # A tibble: 16 × 5
##    region                                              p_se  p_low  p_upp   p_cv
##    <dbl+lbl>                                          <dbl>  <dbl>  <dbl>  <dbl>
##  1  1 [Región de Tarapacá]                          0.0119  0.199  0.246  0.0536
##  2  2 [Región de Antofagasta]                       0.0108  0.152  0.195  0.0622
##  3  3 [Región de Atacama]                           0.0116  0.180  0.225  0.0571
##  4  4 [Región de Coquimbo]                          0.00996 0.151  0.190  0.0585
##  5  5 [Región de Valparaíso]                        0.0107  0.138  0.180  0.0672
##  6  6 [Región del Libertador Gral. Bernardo O'Higg… 0.00799 0.163  0.195  0.0446
##  7  7 [Región del Maule]                            0.00660 0.124  0.150  0.0482
##  8  8 [Región del Biobío]                           0.00574 0.144  0.166  0.0370
##  9  9 [Región de La Araucanía]                      0.00705 0.146  0.173  0.0442
## 10 10 [Región de Los Lagos]                         0.00776 0.148  0.178  0.0476
## 11 11 [Región de Aysén del Gral. Carlos Ibáñez del… 0.0111  0.0992 0.143  0.0919
## 12 12 [Región de Magallanes y de la Antártica Chil… 0.00783 0.0461 0.0767 0.128 
## 13 13 [Región Metropolitana de Santiago]            0.00492 0.187  0.207  0.0250
## 14 14 [Región de Los Ríos]                          0.00823 0.128  0.160  0.0572
## 15 15 [Región de Arica y Parinacota]                0.0134  0.161  0.213  0.0718
## 16 16 [Región de Ñuble]                             0.00888 0.153  0.188  0.0521
```

Ahora cada estimación viene acompañada de varias columnas, que se identifican por su sufijo. En la tabla vemos las que corresponden a la proporción (`p_se`, `p_low`, `p_upp` y `p_cv`), pero las mismas existen para el conteo de personas (`n_se`, `n_low`, `n_upp` y `n_cv`).

{{< definicion "Coeficiente de variación (`_cv`)" "Error estándar dividido por la estimación. Mide la precisión en términos relativos, por lo que permite comparar la confiabilidad de cifras de distinto tamaño. Un coeficiente bajo indica una estimación confiable, y uno alto indica que la cifra debe usarse con cautela." >}}

{{< definicion "Intervalo de confianza (`_low` y `_upp`)" "Límites inferior y superior del rango donde se encontraría el valor real de la población, con un 95% de confianza. Por ejemplo, si `p` es 0,177 con un intervalo entre 0,172 y 0,182, el porcentaje real estaría razonablemente entre 17,2% y 18,2%." >}}

{{< info "Los intervalos de confianza son útiles para comparar regiones: si los intervalos de dos regiones se traslapan, no conviene afirmar que una tiene más pobreza que la otra sin antes hacer una **prueba estadística**, como una prueba _t_ de diferencia de medias." >}}


## Acceso al agua

El segundo ejemplo es la variable `v21`, que corresponde a la pregunta _¿cómo obtiene el agua?_ del módulo de vivienda. Como es una característica de la vivienda, todas las personas de un hogar tienen la misma respuesta, y lo que estimamos es la cantidad de **personas que habitan en viviendas** con cada forma de obtener el agua.

Para los indicadores que clasifican a las personas según características de su hogar o vivienda, el manual indica excluir al servicio doméstico puertas adentro,[^sdpa] que se identifica con el valor `0` en la variable `nucleo`. 


``` r
agua_nacional <- casen_diseño |> 
  # excluir servicio doméstico puertas adentro
  filter(nucleo != 0) |> 
  group_by(v21) |> 
  summarize(n = survey_total(vartype = c("se", "ci", "cv")),
            p = survey_mean(vartype = c("se", "ci", "cv")))

agua_nacional |> 
  mutate(fuente_agua = as_factor(v21)) |> 
  mutate(porcentaje = percent(p, accuracy = 0.1, decimal.mark = ",")) |> 
  select(n, porcentaje, fuente_agua)
```

```
## # A tibble: 4 × 3
##          n porcentaje fuente_agua                                               
##      <dbl> <chr>      <fct>                                                     
## 1 17742665 88,2%      1. De una empresa sanitaria (con tratamiento)             
## 2  1495246 7,4%       2. De un Sistema de Agua Potable Rural (APR) (con tratami…
## 3   324512 1,6%       3. De otro sistema comunitario o particular (con tratamie…
## 4   556791 2,8%       4. De una fuente natural (sin tratamiento)
```

La gran mayoría de la población obtiene el agua de una empresa sanitaria, mientras que cerca de 557 mil personas, un 2,8%, la obtienen de una fuente natural sin tratamiento, como un río, vertiente o pozo.

Repetimos el cálculo a nivel regional. Esta vez agregamos dos columnas que necesitaremos en el siguiente paso: la cantidad de casos de la muestra, sin expandir, y los grados de libertad.


``` r
agua_regional <- casen_diseño |> 
  filter(nucleo != 0) |> 
  group_by(region, v21) |> 
  summarize(n = survey_total(vartype = c("se", "ci", "cv")),
            p = survey_mean(vartype = c("se", "ci", "cv")),
            # casos de la muestra, sin expandir
            casos = unweighted(n()),
            # conglomerados menos estratos
            grados_libertad = unweighted(n_distinct(varunit) - n_distinct(varstrat))) |> 
  ungroup()
```

La función `unweighted()` permite hacer cálculos sobre los datos sin aplicar el factor de expansión. Limpiamos el resultado igual que antes:


``` r
agua_regional_2 <- agua_regional |> 
  # etiquetas de la variable
  mutate(fuente_agua = as_factor(v21)) |> 
  # nombres de regiones
  mutate(codigo_region = as.numeric(region)) |> 
  mutate(nombre_region = as_nombre_region(codigo_region)) |> 
  # ordenar de norte a sur
  ordenar_regiones() |> 
  relocate(ends_with("region"), .before = 1) |> 
  select(-region)

agua_regional_2 |> 
  # personas que obtienen agua de una fuente natural
  filter(v21 == 4) |> 
  mutate(porcentaje = percent(p, accuracy = 0.1, decimal.mark = ",")) |> 
  select(nombre_region, n, porcentaje, casos)
```

```
## # A tibble: 16 × 4
##    nombre_region                                 n porcentaje casos
##    <fct>                                     <dbl> <chr>      <int>
##  1 Arica y Parinacota                         3846 1,5%          89
##  2 Tarapacá                                   2928 0,7%          57
##  3 Antofagasta                                 872 0,1%          27
##  4 Atacama                                    5511 1,7%          83
##  5 Coquimbo                                  16055 1,8%         185
##  6 Valparaíso                                38832 1,9%         470
##  7 Metropolitana de Santiago                 55439 0,7%         353
##  8 Libertador General Bernardo O'Higgins     13463 1,3%         208
##  9 Maule                                     73270 6,2%        1085
## 10 Ñuble                                     40518 7,8%         740
## 11 Biobío                                    86746 5,1%        1506
## 12 La Araucanía                              98193 9,5%        1525
## 13 Los Ríos                                  40740 9,9%         977
## 14 Los Lagos                                 72360 7,9%        1103
## 15 Aysén del General Carlos Ibáñez del Campo  6642 6,1%         299
## 16 Magallanes y de la Antártica Chilena       1376 0,8%          71
```

Obtener agua de una fuente natural es mucho más frecuente en las regiones del sur. Pero en la columna `casos` vemos que algunas de estas cifras se calcularon a partir de muy pocas personas encuestadas, así que antes de usarlas hay que evaluar su calidad. Veremos más sobre esto en la siguiente sección!


## Evaluar calidad de las estimaciones

Que la encuesta sea representativa a nivel regional no significa que cualquier cifra regional sea confiable: mientras más pequeña es una región o menos frecuente una categoría, menos casos hay detrás de la estimación. El manual de la Casen recomienda evaluar cada estimación siguiendo el estándar del INE, en este orden:[^calidad]

1. Que la estimación se base en al menos 60 casos de la muestra.
2. Que tenga al menos 9 grados de libertad.
3. Si es una proporción, que su error estándar no supere un máximo tolerable, que depende de la proporción misma.
4. Si es un total, que su coeficiente de variación sea menor a 15% para ser fiable; entre 15% y 30% es poco fiable, y sobre 30% no es fiable.

{{< definicion "Grados de libertad" "En una encuesta de diseño complejo, corresponden a la cantidad de conglomerados que tienen casos del grupo que se está evaluando, menos la cantidad de estratos donde se ubican. Indican cuánta información independiente hay para estimar el error de una cifra." >}}

Aplicamos estos criterios a las personas que obtienen el agua de una fuente natural. Primero calculamos el error estándar máximo que se tolera para cada proporción, y luego clasificamos por separado el conteo de personas y el porcentaje:


``` r
agua_calidad <- agua_regional_2 |> 
  filter(v21 == 4) |> 
  # criterios de tamaño de muestra y grados de libertad
  mutate(suficiente = casos >= 60 & grados_libertad >= 9) |> 
  # error estándar máximo tolerable para proporciones
  mutate(error_maximo = if_else(p < 0.5, 
                                p^(2/3) / 9, 
                                (1 - p)^(2/3) / 9)) |> 
  # fiabilidad del conteo de personas
  mutate(fiabilidad_n = case_when(!suficiente ~ "no fiable",
                                  n_cv < 0.15 ~ "fiable",
                                  n_cv < 0.30 ~ "poco fiable",
                                  n_cv >= 0.30 ~ "no fiable")) |> 
  # fiabilidad del porcentaje
  mutate(fiabilidad_p = case_when(!suficiente ~ "no fiable",
                                  p_se <= error_maximo ~ "fiable",
                                  p_se > error_maximo ~ "poco fiable"))

agua_calidad |> 
  select(nombre_region, casos, grados_libertad, n_cv, fiabilidad_n, fiabilidad_p)
```

```
## # A tibble: 16 × 6
##    nombre_region          casos grados_libertad   n_cv fiabilidad_n fiabilidad_p
##    <fct>                  <int>           <int>  <dbl> <chr>        <chr>       
##  1 Arica y Parinacota        89              11 0.329  no fiable    fiable      
##  2 Tarapacá                  57               2 0.489  no fiable    no fiable   
##  3 Antofagasta               27               4 0.388  no fiable    no fiable   
##  4 Atacama                   83               9 0.573  no fiable    poco fiable 
##  5 Coquimbo                 185              18 0.245  poco fiable  fiable      
##  6 Valparaíso               470              52 0.432  no fiable    poco fiable 
##  7 Metropolitana de Sant…   353              34 0.196  poco fiable  fiable      
##  8 Libertador General Be…   208              24 0.201  poco fiable  fiable      
##  9 Maule                   1085              82 0.0771 fiable       fiable      
## 10 Ñuble                    740              85 0.0986 fiable       fiable      
## 11 Biobío                  1506             117 0.0785 fiable       fiable      
## 12 La Araucanía            1525             139 0.0912 fiable       fiable      
## 13 Los Ríos                 977             101 0.0859 fiable       fiable      
## 14 Los Lagos               1103              97 0.0765 fiable       fiable      
## 15 Aysén del General Car…   299              29 0.173  poco fiable  fiable      
## 16 Magallanes y de la An…    71               9 0.204  poco fiable  fiable
```

Las estimaciones entre las regiones del Maule y Los Lagos, donde esta forma de obtener agua es más común, son fiables. En cambio, en Tarapacá y Antofagasta no hay suficientes casos ni grados de libertad, y en el resto de las regiones el conteo de personas es poco fiable o no fiable. Si se publican cifras que no cumplen los criterios, el manual pide advertirlo en una nota.

Notemos también que el conteo y el porcentaje de una misma categoría pueden tener distinta fiabilidad, porque se evalúan con criterios diferentes.


## Resultados comunales

{{< aviso "La Casen 2024 está diseñada para ser representativa a nivel **nacional**, nacional **urbano**, nacional **rural** y **regional**. En las comunas y provincias las estimaciones pueden ser poco fiables o sesgadas. No se recomienda hacer estimaciones a ese nivel; y si se hacen, hay que indicar explícitamente que no son representativas y evaluar su calidad." >}}

Con esa advertencia en mente,[^comunal] la encuesta pone a disposición una base complementaria con la comuna y provincia de cada persona, junto a un factor de expansión comunal (`expc`) y otro provincial (`expp`), pensados para fines de investigación.

Cargamos la base complementaria y la unimos a la principal usando las variables que identifican al hogar (`folio`) y a la persona (`id_persona`):[^cruce]


``` r
load("casen_2024_provincia_comuna.RData")

casen_comunas <- casen |> 
  left_join(casen_2024_provincia_comuna,
            by = join_by(folio, id_persona))

# confirmar que la unión no cambió la cantidad de filas
nrow(casen) == nrow(casen_comunas)
```

```
## [1] TRUE
```

{{< relacionada "/blog/left_join/" >}}

Luego creamos un segundo diseño, igual al anterior pero con el factor de expansión comunal[^tres-variables-2], `expc`:


``` r
casen_diseño_comunal <- casen_comunas |> 
  as_survey_design(ids = varunit, 
                   strata = varstrat, 
                   weights = expc)
```

Calculamos de la misma forma que antes, agrupando por comuna. Como ejemplo, estimamos la pobreza multidimensional en las comunas de la región de Valparaíso:


``` r
pobreza_comunal <- casen_diseño_comunal |> 
  filter(region == 4) |> 
  filter(!is.na(pobreza_multi)) |> 
  group_by(comuna, pobreza_multi) |> 
  summarize(n = survey_total(vartype = c("se", "ci", "cv")),
            p = survey_mean(vartype = c("se", "ci", "cv")),
            casos = unweighted(n())) |> 
  ungroup()

pobreza_comunal |> 
  filter(pobreza_multi == 1) |> 
  mutate(comuna = as_factor(comuna)) |> 
  mutate(porcentaje = percent(p, accuracy = 0.1, decimal.mark = ",")) |> 
  select(comuna, n, n_cv, porcentaje, casos) |> 
  mutate(confiable = n_cv < 0.3 & casos > 60)
```

```
## # A tibble: 15 × 6
##    comuna           n  n_cv porcentaje casos confiable
##    <fct>        <dbl> <dbl> <chr>      <int> <lgl>    
##  1 La Serena    32250 0.140 12,5%        378 TRUE     
##  2 Coquimbo     52968 0.111 19,9%        539 TRUE     
##  3 Andacollo     3238 0.316 28,8%         50 FALSE    
##  4 La Higuera    1632 0.288 39,5%         64 TRUE     
##  5 Paiguano       156 0.632 3,3%           5 FALSE    
##  6 Vicuña        3473 0.354 11,7%         47 FALSE    
##  7 Illapel       3979 0.399 12,4%         44 FALSE    
##  8 Canela         152 0.618 1,7%           2 FALSE    
##  9 Los Vilos     4231 0.302 17,4%         65 FALSE    
## 10 Salamanca     2984 0.335 10,2%         38 FALSE    
## 11 Ovalle       20090 0.126 16,8%        224 TRUE     
## 12 Combarbalá    3226 0.379 24,1%         43 FALSE    
## 13 Monte Patria  8523 0.160 27,0%        122 TRUE     
## 14 Punitaqui     3513 0.201 28,3%         67 TRUE     
## 15 Río Hurtado    214 0.774 5,9%           4 FALSE
```

En las comunas se nota de inmediato lo que advierte la metodología: los coeficientes de variación del conteo en varias comunas superan el 15%, y en otras comunas la estimación se basa en menos de 60 casos. Estas cifras sirven para explorar, pero no para sacar conclusiones sobre comunas pequeñas.

{{< etiqueta "Chile" >}}


[^diseno-muestral]: _Nota uso bases de datos Casen 2024_, sección 1 «Antecedentes», p. 1; y _Metodología de Diseño Muestral Casen 2024_, capítulo VIII, p. 112.
[^sin-expansion]: _Manual para la Investigación Casen 2024_, sección 4.2 «Expansión de los datos muestrales y representatividad de la encuesta», pp. 18-19; y _Nota uso bases de datos Casen 2024_, sección 2.1, p. 2.
[^varianza-subestimada]: _Manual para la Investigación Casen 2024_, sección 4.1 «Diseño de muestras complejas», p. 17; y Anexo 1 «Estimación de parámetros a partir de muestras complejas», p. 174.
[^tres-variables]: _Metodología de Diseño Muestral Casen 2024_, capítulo VIII, p. 113: para estimar varianzas solo se necesitan la variable de ponderación (`expr`, `expc` o `expp`), la de estratificación (`varstrat`) y la de conglomerados (`varunit`).
[^diseno]: _Manual para la Investigación Casen 2024_, sección 4.1, p. 18, que indica para `{srvyr}`: `as_survey_design(ids = varunit, strata = varstrat, weights = expr)`.
[^varstrat]: _Manual para la Investigación Casen 2024_, Anexo 1, p. 174; y _Metodología de Diseño Muestral Casen 2024_, secciones VIII.4.1 «Creación de pseudo-estratos (varstrat)» y VIII.4.2 «Creación de pseudo-conglomerados (varunit)», pp. 119-120. En la p. 122 se señala que las estimaciones oficiales de pobreza y sus errores se calculan con `varstrat`, `varunit` y `expr`.
[^pobreza-multi]: _Manual para la Investigación Casen 2024_, sección 5.1 «Actualizaciones a las medidas de pobreza», pp. 29-30.
[^faltantes]: _Manual para la Investigación Casen 2024_, sección 4.4 «Tratamiento de información faltante y casos especiales», p. 23, que además pide advertirlo en tablas y gráficos cuando la no respuesta sea igual o superior a 5%.
[^sdpa]: _Manual para la Investigación Casen 2024_, sección 4.3 «Selección de la unidad de análisis y definición de universo», pp. 22-23. En la variable de pobreza multidimensional estas personas ya vienen sin información, por lo que quedaron excluidas con el filtro anterior.
[^calidad]: _Manual para la Investigación Casen 2024_, sección 4.6 «Evaluación de la calidad y precisión de las estimaciones», pp. 24-26. El error estándar máximo tolerable para proporciones está en la p. 25, y la clasificación según coeficiente de variación en la Tabla 3, p. 26.
[^comunal]: _Manual para la Investigación Casen 2024_, sección 4.2, pp. 19-21 y Tabla 1 «Uso de factores de expansión en Casen 2024»; y _Nota uso bases de datos Casen 2024_, sección 2.2, pp. 2-3.
[^cruce]: _Nota uso bases de datos Casen 2024_, sección 4 «Cruce entre ambas bases de datos», p. 5.
[^tres-variables-2]: _Metodología de Diseño Muestral Casen 2024_, capítulo VIII, p. 113, que nombra a `expc` como la variable de ponderación cuando la expansión es comunal, junto a las mismas `varstrat` y `varunit`.

