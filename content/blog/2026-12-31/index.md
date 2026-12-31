---
title: "Novedades del paquete `territorial`"
subtitle: "Nuevas y mejores funciones para validar y limpiar datos comunales y regionales de Chile"
author: Bastián Olea Herrera
date: '2026-12-31'
slug: []
categories: []
tags:
  - Chile
  - paquetes
  - noticias
draft: true
format:
  hugo-md:
    output-file: index
    output-ext: md
execute:
  message: false
  warning: false
excerpt: "`territorial` es un paquete de R creado para quienes trabajan con datos municipales, comunales y regionales de Chile. Aquí presento algunas de las funciones principales, y algunas de las nuevas que he añadido en las últimas semanas!"
links:
  - icon: registered
    icon_pack: fas
    name: Paquete
    url: https://bastianolea.github.io/territorial
---

`territorial` es un paquete de R creado para quienes trabajan con datos municipales, comunales y regionales de Chile.

Lo creé porque diariamente trabajo con datos sociales sobre comunas de Chile, y se repiten problemas como: comunas mal escritas, regiones desordenadas, datos públicos de baja calidad, y la necesidad constante de andar cruzando miles de tablas.

Aquí presento algunas de las funciones principales, y algunas de las nuevas que he añadido en las últimas semanas!

{{< imagen "territorial_1_featured.png" >}}
{{< bajada "Funciones principales del paquete" >}}

{{< imagen "territorial_2.png" >}}
{{< bajada "Nuevas funciones del paquete" >}}

{{< imagen "territorial_3.png" >}}
{{< bajada "Ejemplo de la función `limpiar_comunas()`" >}}


Instálalo en tu R:

```r
install.packages(
  "territorial", 
  repos = c("https://bastianolea.r-universe.dev",
            "https://cloud.r-project.org"))
```

[Más información en la página de documentación del paquete!](https://bastianolea.github.io/territorial)

Si te interesa, puedes leer el [registro de cambios (_changelog_) completo aquí.](https://bastianolea.github.io/territorial/news/index.html)
