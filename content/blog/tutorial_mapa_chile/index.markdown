---
title: "Visualizar datos comunales y regionales en mapas con R"
subtitle: "Mapas comunales y regionales de Chile con `{chilemapas}`, `{sf}` y `{ggplot2}`"
author: Bastián Olea Herrera
date: '2024-11-25'
modified: '2026-11-24'
draft: false
freeze: true
format:
  hugo-md:
    output-file: index
    output-ext: md
knitr:
  opts_chunk: 
    dev.args:
      bg: transparent
slug: []
categories:
  - tutoriales
tags:
  - mapas
  - ciencias sociales
  - Chile
  - web scraping
  - visualización de datos
  - ggplot2
editor_options: 
  chunk_output_type: console
execute: 
  warning: false
  message: false
excerpt: La visualización geográfica de datos es una herramienta clave para el análisis y la comunicación de datos sociales. En este tutorial veremos cómo obtener mapas comunales y regionales de Chile fácilmente en R, y cómo crear mapas que visualizan variables numéricas en las comunas y regiones del país. En pocos pasos puedes transformar tus datos territoriales en mapas!
links:
  - icon: github
    icon_pack: fab
    name: código
    url: https://gist.github.com/bastianolea/df03203e88534261ef831f2cb4fca254
---

Visualizar datos geográficamente es una herramienta de comunicación y análisis de datos muy potente. En este tutorial veremos cómo obtener mapas comunales y regionales de Chile en R, y cómo crear gráficos que visualizan variables numéricas en las comunas y regiones del país. 

En pocos pasos puedes transformar tus datos territoriales en visualizaciones mucho más densas e informativas!

{{< imagen "featured.jpg" >}}

Para crear [mapas](/tags/mapas/) sencillos en R, donde una variable numérica se visualice en cada unidad territorial por medio de una escala de colores, solamente se necesitan dos cosas: la información geográfica o polígonos que te permiten visualizar el mapa en sí mismo, y los datos que se correspondan con las unidades territoriales del mapa.

En este breve tutorial veremos cómo obtener los mapas, cómo unir los datos al mapa, y cómo generar visualizaciones de estos mapas en R.


``` r
library(chilemapas) # mapas de chile
library(dplyr) # manipulación de datos
library(ggplot2) # visualización de datos
library(scales) # utilidad para visualización de datos
library(sf) # manipulación de datos geográficos
```

## Mapa de Chile por comunas

