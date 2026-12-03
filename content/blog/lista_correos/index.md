---
title: Lista de correos con novedades de R
subtitle: Suscríbete para estar al día con mis tutoriales y recibir noticias y novedades de R!
author: Bastián Olea Herrera
date: '2026-12-03'
slug: []
categories: []
tags:
  - blog
  - shiny
  - aplicaciones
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
  - icon: github
    icon_pack: fab
    name: Código
    url: https://github.com/bastianolea/lista_correos
---

Me gusta recibir correos con noticias y novedades sobre R [(aquí te recomiendo varias listas de correo sobre R)](https://bastianolea.github.io/aprende_r/#listas-de-correo), así que quise **hacer mi propia lista de correos** para que recibas mis tutoriales y otras cositas interesantes que voy encontrando!

Obviamente la lista **funciona 100% con R**: consta de una [aplicación Shiny](https://bastianolea-lista-correos.share.connect.posit.cloud/) para suscribirse o desuscribirse, y un [proyecto de R](https://github.com/bastianolea/lista_correos) que obtiene los correos suscritos [desde una base de datos](/blog/db_supabase), y luego [genera los correos con `blastula`](https://rstudio.github.io/blastula/) y los envía en masa.

{{< boton "Suscríbete a la lista de correos" "https://bastianolea-lista-correos.share.connect.posit.cloud/" "fas fa-envelope" >}}

{{< boton "Salirse de la lista de correos" "https://bastianolea-lista-correos.share.connect.posit.cloud/?modo=desuscribir" "fas fa-square-xmark" >}}

Voy a enviar correos con frecuencia **mensual**, y nunca usaré los correos suscritos para ningún otro fin que no sea la lista de correos.

## Funcionamiento de la lista

Todo esto funciona 100% con R. Se trata de una [aplicación web](https://bastianolea-lista-correos.share.connect.posit.cloud/) hecha con R y [Shiny](https://bastianolea.rbind.io/blog/shiny/) que permite suscribir correos a una base de datos, la cual es usada para enviar correos masivos.

{{< relacionada "/blog/shiny" >}}

### Aplicación

Al escribir un correo, la app revisa que el correo sea válido, y sólo entonces permite enviarlo y guardarlo en una base de datos. [La base de datos la creé con Supabase](/blog/db_supabase) y es gratuita. 

La app también incluye un _captcha_ (una suma aleatoria que se evalúa con R) y un _honeypot_ para detener usos maliciosos de la app (un campo invisible que los bots van a querer rellenar, y que excluye de la base de datos a cualquiera que lo rellene).

Cuándo se registra un correo válido, se emite un mensaje de confirmación, y se escribe el correo con su hora y su _modo_ en la base de datos.

El _modo_ es por defecto _suscribir_, y permite que se hagan tanto suscripciones como desuscripciones con la misma app y los mismos btones. Para **desuscribirse** de la lista de correos, agregar el parámetro `?modo=desuscribir` a la dirección de la app. La interfaz se adaptará para la desuscripción (se actualizan los botones y textos para reflejar la decisión), y el registro del correo en la base indicará que desea desuscribirse.

{{< relacionada "/blog/db_supabase" >}}

### Correos

Se usa [el paquete `blastula`](https://rstudio.github.io/blastula/) para generar y enviar correos. El proyecto cuenta con varios scripts para hacer funcionar la lista de correos:

1. En `redactar_correo.R` se diseña el correo a enviar. Los datos provienen de archivos en formato YAML en la carpeta `contenido/`, y la lógica es que sea una lista donde cada elemento es un _artículo_ del correo.
2. En `correos_suscritos.R` se lee la base de datos con las direcciones de correo, y se eliminan las que se han desuscrito. Retorna un _dataframe_ que contiene las direcciones de correo válidas para los siguientes pasos.
3. Para poder enviar los correos, se deben configurar las credenciales SMTP, para lo que hay que [seguir estas instrucciones](https://support.google.com/mail/answer/185833?hl=en) en el caso de Gmail, y guardar la contraseña de app en `.Renviron` como `smtp_pass`, sin espacios. Así se permite que `blastula` envíe correos en nombre de tu cuenta de correo personal.
4. Finalmente, en `enviar_correos.R` se ejecutan todos los pasos anteriores para generar el correo, obtener las direcciones, y enviar todos los correos con la función `smtp_send()`.

{{< etiqueta "blog" >}}

{{< cafecito >}}