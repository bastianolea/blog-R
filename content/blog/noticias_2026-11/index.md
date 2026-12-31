---
title: 'Noticias y novedades de R: noviembre de 2026'
author: Bastián Olea Herrera
date: '2026-11-30'
slug: []
categories:
  - Noticias
tags:
  - blog
  - datos
  - paquetes
  - curiosidades
  - noticias
format:
  hugo-md:
    output-file: index
    output-ext: md
excerpt: >-
  Boletín mensual de noticias, paquetes, tutoriales y novedades del ecosistema
  de R. En este primer número: lanzamiento de `commons`, Shiny 1.15 y
  `shinyreact`, tutoriales sobre IA para clasificar datos y extraer información
  de textos, entornos reproducibles con `renv`, el nuevo paquete `poblador` y un
  chatbot hecho con R. [Suscríbete a la lista de
  correos](https://bastianolea.rbind.io/lista-correos/) para recibirlo mes a
  mes!
links:
  - icon: envelope
    icon_pack: fas
    name: Lista de correos
    url: /lista-correos/
---


Cada mes junto las noticias, paquetes y publicaciones sobre R que me van pareciendo interesantes, y las mando por mi [lista de correos](../../../lista-correos/).

{{< boton "Suscríbete a la lista de correos" "/lista-correos/" "envelope" >}}

Ahora también las iré publicando acá!

## Noticias sobre el ecosistema R

Algunas noticias recientes que podrían interesarte:

<div class="noticias-fila">
<div class="noticia">
<h3 class="noticia-titulo"><a href="https://opensource.posit.co/blog/2026-09-15_commons-0-1-0/">Lanzamiento de <code>commons</code></a></h3>
<div class="noticia-texto"><a href="https://posit-dev.github.io/commons/r/">Paquete de R</a> para construir <strong>agentes confiables de IA para análisis de datos</strong>. Los agentes buscan primero en un conjunto de código confiable y, cuando una respuesta usa ese código, la marcan como verificada. La idea central de <code>commons</code> es mejorar las respuestas de la IA dándole acceso y documentación adecuados para ejecutar código validado por humanos. Está construido sobre <a href="https://ellmer.tidyverse.org/">ellmer</a> y <a href="https://posit-dev.github.io/shinychat/r/">shinychat</a>.</div>
<p class="noticia-enlace"><a href="https://opensource.posit.co/blog/2026-09-15_commons-0-1-0/">Leer noticia →</a></p>
</div>
<div class="noticia">
<h3 class="noticia-titulo"><a href="https://opensource.posit.co/blog/2026-11-23_shiny-r-1-15/">Actualización de Shiny 1.15</a></h3>
<div class="noticia-texto"><a href="https://bastianolea.rbind.io/blog/shiny/">Shiny,</a> el paquete de R para construir aplicaciones web interactivas, se actualiza agregando una nueva función para actualizar las aplicaciones automáticamente con cada cambio mientras desarrollas. Usa <code>devmode(TRUE)</code> o <code>options(shiny.autoreload = TRUE)</code>.</div>
<p class="noticia-enlace"><a href="https://opensource.posit.co/blog/2026-11-23_shiny-r-1-15/">Leer noticia →</a></p>
</div>
<div class="noticia">
<h3 class="noticia-titulo"><a href="https://opensource.posit.co/blog/2026-09-30_introducing-shinyreact/">Lanzamiento de <code>shinyreact</code></a></h3>
<div class="noticia-texto"><a href="https://opensource.posit.co/blog/2026-09-30_introducing-shinyreact/">El nuevo paquete <code>shinyreact</code></a> permite usar componentes <a href="https://react.dev/">React</a> (todo el ecosistema <a href="https://www.npmjs.com/">npm</a>) con la computación reactiva de <a href="https://shiny.posit.co/">Shiny</a> en el servidor, y trae <em>skills</em> para agentes de IA que ayudan a construir o convertir apps.</div>
<p class="noticia-enlace"><a href="https://opensource.posit.co/blog/2026-09-30_introducing-shinyreact/">Leer noticia →</a></p>
</div>
</div>

## Tutoriales de R

Algunas de mis publicaciones más recientes:

<div class="noticias-fila">
<div class="noticia">
<img src="https://bastianolea.rbind.io/blog/ia_jev/jev_featured.png" alt="" loading="lazy"><h3 class="noticia-titulo"><a href="https://bastianolea.rbind.io/blog/ia_jev/">Jev, una inteligencia artificial que responde con probabilidades, clasificaciones y nivel de confianza</a></h3>
<div class="noticia-texto">Jev es un modelo de IA no generativa que responde con probabilidades en vez de con lenguaje. Esto lo vuelve increíblemente útil (y rápido y económico!) para usarlo con R en tareas de evaluación y clasificación de datos.</div>
<p class="noticia-enlace"><a href="https://bastianolea.rbind.io/blog/ia_jev/">Leer publicación →</a></p>
</div>
<div class="noticia">
<img src="https://bastianolea.rbind.io/blog/renv/renv_featured.png" alt="" loading="lazy"><h3 class="noticia-titulo"><a href="https://bastianolea.rbind.io/blog/renv/">Entornos reproducibles para análisis de datos con <code>renv</code></a></h3>
<div class="noticia-texto">Mejora la reproducibilidad de tus análisis fijando las versiones de los paquetes que usas. En este tutorial veremos cómo usar el paquete <code>renv</code> para hacer más portátiles y estables nuestros proyectos de R.</div>
<p class="noticia-enlace"><a href="https://bastianolea.rbind.io/blog/renv/">Leer publicación →</a></p>
</div>
<div class="noticia">
<img src="https://bastianolea.rbind.io/blog/poblador/hex-featured.png" alt="" loading="lazy"><h3 class="noticia-titulo"><a href="https://bastianolea.rbind.io/blog/poblador/"><code>poblador</code>: datos de población de Chile</a></h3>
<div class="noticia-texto"><strong>Nuevo paquete de R</strong> con datos oficiales de población de Chile y funciones para agregarlos fácilmente a tablas de comunas o regiones.</div>
<p class="noticia-enlace"><a href="https://bastianolea.rbind.io/blog/poblador/">Leer publicación →</a></p>
</div>
<div class="noticia">
<img src="https://bastianolea.rbind.io/blog/ordenar_regiones/featured.png" alt="" loading="lazy"><h3 class="noticia-titulo"><a href="https://bastianolea.rbind.io/blog/ordenar_regiones/">Ordenar las regiones de Chile de norte a sur en R</a></h3>
<div class="noticia-texto">En este tutorial verás dos formas de ordenar las regiones de Chile: una con <code>dplyr</code>, y otra más fácil <a href="https://bastianolea.github.io/territorial/">con el paquete <code>territorial</code>.</a></div>
<p class="noticia-enlace"><a href="https://bastianolea.rbind.io/blog/ordenar_regiones/">Leer publicación →</a></p>
</div>
<div class="noticia">
<img src="https://bastianolea.rbind.io/blog/shinychat/chatbot_r_featured.png" alt="" loading="lazy"><h3 class="noticia-titulo"><a href="https://bastianolea.rbind.io/blog/shinychat/">Crea un chatbot de inteligencia artificial con R</a></h3>
<div class="noticia-texto">Este tutorial encuentras todo lo necesario para desarrollar tu propio chatbot con R, basándonos en una aplicación Shiny y en modelos de inteligencia artificial. El objetivo es crear un chat interactivo y mejorarlo con la capacidad de consultar datos, realizar cálculos y otras funcionalidades propias de R, y además aumentar su conocimiento y la precisión de sus respuestas al permitirle consultar documentos y textos para responder (RAG).</div>
<p class="noticia-enlace"><a href="https://bastianolea.rbind.io/blog/shinychat/">Leer publicación →</a></p>
</div>
<div class="noticia">
<img src="https://bastianolea.rbind.io/blog/datos_estructurados_llm/structured_data_featured.png" alt="" loading="lazy"><h3 class="noticia-titulo"><a href="https://bastianolea.rbind.io/blog/datos_estructurados_llm/">Extracción de datos estructurados desde texto usando IA</a></h3>
<div class="noticia-texto">En este tutorial usamos IA en R para transformar textos de cualquier tipo en datos estructurados, convirtiendo entrevistas, reseñas, opiniones, correos, noticias y más en bases de datos!</div>
<p class="noticia-enlace"><a href="https://bastianolea.rbind.io/blog/datos_estructurados_llm/">Leer publicación →</a></p>
</div>
</div>

## Novedades en la comunidad de R

Eventos, artículos, curiosidades y más:

<div class="noticias-fila">
<div class="noticia">
<h3 class="noticia-titulo"><a href="https://charlas-rse-espanol.github.io/hackathon2027santiago/">Hackatón RSE 2027</a></h3>
<div class="noticia-texto">Hackatón para conocer el trabajo de los ingenieros de software de investigación (RSE, por sus siglas en inglés), es decir, quienes desarrollan y mantienen el software que se usa en la investigación científica. Son mini-proyectos en grupo, dirigidos a estudiantes de postgrado, investigadores postdoctorales y personal técnico, con formación en ciencias, humanidades o ingeniería. <a href="https://forms.gle/SjrnR4qqJLZsvU1P8">Las postulaciones cierran el viernes 4 de diciembre!</a></div>
<p class="noticia-enlace"><a href="https://charlas-rse-espanol.github.io/hackathon2027santiago/">Ir al sitio →</a></p>
</div>
<div class="noticia">
<h3 class="noticia-titulo"><a href="https://santiagorusers.github.io">Reunión del grupo de usuarios/as de R de Santiago, Chile</a></h3>
<div class="noticia-texto">Tuvimos nuestra quinta reunión, donde conversamos sobre nuestras experiencias y trayectorias con el lenguaje. Salieron temas sobre la inteligencia artificial, como las situaciones en que la usamos y las que no, las consecuencias de depender demasiado en ella, su utilidad y limitaciones.</div>
<p class="noticia-enlace"><a href="https://santiagorusers.github.io">Ir al sitio →</a></p>
</div>
<div class="noticia">
<h3 class="noticia-titulo"><a href="https://user2027.r-project.org/">useR!2027 en Santiago de Chile</a></h3>
<div class="noticia-texto"><a href="https://user2027.r-project.org/">useR!</a> es la <strong>conferencia anual de la comunidad de R</strong>, y en 2027 llega por primera vez a Sudamérica, a Santiago de Chile, y coincide con la <strong>décima edición de <a href="https://latinr.org/">LatinR</a></strong>. El llamado a propuestas abre el 15 de diciembre de 2026, y el registro abre el 15 de marzo.</div>
<p class="noticia-enlace"><a href="https://user2027.r-project.org/">Ir al sitio →</a></p>
</div>
</div>

<div class="noticias-cierre">Gracias por leer hasta aquí! Recuerda que siempre puedes <a href="https://bastianolea.rbind.io/contacto/">contactarme con cualquier duda de R</a>. Saludos!</div>
