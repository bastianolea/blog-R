---
title: 'Noticias y novedades de R: diciembre de 2026'
author: Bastián Olea Herrera
date: '2026-12-31'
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
  de R. Este mes: actualizaciones de `rvest`, `purrr` y `surveydown`, una guía
  para analizar datos con inteligencia artificial, tutoriales actualizados para
  empezar a programar en R, y novedades como una charla sobre paquetes chilenos
  y nuevos paquetes de visualización de datos. [Suscríbete a la lista de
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
<h3 class="noticia-titulo"><a href="https://opensource.posit.co/blog/2026-12-15_rvest-1-1-0/">Actualización de <code>rvest</code> para web scraping en R</a></h3>
<div class="noticia-texto">El paquete más simple de usar para <a href="https://bastianolea.rbind.io/blog/webscraping_rvest/">extraer datos desde páginas web</a> agrega la función <code>read_html_live()</code> que resuelve gran parte de los problemas del web scraping al usar una versión real de Chrome para scrapear.</div>
<p class="noticia-enlace"><a href="https://opensource.posit.co/blog/2026-12-15_rvest-1-1-0/">Leer noticia →</a></p>
</div>
<div class="noticia">
<h3 class="noticia-titulo"><a href="https://opensource.posit.co/blog/2026-12-15_purrr-1-3-0/">Actualización de <code>purrr</code> para iteraciones con R</a></h3>
<div class="noticia-texto">Ahora más rápido, más paralelo, y más ronrroneante. Ahora usa <code>mirai</code> para cálculos multiprocesador, así que basta con darle unos procesadores con <code>mirai::daemons()</code> para empezar a procesar <code>in_parallel()</code>!</div>
<p class="noticia-enlace"><a href="https://opensource.posit.co/blog/2026-12-15_purrr-1-3-0/">Leer noticia →</a></p>
</div>
<div class="noticia">
<h3 class="noticia-titulo"><a href="https://pingfan.org/blog/2025-11-21-surveydown-version-1">Actualización de <code>surveydown</code> a 1.0.0</a></h3>
<div class="noticia-texto">Paquete para crear encuestas online gratuitas con R y Quarto, que ya alcanzó su versión 1.0. Lo recomiendo mucho para crear encuestas personalizables, de hecho <a href="https://bastianolea.rbind.io/blog/surveydown_encuestas/">escribí un tutorial para aprender a usarlo!</a></div>
<p class="noticia-enlace"><a href="https://pingfan.org/blog/2025-11-21-surveydown-version-1">Leer noticia →</a></p>
</div>
</div>

## Tutoriales de R

Algunas de mis publicaciones más recientes:

<div class="noticias-fila">
<div class="noticia">
<img src="https://bastianolea.rbind.io/blog/ellmer/r_ia_ellmer_featured.png" alt="" loading="lazy"><h3 class="noticia-titulo"><a href="https://bastianolea.rbind.io/blog/ia_r/">Guía para analizar datos en R con inteligencia artificial</a></h3>
<div class="noticia-texto">En esta publicación veremos las principales herramientas de IA disponibles para potenciar el análisis de datos en R, junto con consejos para sacarles provecho basados en mi experiencia. Si aún no has usado IA para analizar datos, o tienes dudad sobre cómo sacarle el provecho, esta guía es para ti.</div>
<p class="noticia-enlace"><a href="https://bastianolea.rbind.io/blog/ia_r/">Leer publicación →</a></p>
</div>
<div class="noticia">
<img src="https://bastianolea.rbind.io/blog/r_introduccion/r_basico/featured.png" alt="" loading="lazy"><h3 class="noticia-titulo"><a href="https://bastianolea.rbind.io/blog/r_introduccion/r_basico/"><strong>Actualización:</strong> Introducción al lenguaje de programación R</a></h3>
<div class="noticia-texto">Tutorial paso a paso para empezar a programar en R desde cero. Abarca los aspectos básicos del lenguaje R, explicados para personas sin ningún conocimiento previo de programación. Es tu oportunidad de entrar al análisis de datos!</div>
<p class="noticia-enlace"><a href="https://bastianolea.rbind.io/blog/r_introduccion/r_basico/">Leer publicación →</a></p>
</div>
<div class="noticia">
<img src="https://bastianolea.rbind.io/blog/r_introduccion/r_intermedio/r_intermedio_featured.png" alt="" loading="lazy"><h3 class="noticia-titulo"><a href="https://bastianolea.rbind.io/blog/r_introduccion/r_intermedio/"><strong>Actualización:</strong> Herramientas básicas para programar con R: funciones, <em>if else</em> y <em>loops</em></a></h3>
<div class="noticia-texto">Aprende herramientas de programación útiles para análisis de datos: crear nuestras propias herramientas (funciones), decidir qué ocurre en nuestros procesos según los datos (control de flujo), y repetir operaciones automáticamente (iteraciones o loops).</div>
<p class="noticia-enlace"><a href="https://bastianolea.rbind.io/blog/r_introduccion/r_intermedio/">Leer publicación →</a></p>
</div>
</div>

## Novedades en la comunidad de R

Eventos, artículos, curiosidades y más:

<div class="noticias-fila">
<div class="noticia">
<img src="https://santiagorusers.github.io/posts/taller_enero_2027/afiche_taller_enero_2027.png" alt="" loading="lazy"><h3 class="noticia-titulo"><a href="https://santiagorusers.github.io/posts/taller_enero_2027/">Presentación de paquetes de R hechos en Chile para análisis de datos sociales: votosCL y territorial</a></h3>
<div class="noticia-texto">Conéctate a esta reunión abierta para conocer estas novedades en el ecosistema nacional de R, aprender a usarlas con casos prácticos, y saber sobre su proceso de desarrollo dentro del marco del programa de Campeones/as de rOpenSci!</div>
<p class="noticia-enlace"><a href="https://santiagorusers.github.io/posts/taller_enero_2027/">Ir al sitio →</a></p>
</div>
<div class="noticia">
<img src="https://matanhakim.com/posts/2026-12-02-ggpyramid-0-1-0/index_files/figure-html/fig-points-1.png" alt="" loading="lazy"><h3 class="noticia-titulo"><a href="https://matanhakim.com/posts/2026-12-02-ggpyramid-0-1-0/"><code>ggpyramid</code>, un paquete para hacer pirámides de población en <code>ggplot2</code></a></h3>
<div class="noticia-texto">Nuevo paquete muy útil para generar visualizaciones de población que expresen variables de género y edad con R.</div>
<p class="noticia-enlace"><a href="https://matanhakim.com/posts/2026-12-02-ggpyramid-0-1-0/">Ir al sitio →</a></p>
</div>
<div class="noticia">
<img src="https://dieghernan.github.io/assets/img/blog/2026-12-04-never-trust-a-map-equal-earth-1.webp" alt="" loading="lazy"><h3 class="noticia-titulo"><a href="https://dieghernan.github.io/202612_never-trust-a-map/">Nunca confíes en un mapa, todos mienten</a></h3>
<div class="noticia-texto">Publicación (en inglés) muy interesante sobre proyecciones de mapas y cómo invisibilizan o hipervisibilizan ciertos territorios. Las visualizaciones son hechas todas en R, con código incluído.</div>
<p class="noticia-enlace"><a href="https://dieghernan.github.io/202612_never-trust-a-map/">Ir al sitio →</a></p>
</div>
<div class="noticia">
<img src="https://ropensci.org/blog/2026/12/10/champions-program-projects-cohort3/cohort_meeting.png" alt="" loading="lazy"><h3 class="noticia-titulo"><a href="https://ropensci.org/es/blog/2026/11/10/champions-program-projects-cohort3/">Resumen de proyectos de la tercera cohorte del Programa de Campeones de rOpenSci</a></h3>
<div class="noticia-texto">Conoce los proyectos de código abierto desarrollados por el grupo de participantes del <a href="https://champions-program.ropensci.org">programa de campeones rOpenSci</a> de 2025 y 2026, que crearon nuevos paquetes de R desde distintos países latinoamericanos.</div>
<p class="noticia-enlace"><a href="https://ropensci.org/es/blog/2026/11/10/champions-program-projects-cohort3/">Ir al sitio →</a></p>
</div>
<div class="noticia">
<img src="https://www.samuelbharti.com/plotomics/r/logo.svg" alt="" loading="lazy"><h3 class="noticia-titulo"><a href="https://www.samuelbharti.com/plotomics/">Paquete <code>plotomics</code> para visualización de millones de elementos</a></h3>
<div class="noticia-texto">Nuevo paquete de R que entrega numerosas formas de visualzar datos <em>ómicos</em>; es decir, grandes cantidades de moléculas o elementos de un proceso. Incluye una galería de visualizaciones de datos complejos.</div>
<p class="noticia-enlace"><a href="https://www.samuelbharti.com/plotomics/">Ir al sitio →</a></p>
</div>
<div class="noticia">
<img src="https://ropensci.org/blog/2026/12/03/15yo-julia-silge/image1.jpg" alt="" loading="lazy"><h3 class="noticia-titulo"><a href="https://ropensci.org/blog/2026/12/03/15yo-julia-silge/">Julia Silge sobre la construcción y el mantenimiento de paquetes R</a></h3>
<div class="noticia-texto">Parte de la celebración de 15 años de rOpenSci, en esta entrevista Julia Silge cuenta sobre su experiencia como parte importante de la comunidad de R desde hace 10 años.</div>
<p class="noticia-enlace"><a href="https://ropensci.org/blog/2026/12/03/15yo-julia-silge/">Ir al sitio →</a></p>
</div>
</div>

## Sitios web interesantes

Recomendaciones de sitios web enfocados en datos abiertos y/o en el lenguaje R:

<ul class="lista-sitios">
<li><a class="sitio-titulo" href="https://www.r-bloggers.com">R-Bloggers</a><br><span class="sitio-descripcion">Agregador de blogs sobre R de todo el mundo</span></li>
<li><a class="sitio-titulo" href="https://ropensci.org/es/">rOpenSci</a><br><span class="sitio-descripcion">Comunidad de software abierto con alta participación latinomericana</span></li>
<li><a class="sitio-titulo" href="https://escueladedatos.online">Escuela de Datos</a><br><span class="sitio-descripcion">Tutoriales y boletines dateros latinoamericanos</span></li>
</ul>

<div class="noticias-cierre">Gracias por leer!<br><br> Si te gustó esta lista de correos <a href="https://bastianolea.rbind.io/blog/lista_correos/">hecha 100% en R</a>, puedes <a href="https://bastianolea.rbind.io/lista-correos/">invitar a que a otras personas se suscriban por este enlace</a>. Recuerda que siempre puedes <a href="https://bastianolea.rbind.io/contacto/">contactarme con cualquier duda de R</a>.<br><br> Saludos y <strong>Feliz año nuevo!</strong></div>
