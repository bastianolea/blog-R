---
title: Plantilla de reporte Quarto de regiones y comunas de Chile
author: Bastián Olea Herrera
date: '2026-12-15'
slug: []
categories: []
tags:
  - Chile
  - Quarto
  - loops
  - automatización
  - reportes
draft: false
format:
  hugo-md:
    output-file: index
    output-ext: md
execute:
  message: false
  warning: false
excerpt: Este documento Quarto genera un reporte de texto HTML con títulos por cada región, y subtítulos por cada comuna, con un índice interactivo para navegar datos de regiones y comunas de Chile. Sirve como plantilla para tus propios [reportes generados con _loops_.](/blog/quarto_loop/)
links:
  - icon: file-code
    icon_pack: fas
    name: Código
    url: https://github.com/bastianolea/quarto_loop_regiones
---


{{< imagen "reporte_quauarto_regiones_comunas_featured.png" >}}
{{< bajada "Reporte Quarto con títulos por región y comuna, creado con R" >}}

Al igual como [hace unos días compartí una plantilla de aplicación Shiny](/blog/2026-11-19/) con un selector de regiones y comunas de Chile, esta vez comparto una **plantilla de [reporte Quarto](/tags/quarto)** que genera un título por cada región del país, y dentro de ellas, un subtítulo por cada comuna.

{{< info "Si no sabes hacer reportes con Quarto y R, [revisa este tutorial!](/blog/quarto_reportes/)" >}}

El reporte se genera [con un loop](/blog/r_introduccion/r_intermedio/#bucles) por regiones, que dentro de sí tiene un loop por comunas. En cada uno de estos pasos, va emitiendo el contenido para el reporte (los títulos, subtítulos y otros elementos) [tal como se explica en este tutorial.](/blog/quarto_loop/)

{{< relacionada "/blog/quarto_loop/" >}}

Usando esta plantilla, podrás generar [reportes de datos](/blog/quarto_reportes/) para todas las comunas del país editando el código en el loop interno!

Incluye dos reportes: un [reporte simple](https://github.com/bastianolea/quarto_loop_regiones/blob/main/reporte_simple.qmd), que solo imprime títulos por cada región, y dentro de ella subtítulos por comuna, y un [reporte con datos y gráficos](https://github.com/bastianolea/quarto_loop_regiones/blob/main/reporte_grafico.qmd), que genera textos a partir de [datos de población de cada comuna](https://bastianolea.github.io/poblador/), así como un pequeño gráfico por comuna.

{{< boton "Ver código" "https://github.com/bastianolea/quarto_loop_regiones" "fas fa-file-download" >}}

## Explicación

El loop del `reporte_simple.qmd` se ve así:


````r
```{r loop}
#| output: asis
#| warning: false

walk(
  regiones(),
  \(region) {
    
    # título de la región
    pandoc.header(region, 2)
    
    # comunas de la región
    comunas <- obtener_comunas(region)
    
    walk(
      comunas,
      \(comuna) {
        
        # subtítulo de la comuna
        pandoc.header(comuna, 3)
        
        pandoc.p(
          glue("Datos de la comuna de _{comuna}_.")
        )
        
      })
    
  })
```
````

Como vemos, se usan dos loops `purrr::walk()`:

1. El primer loop va _por cada_ [`region()`](https://bastianolea.github.io/territorial/reference/regiones.html), que es una función del [paquete `territorial`](https://bastianolea.github.io/territorial/) que contiene los nombres de las regiones de Chile. 
2. En cada región, obtiene las comunas de la misma con la función [`obtener_comunas()`](https://bastianolea.github.io/territorial/reference/obtener_comunas.html) de [`territorial`](https://bastianolea.github.io/territorial/)
3. Luego hace un segundo loop _por cada una de las comunas_ de la región del loop superior. Es decir, un loop dentro de un loop 😵‍💫
4. En este loop interno, por cada comuna imprime su nombre, y un texto simple.

Así queda el reporte simple:

{{< imagen "reporte_quarto_regiones_comunas_chile_simple.png" >}}

El loop del [archivo `reporte_grafico.qmd`](https://github.com/bastianolea/quarto_loop_regiones/blob/main/reporte_grafico.qmd) es idéntico, solamente que se agrega un texto que contiene la población de cada comuna usando la función [`obtener_poblacion()`](https://bastianolea.github.io/poblador/reference/obtener_poblacion.html) del [paquete `poblador` de R](https://bastianolea.github.io/poblador/), así como un [gráfico simple con `ggplot2`](/blog/ggplot2) a partir de la población de las comunas del país.


## Dependencias

Para ambos reportes se necesita mi [paquete de R `territorial`](https://bastianolea.github.io/territorial/), que incluye las funciones `regiones()`, `comunas()`, y `obtener_comunas()`, entre otras.

{{< paquete "Paquete `{territorial}`"
  "https://bastianolea.github.io/territorial/"
  "https://bastianolea.github.io/territorial/logo.png"
  "Herramientas para facilitar el procesamiento de datos de comunas y regiones de Chile con R, ofreciendo funciones para validación de comunas, limpiar nombres de comunas, ordenar regiones, y más." >}}
  
Puedes instalarlo en R así:

```r
install.packages("territorial", 
                 repos = c("https://bastianolea.r-universe.dev",
                           "https://cloud.r-project.org"))
```

Para el reporte con gráfico se requiere [mi otro paquete de R, `poblador`](https://bastianolea.github.io/poblador/), que con su función `obtener_poblacion()` te entrega la población de cualquier comuna o región de Chile con tan sólo indicar su nombre.

{{< paquete "Paquete `{poblador}`"
  "https://bastianolea.github.io/poblador/"
  "https://bastianolea.github.io/poblador/logo.png"
  "Datos de población para Chile y funciones para agregar datos poblacionales fácilmente a otras tablas de datos." >}}

Puedes instalarlo en R así:

```r
install.packages("poblador", 
                 repos = c("https://bastianolea.r-universe.dev",
                           "https://cloud.r-project.org"))
```

----

Revisa el [repositorio](https://github.com/bastianolea/quarto_loop_regiones) de esta plantilla Quarto, [clónala desde RStudio](/blog/tutorial_github/#clonar-un-repositorio-con-código-de-r-desde-github), y úsalo para facilitar tus reportes con R!

{{< etiqueta "quarto" >}}

{{< relacionada "/blog/quarto_loop/" "Tutorial en mayor profundidad" >}}