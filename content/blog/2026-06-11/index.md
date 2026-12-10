---
title: Analizar texto desde archivos PDF con R
subtitle: Ejemplo de análisis de texto básico con una tesis de sociología
author: Bastián Olea Herrera
date: '2026-12-10'
slug: []
draft: false
categories: []
tags:
  - texto
  - análisis de texto
  - ciencias sociales
  - gráficos
format:
  hugo-md:
    output-file: index
    output-ext: md
excerpt: >-
  En esta publicación veremos cómo cargar documentos PDF con R para poder
  obtener todo su texto y realizar distintos tipos de análisis sobre ellos, como
  conteo de frecuencia de conceptos, entre otros.
links:
  - icon: registered
    icon_pack: fas
    name: pdftools
    url: https://docs.ropensci.org/pdftools/
  - icon: registered
    icon_pack: fas
    name: lematizador
    url: https://bastianolea.github.io/lematizador/
---


Para analizar contenido de texto, usualmente necesitamos leer archivos PDF. En R esto se puede hacer con varios paquetes, entre ellos [`tabulapdf`](https://docs.ropensci.org/tabulapdf/) y [`pdftools`](https://docs.ropensci.org/pdftools/). En este tutorial leeremos un documento real con `pdftools` y procesaremos su texto con algunas técnicas de [análisis de texto con R](/tags/análisis-de-texto/).

Como ejemplo, usaremos un documento de ~100 páginas: [mi tesis de Magíster en Sociología](https://bastimapache.cl/posts/2019/2019-01-29-tesis-magister-estigmatizacion-gordura-salud-apariencia/), titulada ***Elementos teóricos y conceptuales en torno a la estigmatización social de las corporalidades gordas***.

{{< icono "circle-down" >}} Podemos **descargar** el documento directamente desde R:

``` r
url <- "https://www.bastimapache.cl/posts/2019/2019-01-29-tesis-magister-estigmatizacion-gordura-salud-apariencia/tesis_magister_bastian_olea_estigmatizacion_gordura_salud_apariencia.pdf"

# descargar archivo
download.file(url, "documento.pdf")
```

Aparecerá `documento.pdf` en la carpeta de nuestro [proyecto de R](/blog/r_introduccion/proyectos/). Si no, puedes [descargar manualmente el archivo aquí.](https://bastimapache.cl/posts/2019/2019-01-29-tesis-magister-estigmatizacion-gordura-salud-apariencia/tesis_magister_bastian_olea_estigmatizacion_gordura_salud_apariencia.pdf)

## Cargar un PDF con R

Instalamos [`pdftools`](https://docs.ropensci.org/pdftools/) en nuestro equipo:

``` r
install.packages("pdftools")
```

Luego cargamos el paquete:

``` r
library(pdftools)
```

Ahora la leemos un archivo PDF desde R con la función `pdf_text()`:

``` r
paginas <- pdf_text("documento.pdf")
```

Los documentos PDF se cargan a R como un [vector de texto](/blog/r_introduccion/r_basico/#vectores), donde cada elemento del vector es una **página del documento**.

Veamos cuántas páginas tiene el PDF:

``` r
length(paginas)
```

    [1] 104

Podemos elegir una página seleccionando el elemento por su posición con corchetes. Por ejemplo, la página 8 de mi tesis:

``` r
paginas[8]
```

    [1] "La estigmatización de las corporalidades gordas produce graves consecuencias simbólicas,\nsociales, y psicológicas para las personas marcadas por este estigma, al volverlas víctimas\nde actitudes, creencias y estereotipos negativos, que a su vez producen discriminación y\ndesigualdades interpersonales y económicas entre sus miembros (Crocker et al., 1989, p.\n609). Las corporalidades gordas son percibidas e interpretadas por la sociedad de manera\neminentemente negativa, como lo demuestran diversas reseñas de estudios empíricos (ver\nPuhl y Brownell, 2001, 2003; Puhl y Heuer, 2009; Rothblum, 1992). Ello deriva en la atri-\nbución de significados negativos a los sujetos gordos en función de sus cuerpos, mediante\nla asociación simbólica entre la gordura y las características imputadas. A partir de estas\natribuciones, se forman prejuicios que devienen en formas de discriminación laboral, de\ningresos, educacional, y en los servicios de salud (Carr y Friedman, 2005; Maranto y Ste-\nnoien, 2000; Paul y Townsend, 1995; Puhl y Brownell, 2001; Roehling et. al, 2007; Roth-\nblum et. al, 1990; Solovay, 2000). Esta discriminación adquiere características similares a\nlas del clasismo (Energici et al., 2017). La estigmatización da lugar a la experiencia de\ndesacreditación, atribuciones negativas, percepción de ilegitimidad, y devaluación de su\nidentidad social (Kurzban y Leary, 2001, p. 188). El estigma de la gordura y sus múltiples\nefectos degrada la calidad de vida de los individuos tanto física como psicológicamente\n(Kushner y Foster, 2000). La exposición frecuente a la estigmatización de la gordura se\nasocia a una imagen corporal pobre, baja autoestima, y otras aflicciones psicológicas (An-\nnis, Cash, y Hrabosky, 2004; Friedman et. al, 2002).\n\nEn consecuencia, las personas obesas son más propensas al aislamiento social (Cahnman,\n1968, p. 295; Haines et. al, 2008; Halpern et. al, 1999), y tienen mayores probabilidades de\nsufrir depresión, experimentar ideas suicidas y llevar a cabo intentos de suicidio (Carpenter\net. al, 2000; Sjöberg, Nilsson, y Leppert, 2005), particularmente cuando son víctimas de\nburlas basadas en su peso (Eisenberg et. al, 2003).\n\nTodas estas consecuencias de la construcción social negativa de las corporalidades gordas,\ncondensadas en el estigma que las gatilla, generan la necesidad de una investigación que\npretenda comprender los procesos subyacentes a la existencia de la estigmatización social\nde las corporalidades gordas.\n\n\n\n\n                                              !4\n"

Para que el texto anterior sea legible, [usamos el paquete `stringr`](/blog/stringr_texto/) para hacer saltos de líneas y borrar los cortes de palabras:

``` r
library(stringr)

# paginas[73]
# paginas[81]
paginas[8] |> 
  str_remove_all("-\n") |> 
  str_wrap(64) |> 
  str_trunc(1024) |> 
  cat()
```

    La estigmatización de las corporalidades gordas produce graves
    consecuencias simbólicas, sociales, y psicológicas para las
    personas marcadas por este estigma, al volverlas víctimas de
    actitudes, creencias y estereotipos negativos, que a su vez
    producen discriminación y desigualdades interpersonales y
    económicas entre sus miembros (Crocker et al., 1989, p. 609).
    Las corporalidades gordas son percibidas e interpretadas por la
    sociedad de manera eminentemente negativa, como lo demuestran
    diversas reseñas de estudios empíricos (ver Puhl y Brownell,
    2001, 2003; Puhl y Heuer, 2009; Rothblum, 1992). Ello deriva
    en la atribución de significados negativos a los sujetos gordos
    en función de sus cuerpos, mediante la asociación simbólica
    entre la gordura y las características imputadas. A partir
    de estas atribuciones, se forman prejuicios que devienen en
    formas de discriminación laboral, de ingresos, educacional,
    y en los servicios de salud (Carr y Friedman, 2005; Maranto y
    Stenoien, 2000; Paul y Townsend, 1995; Puhl ...

{{< relacionada "/blog/stringr_texto/" >}}

## Procesar documentos de texto con R

Para analizar el texto, conviene organizar el documento por páginas dentro de un *dataframe*. Aprovechamos de excluir páginas que no nos interesen, en este caso índices y las páginas de bibliografía.

``` r
library(dplyr)
library(stringr)

# limpiar páginas
documento <- tibble(cuerpo = paginas) |> # pasar vector a columna `cuerpo`
  mutate(pagina = 1:n()) |> # crear numeración de páginas
  filter(pagina >= 5  & pagina < 84) |> # filtrar páginas
  # unir palabras cortadas con guiones
  mutate(cuerpo = str_remove_all(cuerpo, "-\n")) |> 
  # limpieza mínima
  mutate(cuerpo = str_trim(cuerpo)) |> 
  mutate(cuerpo = str_squish(cuerpo)) |> 
  mutate(cuerpo = str_replace_all(cuerpo, "\n", " "))

documento
```

    # A tibble: 79 × 2
       cuerpo                                                                 pagina
       <chr>                                                                   <int>
     1 Somos las hipervisibles invisibles, la doble moral y tu hipocresía, l…      5
     2 alimenticios, y millonarios mercados construidos sobre la inseguridad…      6
     3 Estigma Por estigma nos referimos a la posesión de un determinado atr…      7
     4 La estigmatización de las corporalidades gordas produce graves consec…      8
     5 Pregunta y objetivos de la investigación El desarrollo de una investi…      9
     6 El objetivo general de la presente investigación es comprender los pr…     10
     7 (b) capítulos de libros de índole académica o directamente relacionad…     11
     8 Marco conceptual Esta sección desarrolla preliminarmente un marco con…     12
     9 Al conceptualizar el cuerpo gordo, nos enfrentamos a la dificultad de…     13
    10 Campos, 2011, citadas/os en Land, 2018, p. 78), añadiendo una cierta …     14
    # ℹ 69 more rows

Ahora que tenemos un *dataframe* con texto (separado en páginas), *tokenizaremos* el texto en palabras con [`tidytext`](https://juliasilge.github.io/tidytext/), eliminando las *stopwords* o palabras vacías con el paquete [`stopwords`](https://cran.r-project.org/web/packages/stopwords/readme/README.html):

``` r
library(tidytext)
library(stopwords)

# tokenizar a palabras
palabras <- documento |> 
  unnest_tokens(input = cuerpo,
                output = palabra, 
                token = "words") |> 
  # filtrar stopwords
  filter_out(palabra %in% stopwords("spanish")) |> 
  filter(nchar(palabra) > 3)

palabras
```

    # A tibble: 15,346 × 2
       pagina palabra      
        <int> <chr>        
     1      5 hipervisibles
     2      5 invisibles   
     3      5 doble        
     4      5 moral        
     5      5 hipocresía   
     6      5 crítica      
     7      5 moral        
     8      5 estética     
     9      5 disfrazada   
    10      5 salud        
    # ℹ 15,336 more rows

Obtuvimos un *dataframe* de 15346 palabras, de las cuales 4260 son únicas. Cada fila representa una palabra, junto a la página del documento en que aparece.

Si queremos o necesitamos, podríamos ir haciendo la *tokenización* por pasos, para pasar desde páginas a párrafos, luego a líneas, y finalmente a palabras. Así preservamos el **contexto** en que se encuentra cada palabra. Pero eso se escapa a este tutorial!

## Conteo de palabras más frecuente

Como tenemos una columna con todas las palabras del documento, usamos `count()` para contar las veces que se repite cada una:

``` r
conteo <- palabras |> 
  count(palabra) |> 
  arrange(desc(n))
```

Luego podemos hacer un gráfico sencillo para ver las palabras más frecuentes:

{{< detalles "Ver código del tema de los gráficos" >}}

``` r
library(ggplot2)

theme_set(
  theme_grey(paper = "#EAD2FA", 
             ink = "#553A74", 
             accent = "#9069C0",
             base_family = "Atkinson Hyperlegible")
)
```

{{< /detalles >}}

``` r
library(ggplot2)
library(forcats)

conteo |> 
  slice_max(n = 16, n) |> 
  mutate(palabra = fct_reorder(palabra, n)) |> 
  ggplot() +
  aes(x = n, y = palabra) +
  geom_col() +
  geom_text(
    aes(label = n),
    hjust = 1.3, color = "white",
  ) +
  scale_x_continuous(expand = expansion(c(0.01, 0.1))) +
  labs(x = "Frecuencia", y = "Palabras") +
  theme(axis.ticks.y = element_blank())
```

<img loading="lazy" src="index.markdown_strict_files/figure-markdown_strict/grafico_conteo-1.png" width="768" />

Vemos que las palabras más frecuentes dicen relación directa con lo descrito en el título de [la tesis](https://bastimapache.cl/posts/2019/2019-01-29-tesis-magister-estigmatizacion-gordura-salud-apariencia/), pero también se asoman conceptos como *sujetos*, *significado* y *discurso*, que podrían indicar cierta estrategia para tratar la temática.

{{< relacionada "/blog/nubes_de_palabras/" >}}

### Lematización de palabras

En el gráfico anterior vemos que hay **palabras muy similares** que se cuentan por separado, por ejemplo las dos mayoritarias: *cuerpo* y *cuerpos*, que lógicamente deberían sumarse.

Para **agrupar** distintas conjugaciones o inflexiones de palabras se utiliza la **lematización**, que es la técnica para obtener el *lema* o forma base de cada palabra.

En R hay muchas formas de hacerlo. Usaremos el [paquete `lematizador` para lematizar las palabras](https://bastianolea.github.io/lematizador/). Puedes instalarlo con:

``` r
install.packages("lematizador", 
                 repos = c("https://bastianolea.r-universe.dev",
                           "https://cloud.r-project.org"))
```

{{< relacionada "/blog/lematizador/" >}}

Ahora lematizamos las palabras con la función `lematizar()`, y reintentamos el conteo y visualización de frecuencia de *lemas*:

``` r
library(lematizador)

lematizadas <- palabras |> 
  mutate(lema = lematizar(palabra))
```

    Warning: There was 1 warning in `mutate()`.
    ℹ In argument: `lema = lematizar(palabra)`.
    Caused by warning:
    ! 438 palabras sin lema: hipervisibles, piñeyro, allon, 1982, carr, friedman,
    2005, dejong, 1980, garner y 428 más.

Veamos cómo cambian las palabras al lematizarlas:

``` r
lematizadas |> 
  filter(palabra != lema)
```

    # A tibble: 6,280 × 3
       pagina palabra       lema     
        <int> <chr>         <chr>    
     1      5 invisibles    invisible
     2      5 crítica       crítico  
     3      5 estética      estético 
     4      5 disfrazada    disfrazar
     5      5 ojos          ojo      
     6      5 quieres       querer   
     7      5 existan       existir  
     8      5 existimos     existir  
     9      5 vamos         ir       
    10      5 eminentemente eminente 
    # ℹ 6,270 more rows

Vemos que se eliminan ciertas inflexiones, los plurales se vuelven singulares, y las conjugaciones de verbos cambial a su forma infinitiva.

``` r
lematizadas |> 
  # conteo de frecuencia
  count(lema) |> 
  arrange(desc(n)) |> 
  slice_max(n = 12, n) |>  
  mutate(lema = fct_reorder(lema, n)) |> 
  # gráfico de barras
  ggplot() +
  aes(x = n, y = lema) +
  geom_col() +
  geom_text(
    aes(label = n),
    hjust = 1.3, color = "white",
  ) +
  scale_x_continuous(expand = expansion(c(0.01, 0.1))) +
  labs(x = "Frecuencia", y = "Palabras lematizadas") +
  theme(axis.ticks.y = element_blank())
```

<img loading="lazy" src="index.markdown_strict_files/figure-markdown_strict/unnamed-chunk-11-1.png" width="768" />

Gracias a la lematización, palabras que apuntan a un mismo origen se redicen a su forma básica, **disminuyendo la variedad léxica**, y por consiguiente mejorando los conteos.

{{< icono "lightbulb" >}} Podemos seguir mejorando esta agrupación, por ejemplo indicando que *corporalidad* podría significar lo mismo que *corporal*, si nos resulta pertinente.

## Visualizar conceptos clave según su ubicación y densidad

Como al cargar el documento PDF obtuvimos el texto separado en páginas, elijamos algunos conceptos clave y visualicémolos en un gráfico donde el eje horizontal sean las **páginas del documento** y la altura la **distribución de los conceptos** en el texto:

``` r
library(ggplot2)

lematizadas |> 
  # filtrar conceptos
  filter(palabra %in% c("cuerpo", "salud", "medicina", "belleza")) |> 
  # gráfico de densidad
  ggplot() +
  aes(x = pagina, fill = palabra, color = palabra) +
  geom_density(alpha = 0.6) +
  scale_fill_brewer(palette = "Set2", aesthetics = c("fill", "color")) +
  scale_x_continuous(expand = expansion(0)) +
  scale_y_continuous(expand = expansion(c(0, 0.1))) +
  guides(y = guide_none()) +
  labs(x = "Páginas de la tesis", y = "Densidad de presencia de los conceptos", 
       fill = "Concepto", color = "Concepto")
```

<img loading="lazy" src="index.markdown_strict_files/figure-markdown_strict/unnamed-chunk-12-1.png" width="768" />

Podemos ver que hay conceptos como *cuerpo* y *salud* que son transversales al documento, aunque el primero es más denso en la primera mitad del texto, y el segundo al final del texto. Además notamos que los otros dos conceptos, *belleza* y *medicina*, son más frecuentes en dos partes marcadas del texto, que corresponden a los capítulos en que se profundiza en cada uno.

{{< relacionada "/blog/inteligencia_artificial_mall/" >}}
{{< etiqueta "análisis de texto" >}}
