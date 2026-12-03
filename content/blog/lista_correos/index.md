---
title: Lista de correos con novedades de R
subtitle: Suscríbete para estar al día con mis tutoriales y recibir noticias y novedades de R!
author: Bastián Olea Herrera
date: '2026-12-03'
slug: []
categories: []
tags:
  - blog
format:
  hugo-md:
    output-file: index
    output-ext: md
execute:
  message: false
  warning: false
excerpt: Creé una lista de correos hecha con R para que puedas recibir novedades y noticias de R mensualmente en tu correo. Si te interesa  [Suscríbete!](https://bastianolea-lista-correos.share.connect.posit.cloud/)
links:
  - icon: envelope
    icon_pack: fas
    name: Suscríbete
    url: https://bastianolea-lista-correos.share.connect.posit.cloud/
---

Me gusta recibir correos con noticias y novedades sobre R [(aquí te recomiendo varias listas de correo sobre R)](https://bastianolea.github.io/aprende_r/#listas-de-correo), así que quise **hacer mi propia lista de correos** para que recibas mis tutoriales y otras cositas interesantes que voy encontrando!

Obviamente la lista **funciona 100% con R**: consta de una [aplicación Shiny](https://bastianolea-lista-correos.share.connect.posit.cloud/) para suscribirse o desuscribirse, y un [proyecto de R](https://github.com/bastianolea/lista_correos) que obtiene los correos suscritos [desde una base de datos](/blog/db_supabase), y luego [genera los correos con `blastula`](https://rstudio.github.io/blastula/index.html) y los envía en masa.

{{< boton "Suscríbete a la lista de correos" "https://bastianolea-lista-correos.share.connect.posit.cloud/" "fas fa-envelope" >}}

{{< boton "Salirse de la lista de correos" "https://bastianolea-lista-correos.share.connect.posit.cloud/?modo=desuscribir" "fas fa-square-xmark" >}}

Voy a enviar correos con frecuencia **mensual**, y nunca usaré los correos suscritos para ningún otro fin que no sea la lista de correos.