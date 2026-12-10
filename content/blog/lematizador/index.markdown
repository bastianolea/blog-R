---
title: "`lematizador`: reduce palabras del español a su forma base"
author: Bastián Olea Herrera
date: '2026-12-10'
slug: []
categories:
  - Paquetes
tags:
  - paquetes
  - análisis de texto
  - texto
draft: true
format:
  hugo-md:
    output-file: index
    output-ext: md
execute:
  message: false
  warning: false
excerpt: "La lematización es el proceso de reducir una palabra _flexionada_ o _conjugada_ a su forma base, o _lema_, que es la forma que aparece como entrada en un diccionario. Sirve para agrupar todas las formas de una misma palabra. La función `lematizar()` convierte una o varias palabras (por ejemplo, *fueron*) en su _lema_ (*ser*)."
links:
  - icon: file-code
    icon_pack: fas
    name: Paquete
    url: https://bastianolea.github.io/lematizador/
---




<a href="https://bastianolea.github.io/lematizador/"><img src="hex-featured.png" align="right" height="180" alt="lematizador website" /></a>

Un lematizador sencillo para el español en R: la función `lematizar()` convierte una o varias palabras (por ejemplo, *fueron*) en su _lema_ (*ser*).

La **lematización** es el proceso de reducir una palabra _flexionada_ o _conjugada_ a su forma base, o _lema_, que es la forma que aparece como entrada en un diccionario. Sirve para **agrupar todas las formas de una misma palabra.**

El funcionamiento se basa en los [diccionarios de Wordkers](https://datos.wordkers.com/formas/) (CC BY 4.0), procesados en R y usados para buscar los lemas de cada palabra. Wordkers también ofrece [una API para lematizar](https://apifront.wordkers.com/#morfologia-lematizar) así como también [muchas otras APIs sobre léxico, fonética, diccionario, morfología, y más ](https://apifront.wordkers.com).

## Ejemplos

Los verbos se reducen al infinitivo:


``` r
lematizar("comiendo")
```

```
## [1] "comer"
```

Los plurales se convierten en singulares:


``` r
lematizar("gatos")
```

```
## [1] "gato"
```

Los participios se reducen al infinitivo:


``` r
lematizar("dicho")
```

```
## [1] "decir"
```

Los superlativos se reducen a su forma base:


``` r
lematizar("riquísimo")
```

```
## [1] "rico"
```


## Instalación

Puedes instalarlo desde [R-Universe](https://bastianolea.r-universe.dev/territorial):

```r
install.packages("lematizador", 
                 repos = c("https://bastianolea.r-universe.dev",
                           "https://cloud.r-project.org"))
```

O instalarlo desde GitHub:

```r
# install.packages("pak")
pak::pak("bastianolea/lematizador")
```

Luego carga el paquete en R para usarlo:


``` r
library(lematizador)
```

## Uso del lematizador

### Lematizar una palabra


``` r
lematizar("fueron")
```

```
## [1] "ser"
```

### Varias palabras

`lematizar()` trabaja con vectores:


``` r
lematizar(c("decidieron", "pobladores", "casas", "pertenecían"))
```

```
## [1] "decidir"    "poblador"   "casa"       "pertenecer"
```

La función limpia mayúsculas y espacios sobrantes, y los `NA` se conservan:


``` r
lematizar(c("Fueron", "  Días ", NA, "HORRIBLES"))
```

```
## [1] "ser"      "día"      NA         "horrible"
```

### Palabras desconocidas

Si una palabra no está en la tabla, recibes un aviso. Por defecto se devuelve la palabra original (en minúsculas):


``` r
lematizar(c("comieron", "sopaipletos"))
```

```
## Warning: 1 palabra sin lema: sopaipletos
```

```
## [1] "comer"       "sopaipletos"
```

### Lematizar un texto

Para lematizar las palabras de un corpus de texto, primero hay que separarlo en palabras o _tokens_ con paquetes como [`tidytext`](https://juliasilge.github.io/tidytext/). El texto es un extracto del [poema *150.000.000*, de Vladimir Mayakovski](https://ciudadseva.com/texto/150-000-000/).


``` r
library(dplyr)
library(tidytext)
library(stopwords)

texto <- "Arrasados los vestigios,
          un mito nuevo se impondrá en el mundo.
          Romperemos con el pie la barrera del tiempo.
          Miles de arcoiris colorearán el cielo.
          En un mundo nuevo se abrirán
          las rosas y los sueños ensuciados por las rimas.
          Todo estará hecho
          para el placer
          de los niños grandes que somos.
          Inventaremos
          rosas nuevas,
          rosas de capitales con pétalos de plazas."

lematizado <- tibble(texto) |>
  unnest_tokens(output = palabra, input = texto) |>
  filter(!palabra %in% stopwords("spanish")) |>
  mutate(lema = lematizar(palabra))

lematizado
```

```
## # A tibble: 32 × 2
##    palabra    lema    
##    <chr>      <chr>   
##  1 arrasados  arrasar 
##  2 vestigios  vestigio
##  3 mito       mito    
##  4 nuevo      nuevo   
##  5 impondrá   imponer 
##  6 mundo      mundo   
##  7 romperemos romper  
##  8 pie        pie     
##  9 barrera    barrera 
## 10 tiempo     tiempo  
## # ℹ 22 more rows
```

Con las palabras lematizadas, ahora distintas inflexiones o conjugaciones de palabras se habrán reducido a su _lema_, y por ende los conteos de palabras serán más representativos. En este ejemplo, las palabras _nuevo_ y _nueva_ se colapsan en _nuevo:_


``` r
lematizado |>
  count(lema, sort = TRUE)
```

```
## # A tibble: 27 × 2
##    lema         n
##    <chr>    <int>
##  1 nuevo        3
##  2 rosa         3
##  3 mundo        2
##  4 abrir        1
##  5 arcoiris     1
##  6 arrasar      1
##  7 barrera      1
##  8 capital      1
##  9 cielo        1
## 10 colorear     1
## # ℹ 17 more rows
```

### Cobertura

Para verificar cuántas palabras podría lematizar el diccionario, usa la función `cobertura()` indicando la columna con las palabras, o el vector de palabras:


``` r
lematizado |>
  cobertura(palabra)
```

```
## # A tibble: 1 × 3
##   tokens cubiertos cobertura
##    <int>     <int> <chr>    
## 1     32        32 100%
```


## Fuentes

El diccionario de lemas y formas del castellano proviene de [Wordkers](https://wordkers.com), quienes solidariamente proveen su trabajo bajo licencia [Creative Commons](https://creativecommons.org/licenses/by/4.0/deed.es), la cual reproducimos en este proyecto.