El paquete [`{chilemapas}`](https://pacha.dev/chilemapas/), desarrollado por [Mauricio Vargas](https://pacha.dev), ofrece una colección de mapas terrestres de Chile con [topología simplificada](/blog/simplificar_mapas/). Simplemente llamando al objeto `mapa_comunas` obtenemos un _dataframe_ con la información geográfica de cada comuna del país. Si prefieres trabajar con la cartografía oficial, revisa este tutorial para [crear un mapa de Chile desde la cartografía oficial](/blog/tutorial_mapa_chile_subdere/).


``` r
mapa_comunas <- chilemapas::mapa_comunas

mapa_comunas
```

```
## # A tibble: 345 × 4
##    codigo_comuna codigo_provincia codigo_region                         geometry
##    <chr>         <chr>            <chr>                       <MULTIPOLYGON [°]>
##  1 01401         014              01            (((-68.86081 -21.28512, -68.921…
##  2 01403         014              01            (((-68.65113 -19.77188, -68.811…
##  3 01405         014              01            (((-68.65113 -19.77188, -68.635…
##  4 01402         014              01            (((-69.31789 -19.13651, -69.271…
##  5 01404         014              01            (((-69.39615 -19.06125, -69.400…
##  6 01107         011              01            (((-70.1095 -20.35131, -70.1243…
##  7 01101         011              01            (((-70.09894 -20.08504, -70.102…
##  8 02104         021              02            (((-68.98863 -25.38016, -68.987…
##  9 02101         021              02            (((-70.60654 -23.43054, -70.601…
## 10 02201         022              02            (((-67.94302 -22.38175, -67.955…
## # ℹ 335 more rows
```

En este _dataframe_, la columna `geometry` representa los polígonos de cada comuna. Esta información ya es suficiente para visualizar el mapa con R usando `{ggplot2}` y [`{sf}`, un paquete para trabajar con datos espaciales](https://r-spatial.github.io/sf/).

Para visualizar el mapa, primero usamos `sf::st_as_sf()` para que el _dataframe_ se transforme en una [tabla con datos geoespaciales](/blog/mapas_sf/). De este modo, le indicamos a R que estos datos deben graficarse en un mapa con determinadas coordenadas e información sobre proyección.


``` r
library(ggplot2)

# aplicar tema de colores
theme_set(
  theme_grey(
    paper = "#EAD1FA",
    ink = "#543A73",
    accent = "#9069C0",
    base_family = "Atkinson Hyperlegible")
)
```


``` r
grafico_comunas <- mapa_comunas |> 
  st_as_sf() |> # geometrías
  ggplot() + # gráfico
  geom_sf(fill = "#9069C0", 
          color = "#DFC6EF",
          linewidth = 0.08) # capa geométrica

grafico_comunas
```

<img src="{{< blogdown/postref >}}index_files/figure-html/grafico-comunas-1.png" alt="" width="672" />

{{< relacionada "/blog/ggplot2" >}}

Dado que Chile tiene islas muy alejadas del territorio continental, como Rapa Nui o Juan Fernández, el mapa queda con mucho espacio vacío. 

Podemos [**recortar** las coordenadas](/blog/mapas_sf/#recortar-un-mapa) de la longitud del mapa (el eje _x_ del gráfico) para que el mapa solamente abarque Chile continental: 


``` r
grafico_comunas + 
  coord_sf(xlim = c(-77, -65))
```

<img src="{{< blogdown/postref >}}index_files/figure-html/grafico-comunas-recortado-1.png" alt="" width="288" />

## Mapa regional de Chile

Los datos que tenemos están a nivel de comunas, por lo que debemos _crear_ las regiones. Esto no es complicado si pensamos que, en el fondo, las regiones son simplemente la **unión** de las comunas que las componen. El paquete `{sf}` simplifica muchísimo el trabajo con datos geográficos, en este caso la [unión de distintos polígonos en uno solo](/blog/mapas_sf/#unir-polígonos).

Agrupamos las filas del _dataframe_ [con `group_by()`](/blog/r_introduccion/dplyr_intro/) por la variable `codigo_region`, para que todas las comunas que pertenecen a la misma región estén agrupadas, y [usamos la función `summarize()`](/blog/r_introduccion/dplyr_summarize/) junto a la función `sf::st_union()` para que los polígonos de las comunas dentro de cada región se combinen:


``` r
mapa_regiones <- mapa_comunas |> 
  group_by(codigo_region) |> 
  summarize(geometry = st_union(geometry)) # resumir los datos agrupados uniéndolos

mapa_regiones
```

```
## # A tibble: 16 × 2
##    codigo_region                                                        geometry
##    <chr>                                                          <GEOMETRY [°]>
##  1 01            POLYGON ((-69.93023 -21.4246, -69.92376 -21.42622, -69.91932 -…
##  2 02            MULTIPOLYGON (((-68.0676 -24.32856, -67.91698 -24.26902, -67.8…
##  3 03            MULTIPOLYGON (((-71.58497 -29.02456, -71.58844 -29.02838, -71.…
##  4 04            MULTIPOLYGON (((-70.54551 -31.30742, -70.53877 -31.30074, -70.…
##  5 05            MULTIPOLYGON (((-71.33832 -33.45237, -71.33763 -33.44836, -71.…
##  6 06            POLYGON ((-71.5477 -34.87458, -71.54211 -34.87581, -71.53566 -…
##  7 07            POLYGON ((-70.41724 -35.63022, -70.41108 -35.6302, -70.40146 -…
##  8 08            MULTIPOLYGON (((-73.53466 -36.97378, -73.53245 -36.97829, -73.…
##  9 09            MULTIPOLYGON (((-73.35306 -38.73343, -73.35396 -38.72799, -73.…
## 10 10            MULTIPOLYGON (((-73.1691 -41.87755, -73.16135 -41.87781, -73.1…
## 11 11            MULTIPOLYGON (((-75.41754 -48.73857, -75.43249 -48.74372, -75.…
## 12 12            MULTIPOLYGON (((-70.35563 -52.94478, -70.34688 -52.93971, -70.…
## 13 13            POLYGON ((-70.47405 -33.8624, -70.47327 -33.86269, -70.46068 -…
## 14 14            MULTIPOLYGON (((-73.39503 -39.88698, -73.39672 -39.89339, -73.…
## 15 15            POLYGON ((-69.07223 -19.02723, -69.06394 -19.02607, -69.04748 …
## 16 16            POLYGON ((-72.38553 -36.91169, -72.37685 -36.91617, -72.37034 …
```

Obtenemos un _dataframe_ con una fila por región, dado que las comunas fueron unidas. La columna `geometry` ahora contiene la unión de las comunas que hicimos con la función `st_union()`. 

Podemos visualizar este nuevo _dataframe_ regional usando `{ggplot2}` y `{sf}`, igual que en el paso anterior:


``` r
grafico_regiones <- mapa_regiones |> 
  st_as_sf() |> # especificar la geometría del mapa
  ggplot() + # graficar
  geom_sf(fill = "#9069C0", 
          color = "#DFC6EF",
          linewidth = 0.08) + # capa geográfica
  coord_sf(xlim = c(-77, -65)) # recortar coordenadas

grafico_regiones
```

<img src="{{< blogdown/postref >}}index_files/figure-html/grafico-regiones-1.png" alt="" width="288" />

Ahora que tenemos nuestros mapas por comunas y por regiones, la idea es poder utilizarlos para visualizar datos en ellos!

{{< relacionada "/blog/tutorial_mapa_chile_subdere/" >}}

## Visualizar datos en el mapa

Para visualizar los datos en un mapa, aplicaremos **colores** a los distintos polígonos de nuestro mapa, ya sean comunas o regiones. La intensidad del color, o su posición dentro de la escala de color elegida, representará el valor de la variable numérica que queremos visualizar. A esto se le llama un **mapa coroplético**: un mapa donde cada polígono está relleno de un color que representa un valor en la escala de una variable.

La idea de fondo para entender la visualización de datos geográficos por polígonos es entender que los mapas que obtuvimos contienen en cada fila un polígono (la información geográfica para dibujar la comuna o región), y además, en cada fila contienen información que identifica al polígono correspondiente. En nuestro caso, la información de los polígonos corresponde al _[código único territorial](https://bastianolea.github.io/territorial/articles/codigos_unicos_territoriales.html)_ de las comunas, y el código de regiones en el caso de las regiones. Éstos son códigos numéricos que identifican cada unidad territorial del país.

La idea es poder **agregarle datos al mapa**, de manera que las filas que representan unidades territoriales tengan también columnas con datos sobre dichas unidades territoriales.

Entonces, deberíamos tener nuestro _dataframe_ con el mapa, y otro _dataframe_ donde tengamos los datos que queremos adjuntar al mapa. Si tenemos un mapa de comunas, tenemos que tener los datos por comuna que queremos agregarle al mapa. 

### Datos comunales

#### Obtener datos por web scraping

Para visualizar un mapa de datos comunales, obtendremos datos desde Wikipedia por medio de [_web scraping_](/blog/web_scraping/). Usamos el paquete [`rvest` para hacer web scraping](/blog/webscraping_rvest/) y así obtener una [tabla de datos de las comunas del país.](https://es.wikipedia.org/wiki/Anexo:Comunas_de_Chile)



``` r
library(rvest)

# dirección de wikipedia con tabla de comunas de Chile
url <- "https://es.wikipedia.org/wiki/Anexo:Comunas_de_Chile"

# obtener tabla con datos de comunas con web scraping
tabla <- session(url) |> 
  read_html() |> 
  html_table(convert = FALSE)

tabla[[1]]
```

```
## # A tibble: 346 × 12
##    CUT (Código Único Territori…¹ Nombre ``    Provincia Región `Superficie(km²)`
##    <chr>                         <chr>  <chr> <chr>     <chr>  <chr>            
##  1 15101                         Arica  ""    Arica     Arica… 4.799,4          
##  2 15102                         Camar… ""    Arica     Arica… 3.927            
##  3 15201                         Putre  ""    Parinaco… Arica… 5.902,5          
##  4 15202                         Gener… ""    Parinaco… Arica… 2.244,4          
##  5 01101                         Iquiq… ""    Iquique   Tarap… 2.242,1          
##  6 01107                         Alto … ""    Iquique   Tarap… 572,9            
##  7 01401                         Pozo … ""    Tamarugal Tarap… 13.765,8         
##  8 01402                         Camiña ""    Tamarugal Tarap… 2.200,2          
##  9 01403                         Colch… ""    Tamarugal Tarap… 4.015,6          
## 10 01404                         Huara  ""    Tamarugal Tarap… 10.474,6         
## # ℹ 336 more rows
## # ℹ abbreviated name: ¹​`CUT (Código Único Territorial)`
## # ℹ 6 more variables: `Población2024\n(Censo)` <chr>,
## #   `Densidad(hab./km²)` <chr>, `IDH 2005` <chr>, `IDH 2005` <chr>,
## #   Latitud <chr>, Longitud <chr>
```

{{< relacionada "/blog/webscraping_rvest/">}}

{{< info "Si solamente necesitas datos de población comunal, también puedes obtenerlos sin _scraping_ con el [paquete de R `{poblador}`](/blog/poblador/), que agrega la población a tus datos directamente desde los datos del Censo!" >}}

Luego de obtener los datos, realizamos una pequeña limpieza: limpiamos los nombres de las variables, seleccionamos las variables que nos interesan, y luego las convertimos apropiadamente a valores numéricos, donde tenemos que eliminar los separadores de miles, y transformar los separadores de decimales a puntos [usando `{stringr}`](/blog/stringr_texto/).


``` r
library(janitor)
library(stringr)

# limpiar datos
datos_comunas <- tabla[[1]] |> 
  clean_names() |> 
  # seleccionar y renombrar columnas
  select(codigo_comuna = cut_codigo_unico_territorial,
         nombre, region, superficie_km2,
         poblacion = poblacion2024_censo) |> 
  # eliminar espacios de la columna de población
  mutate(poblacion = str_remove_all(poblacion, " "),
         poblacion = as.numeric(poblacion)) |> 
  # eliminar los separadores de miles
  mutate(superficie_km2 = str_remove_all(superficie_km2, "\\."),
         # convertir comas a puntos
         superficie_km2 = str_replace(superficie_km2, ",", "."),
         superficie_km2 = as.numeric(superficie_km2))

datos_comunas
```

```
## # A tibble: 346 × 5
##    codigo_comuna nombre        region                   superficie_km2 poblacion
##    <chr>         <chr>         <chr>                             <dbl>     <dbl>
##  1 15101         Arica         Arica y Parinacota Aric…          4799.    241653
##  2 15102         Camarones     Arica y Parinacota Aric…          3927        861
##  3 15201         Putre         Arica y Parinacota Aric…          5902.      1547
##  4 15202         General Lagos Arica y Parinacota Aric…          2244.       508
##  5 01101         Iquique       Tarapacá Tarapacá                 2242.    199587
##  6 01107         Alto Hospicio Tarapacá Tarapacá                  573.    142086
##  7 01401         Pozo Almonte  Tarapacá Tarapacá                13766.     16878
##  8 01402         Camiña        Tarapacá Tarapacá                 2200.      1335
##  9 01403         Colchane      Tarapacá Tarapacá                 4016.       790
## 10 01404         Huara         Tarapacá Tarapacá                10475.      2858
## # ℹ 336 more rows
```

Ahora que tenemos una tabla de datos que contiene la columna `codigo_comuna` con el [código único territorial](https://bastianolea.github.io/territorial/articles/codigos_unicos_territoriales.html) de las comunas, podemos unirla al mapa de comunas.

{{< info "Si tus datos no tienen códigos comunales o regionales, o vienen con nombres de comunas o regiones incorrectos que necesitas limpiar, [prueba el paquete de R `{territorial}`](/blog/territorial/) que contiene funciones como [`limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.html) y [`as_codigo_comuna()`](https://bastianolea.github.io/territorial/reference/as_codigo_comuna.html)!" >}}

#### Agregar datos a los mapas

La operación de **unir dos tablas de datos** diferentes, pero que coinciden en una columna en común, se realiza [con la función `left_join()`](/blog/left_join/). 

El principio de un _left join_ es que tenemos dos tablas de datos, y ambas tablas tienen una misma columna que comparten valores (en nuestro caso, una columna con los nombres de comunas o los códigos únicos territoriales de las comunas). Entonces, ambas tablas se van a unir según la correspondencia de estos valores en común.

_Ejemplo:_


``` r
tabla_a <- tribble(~animal,   ~favorito, 
                   "gato",    "pescado", 
                   "mapache", "basura",
                   "perro",   "carne")

tabla_b <- tribble(~animal,   ~belleza, ~inteligencia, ~carisma,
                   "gato",    8,        6,             5,
                   "perro",   5,        2,             8,
                   "mapache", 10,       7,             2)

left_join(tabla_a, 
          tabla_b, 
          by = "animal")
```

```
## # A tibble: 3 × 5
##   animal  favorito belleza inteligencia carisma
##   <chr>   <chr>      <dbl>        <dbl>   <dbl>
## 1 gato    pescado        8            6       5
## 2 mapache basura        10            7       2
## 3 perro   carne          5            2       8
```

En el ejemplo, tenemos dos tablas, donde las dos tienen una misma columna con los mismos datos, y otras columnas con datos distintos. Usando `left_join()` podemos unir ambas tablas de datos a partir de la columna que tienen en común. Como resultado obtenemos una nueva tabla que tiene todas las columnas.

{{< relacionada "/blog/left_join/">}}

Procedemos a unir los datos con el mapa usando `left_join()`, especificando en el argumento `by` que la unión sea a partir de la columna `codigo_comuna`.


``` r
mapa_comunas_2 <- mapa_comunas |> 
  # adjuntar datos al mapa, coincidiendo por columna de código de comunas
  left_join(datos_comunas,
            by = join_by(codigo_comuna)) |> 
  relocate(geometry, .after = last_col()) # tirar geometría al final

mapa_comunas_2
```

```
## # A tibble: 345 × 8
##    codigo_comuna codigo_provincia codigo_region nombre     region superficie_km2
##    <chr>         <chr>            <chr>         <chr>      <chr>           <dbl>
##  1 01401         014              01            Pozo Almo… Tarap…         13766.
##  2 01403         014              01            Colchane   Tarap…          4016.
##  3 01405         014              01            Pica       Tarap…          8934.
##  4 01402         014              01            Camiña     Tarap…          2200.
##  5 01404         014              01            Huara      Tarap…         10475.
##  6 01107         011              01            Alto Hosp… Tarap…           573.
##  7 01101         011              01            Iquique    Tarap…          2242.
##  8 02104         021              02            Taltal     Antof…         20405.
##  9 02101         021              02            Antofagas… Antof…         30718.
## 10 02201         022              02            Calama     Antof…         15597.
## # ℹ 335 more rows
## # ℹ 2 more variables: poblacion <dbl>, geometry <MULTIPOLYGON [°]>
```

Como resultado, tenemos un nuevo _dataframe_ que además de tener los datos geográficos de las comunas, también tiene nuevas columnas con datos que podemos visualizar.

#### Visualizar datos comunales

Para visualizar datos comunales en un mapa, especificamos la columna de geometría que contiene la información geográfica, y creamos un gráfico de `{ggplot2}`. En este gráfico, especificamos que el relleno de los polígonos (`fill`) se haga a partir de una de las variables numéricas. 

Usamos la función `geom_sf()` para agregar una capa de geometría a nuestro gráfico que contenga los polígonos territoriales de las comunas. Luego, definimos una paleta de colores, corregimos la escala del eje horizontal, y ajustamos el ancho de la leyenda en el tema. 


``` r
mapa_comunas_2 |> 
  st_as_sf() |> # asignar geometría
  ggplot() + # gráfico
  aes(fill = poblacion) +
  geom_sf(linewidth = 0) + # capa geométrica
  scale_fill_distiller(type = "seq", palette = 12, 
                       labels = label_comma(big.mark = ".")) + # colores
  scale_x_continuous(breaks = seq(-76, -65, length.out = 3) |> floor()) + # escala x
  coord_sf(xlim = c(-77, -65)) + # recortar coordenadas
  theme(legend.key.width = unit(3, "mm"))
```

```
## Warning in prettyNum(.Internal(format(x, trim, digits, nsmall, width, 3L, :
## 'big.mark' and 'decimal.mark' are both '.', which could be confusing
```

<img src="{{< blogdown/postref >}}index_files/figure-html/mapa-poblacion-comunas-1.png" alt="" width="288" />

Como resultado obtenemos un **mapa coroplético** de la población comunal.

Notarás que la mayoría de las comunas aparecen con colores similares: unas pocas comunas muy pobladas concentran la parte alta de la escala, y el resto queda comprimido en los tonos más bajos. En estos casos conviene transformar la escala, o [categorizar la variable con el método de cortes naturales Jenks](/blog/2026-08-26/).

Acá hacemos otro mapa, usando el mismo código y simplemente cambiando la variable de relleno de los polígonos territoriales:


``` r
mapa_comunas_2 |> 
  st_as_sf() |>
  ggplot() +
  aes(fill = superficie_km2) + # variable de relleno
  geom_sf(linewidth = 0) +
  scale_fill_distiller(type = "seq", palette = 13,
                       labels = label_comma(big.mark = ".")) + 
  scale_x_continuous(breaks = seq(-76, -65, length.out = 3) |> floor()) +
  coord_sf(xlim = c(-77, -65)) + 
  theme(legend.key.width = unit(3, "mm"))
```

```
## Warning in prettyNum(.Internal(format(x, trim, digits, nsmall, width, 3L, :
## 'big.mark' and 'decimal.mark' are both '.', which could be confusing
```

<img src="{{< blogdown/postref >}}index_files/figure-html/mapa-superficie-comunas-1.png" alt="" width="288" />

{{< relacionada "/blog/tutorial_mapa_urbano/" >}}

#### Mapa de una sola región, por comunas

Si queremos visualizar una sola región del país, subdividida por comunas, es tan sencillo como filtrar las filas que pertenecen a la región que nos interesa. 

Vamos a visualizar la **población por comunas** de la región del Libertador General Bernardo O'Higgins:


``` r
# filtrar datos
mapa_comunas_filtro <- mapa_comunas_2 |> 
  filter(codigo_region == "06")

# mapa
mapa_comunas_filtro |> 
  st_as_sf() |> 
  ggplot() +
  aes(fill = poblacion) +
  geom_sf(linewidth = 0.1, color = "#DFC6EF") +
  geom_sf_text(aes(label = label_comma(big.mark = ".")(poblacion)), 
               size = 2, color = "#EAD2FA", check_overlap = TRUE) +
  scale_fill_distiller(type = "seq", palette = 12,
                       labels = label_comma(big.mark = ".")) + 
  theme(legend.key.width = unit(3, "mm")) +
  theme(axis.title = element_blank())
```

```
## Warning in prettyNum(.Internal(format(x, trim, digits, nsmall, width, 3L, :
## 'big.mark' and 'decimal.mark' are both '.', which could be confusing
```

```
## Warning in st_point_on_surface.sfc(sf::st_zm(x)): st_point_on_surface may not
## give correct results for longitude/latitude data
```

```
## Warning in prettyNum(.Internal(format(x, trim, digits, nsmall, width, 3L, :
## 'big.mark' and 'decimal.mark' are both '.', which could be confusing
```

<img src="{{< blogdown/postref >}}index_files/figure-html/mapa-region-ohiggins-1.png" alt="" width="576" />

En este caso, agregamos también la función `geom_sf_text()` para agregar una capa a nuestro gráfico que contiene las **cifras** para cada comuna. 

Hay que tener en consideración que poner números o textos sobre mapas suele ser complejo, porque el mapa ya es denso visualmente, y agregarle texto puede hacer que se vuelva ilegible. Hay que tener especial cuidado en resolver situaciones como textos que pasan por encima de bordes en el mapa, que se ubican incorrectamente dentro de los polígonos, o que se sobreponen unos sobre otros debido a que los polígonos se ven muy pequeños dentro del mapa. Para evitar que los textos se superpongan puedes [usar `{ggrepel}`](/blog/ggrepel/), o revisar otras opciones para [poner etiquetas de texto sobre un mapa](/blog/mapas_sf/#etiquetas-de-texto-sobre-un-mapa).

{{< relacionada "/blog/mapas_sf/">}}


### Datos regionales

#### Obtener datos por web scraping

Para hacer el ejemplo de visualizar datos a nivel regional, nuevamente obtendremos datos a esta escala usando [web scraping](/blog/webscraping_rvest/). 

Obtendremos una tabla del **Producto Interno Bruto regional** desde el [sitio web del Banco Central de Chile.](https://si3.bcentral.cl/Siete/ES/Siete/Cuadro/CAP_CCNN/MN_CCNN76/CCNN2018_PIB_REGIONAL_N/637899740344107786)


``` r
library(rvest)

# dirección del sitio del banco central
url <- "https://si3.bcentral.cl/Siete/ES/Siete/Cuadro/CAP_CCNN/MN_CCNN76/CCNN2018_PIB_REGIONAL_N/637899740344107786"

# obtener tabla con datos del pib regional con web scraping
tabla_pib <- session(url) |> 
  read_html() |> 
  html_table(convert = FALSE)
```

{{< relacionada "/blog/web_scraping/">}}

Limpiamos los datos seleccionando las columnas que necesitamos, transformando la columna a tipo numérico, y filtrando las filas para quedar solamente con las que corresponden a las regiones de Chile:


``` r
datos_regiones <- tabla_pib[[1]] |> 
  janitor::clean_names() |> 
  select(region = serie, pib = x2023) |> 
  mutate(pib = str_remove_all(pib, "\\."),
         pib = as.numeric(pib)) |> 
  filter(str_detect(region, "Región"))

datos_regiones
```

```
## # A tibble: 16 × 2
##    region                                                 pib
##    <chr>                                                <dbl>
##  1 Región de Arica y Parinacota                          2262
##  2 Región de Tarapacá                                    7832
##  3 Región de Antofagasta                                28046
##  4 Región de Atacama                                     6211
##  5 Región de Coquimbo                                    9119
##  6 Región de Valparaíso                                 20607
##  7 Región Metropolitana de Santiago                    110770
##  8 Región del Libertador General Bernardo OHiggins      11979
##  9 Región del Maule                                     10654
## 10 Región de Ñuble                                       4008
## 11 Región del Biobío                                    17122
## 12 Región de La Araucanía                                7935
## 13 Región de Los Ríos                                    3601
## 14 Región de Los Lagos                                   9233
## 15 Región de Aysén del General Carlos Ibáñez del Campo   1502
## 16 Región de Magallanes y de la Antártica Chilena        2485
```

#### Crear columna de códigos regionales

Los datos que obtuvimos no contienen una variable con el [código único territorial](https://bastianolea.github.io/territorial/articles/codigos_unicos_territoriales.html) de las regiones. 

Los códigos de regiones son útiles para evitar problemas como cuando las regiones contienen o no las palabras _Región de_ o _Región del_ para cada región, si contienen tildes o no, si contienen abreviaciones o no, si contienen símbolos como _eñes_ o apóstrofes, etc. Todos estos problemas son resueltos por el uso del identificador numérico de las regiones.

{{< detalles "Sobre el uso actual de los códigos de regiones" >}}

Desde la promulgación de la _Ley 21.074 de Fortalecimiento de la Regionalización_, las regiones dejaron de denominarse con números romanos, y se nombran solamente por su nombre. Sin embargo, el [código numérico de las regiones](https://bastianolea.github.io/territorial/reference/as_codigo_region.html) se sigue usando como identificador oficial en muchas bases de datos, principalmente para evitar problemas de diferencias en los nombres de las regiones.

{{< /detalles >}}

{{< info "Para limpiar nombres de regiones y convertirlos en sus códigos únicos territoriales, usa la función [`limpiar_regiones()`](https://bastianolea.github.io/territorial/reference/limpiar_regiones.html) y luego [`as_codigo_region()`](https://bastianolea.github.io/territorial/reference/as_codigo_region.html) del [paquete `{territorial}`](https://bastianolea.github.io/territorial/)." >}}

Como el mapa que obtuvimos con el paquete `{chilemapas}` utiliza el código regional, en el _dataframe_ de nuestros datos que obtuvimos con scraping [crearemos una columna](/blog/r_introduccion/dplyr_mutate/) con `mutate()` y `case_when()` que contenga los mismos códigos regionales, asignados a cada región a partir de la coincidencia con los textos. Por ejemplo, si el texto del nombre de la región contiene la palabra _Arica_, se le asigna el código `15`. 

Esta forma de asignar los códigos regionales puede ser inexacta, pero es muy sencillo confirmar si es que la asignación de códigos funciona correctamente, y también siempre es posible utilizar [expresiones regulares en `{stringr}`](https://stringr.tidyverse.org/articles/regular-expressions.html) para hacer coincidencias más flexibles, como por ejemplo, coincidir una palabra con un código sin importar si la palabra tiene o no tilde, o está mal escrita.


``` r
library(stringr)

datos_regiones_2 <- datos_regiones |> 
  mutate(codigo_region = case_when(
    str_detect(region, "Arica") ~ 15,
    str_detect(region, "Tarapacá") ~ 1,
    str_detect(region, "Antofagasta") ~ 2,
    str_detect(region, "Atacama") ~ 3,
    str_detect(region, "Coquimbo") ~ 4,
    str_detect(region, "Valparaíso") ~ 5,
    str_detect(region, "Metropolitana") ~ 13,
    str_detect(region, "Libertador General") ~ 6,
    str_detect(region, "Maule") ~ 7,
    str_detect(region, "Ñuble") ~ 16,
    str_detect(region, "Biobío") ~ 8,
    str_detect(region, "Araucanía") ~ 9,
    str_detect(region, "Los Ríos") ~ 14,
    str_detect(region, "Los Lagos") ~ 10,
    str_detect(region, "Aysén") ~ 11,
    str_detect(region, "Magallanes") ~ 12
  )) |> 
  rename(nombre_region = region)
```

Sin embargo, la mejor forma de agregar códigos regionales a los datos sería con la función [`as_codigo_region()`](https://bastianolea.github.io/territorial/reference/as_codigo_region.html) del [paquete `{territorial}`](https://bastianolea.github.io/territorial/):


``` r
# install.packages("territorial", 
#                  repos = c("https://bastianolea.r-universe.dev",
#                            "https://cloud.r-project.org"))

library(territorial)

datos_regiones |> 
  rename(nombre_region = region) |> 
  limpiar_regiones(nombre_region) |> 
  mutate(codigo_region = as_codigo_region(nombre_region))
```

```
## ℹ Limpiando 16 nombres de región (16 son distintos)
```

```
## → Paso 1: confirmar regiones correctas
```

```
## ℹ De las 16 regiones distintas, ninguna tiene nombres totalmente correctos. Los siguientes pasos intentarán la limpieza
```

```
## → Paso 2: coincidencias por limpieza de texto
```

```
## ℹ A partir de la limpieza de texto, se limpiaron 13 de 16 regiones: Arica y Parinacota, Tarapacá, Antofagasta, Atacama, Coquimbo, Valparaíso, Metropolitana de Santiago, Ñuble, La Araucanía, Los Ríos y 3 comunas más
```

```
## → Paso 3: casos especiales
```

```
## ℹ Se encontraron 2 casos especiales: Aysén del General Carlos Ibáñez del Campo y Magallanes y de la Antártica Chilena
```

```
## → Paso 4: coincidencias aproximadas de texto
```

```
## ! Se encontraron 2 coincidencias para la región `l maule`: maule
```

```
## ! Se encontraron 2 coincidencias para la región `l biobio`: biobio
```

```
## ℹ Se limpiaron 3 de 3 regiones por medio de coincidencias aproximadas de texto: Libertador General Bernardo O'Higgins, Maule y Biobío
```

```
## → Conclusión de limpieza de regiones
```

```
## ✔ De las 16 regiones distintas, se limpiaron 16 en total (100%)
```

```
## # A tibble: 16 × 3
##    nombre_region                                pib codigo_region
##    <chr>                                      <dbl>         <dbl>
##  1 Arica y Parinacota                          2262            15
##  2 Tarapacá                                    7832             1
##  3 Antofagasta                                28046             2
##  4 Atacama                                     6211             3
##  5 Coquimbo                                    9119             4
##  6 Valparaíso                                 20607             5
##  7 Metropolitana de Santiago                 110770            13
##  8 Libertador General Bernardo O'Higgins      11979             6
##  9 Maule                                      10654             7
## 10 Ñuble                                       4008            16
## 11 Biobío                                     17122             8
## 12 La Araucanía                                7935             9
## 13 Los Ríos                                    3601            14
## 14 Los Lagos                                   9233            10
## 15 Aysén del General Carlos Ibáñez del Campo   1502            11
## 16 Magallanes y de la Antártica Chilena        2485            12
```

{{< paquete "Paquete `{territorial}`"
  "https://bastianolea.github.io/territorial/"
  "https://bastianolea.github.io/territorial/logo.png"
  "Herramientas para facilitar el procesamiento de datos de comunas y regiones de Chile con R, ofreciendo funciones para validación de comunas, limpiar nombres de comunas, ordenar regiones, y más." >}}


#### Unir datos con mapa

Luego de crear la variable de códigos regionales, podemos hacer la unión entre ambas tablas de datos, mapas y datos regionales, usando `left_join()`:


``` r
mapa_regiones_2 <- mapa_regiones |> 
  mutate(codigo_region = as.numeric(codigo_region)) |> 
  left_join(datos_regiones_2,
            by = join_by(codigo_region)) |> 
  relocate(geometry, .after = last_col()) # tirar columna al final

mapa_regiones_2
```

```
## # A tibble: 16 × 4
##    codigo_region nombre_region                     pib                  geometry
##            <dbl> <chr>                           <dbl>            <GEOMETRY [°]>
##  1             1 Región de Tarapacá               7832 POLYGON ((-69.93023 -21.…
##  2             2 Región de Antofagasta           28046 MULTIPOLYGON (((-68.0676…
##  3             3 Región de Atacama                6211 MULTIPOLYGON (((-71.5849…
##  4             4 Región de Coquimbo               9119 MULTIPOLYGON (((-70.5455…
##  5             5 Región de Valparaíso            20607 MULTIPOLYGON (((-71.3383…
##  6             6 Región del Libertador General…  11979 POLYGON ((-71.5477 -34.8…
##  7             7 Región del Maule                10654 POLYGON ((-70.41724 -35.…
##  8             8 Región del Biobío               17122 MULTIPOLYGON (((-73.5346…
##  9             9 Región de La Araucanía           7935 MULTIPOLYGON (((-73.3530…
## 10            10 Región de Los Lagos              9233 MULTIPOLYGON (((-73.1691…
## 11            11 Región de Aysén del General C…   1502 MULTIPOLYGON (((-75.4175…
## 12            12 Región de Magallanes y de la …   2485 MULTIPOLYGON (((-70.3556…
## 13            13 Región Metropolitana de Santi… 110770 POLYGON ((-70.47405 -33.…
## 14            14 Región de Los Ríos               3601 MULTIPOLYGON (((-73.3950…
## 15            15 Región de Arica y Parinacota     2262 POLYGON ((-69.07223 -19.…
## 16            16 Región de Ñuble                  4008 POLYGON ((-72.38553 -36.…
```

#### Visualizar datos regionales

Finalmente, visualizamos los datos en un mapa regional de la misma forma que lo hicimos con los mapas comunales. Esta vez, el mapa y los datos vienen en una fila por región, con la variable `geometry` que contiene la geometría del polígono regional. Por tanto, el código es exactamente el mismo, y solamente cambia el _dataframe_ que usamos para generar el gráfico:
  

``` r
mapa_regiones_2 |> 
  st_as_sf() |> # asignar geometría
  ggplot() + # gráfico
  aes(fill = pib) +
  geom_sf(linewidth = 0.08, color = "#DEC6EF") + # capa geométrica
  scale_fill_distiller(type = "seq", palette = 11,
                       labels = label_comma(big.mark = ".")) +
  scale_x_continuous(breaks = seq(-76, -65, length.out = 3) |> floor()) +
  coord_sf(expand = FALSE, xlim = c(-77, -65)) + # recortar coordenadas
  theme(legend.key.width = unit(3, "mm"))
```

```
## Warning in prettyNum(.Internal(format(x, trim, digits, nsmall, width, 3L, :
## 'big.mark' and 'decimal.mark' are both '.', which could be confusing
```

<img src="{{< blogdown/postref >}}index_files/figure-html/mapa-pib-regiones-1.png" alt="" width="288" />

----

Visualizar datos geográficamente es una herramienta de comunicación y análisis de datos muy potente. Personalmente, encuentro que el potencial de la visualización de datos en mapas va mucho más allá de simplemente mapear una variable a un territorio: está en **incentivar que el público analice el mapa en relación a todo el conjunto de conocimientos que tenemos sobre el espacio que habitamos, sus características sociales, y las desigualdades distribuidas en el territorio.** 

{{< etiqueta "mapas" >}}

{{< cafecito >}}

