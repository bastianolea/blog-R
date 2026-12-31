# Genera una publicación de noticias a partir de los mismos archivos YAML que
# usa la lista de correos (repo `lista_correos`, carpeta `contenido/`).
#
# Uso, dentro de un chunk de una publicación .qmd:
#
# ```{r}
# #| echo: false
# #| results: asis
# source(here::here("R/noticias.R"))
#
# generar_noticias("https://raw.githubusercontent.com/bastianolea/lista_correos/main/contenido/2026-12-31.yml")
# ```
#
# Los títulos de las secciones se imprimen como encabezados markdown (así
# aparecen en el índice del post), y el resto del HTML dentro de bloques crudos
# de Quarto (`{=html}`), porque Pandoc descarta los `<div>` sueltos de un .qmd.
# Los estilos de las clases `.noticia*` están en `assets/custom.scss`.


# secciones que se generan, en orden. cada clave debe coincidir con una clave
# del yaml, y `tipo` define cómo se dibuja su contenido: "cuadros" (columnas
# con imagen) o "lista" (títulos con enlace y descripción). las secciones que
# no existan en el yaml se omiten, así que un correo sin `sitios` funciona igual
secciones_noticias <- list(
  noticias = list(
    tipo = "cuadros",
    titulo = "Noticias sobre el ecosistema R",
    intro = "Algunas noticias recientes que podrían interesarte:",
    enlace = "Leer noticia"
  ),
  publicaciones = list(
    tipo = "cuadros",
    titulo = "Tutoriales de R",
    intro = "Algunas de mis publicaciones más recientes:",
    enlace = "Leer publicación"
  ),
  novedades = list(
    tipo = "cuadros",
    titulo = "Novedades en la comunidad de R",
    intro = "Eventos, artículos, curiosidades y más:",
    enlace = "Ir al sitio"
  ),
  sitios = list(
    tipo = "lista",
    titulo = "Sitios web interesantes",
    intro = "Recomendaciones de sitios web enfocados en datos abiertos y/o en el lenguaje R:"
  )
)


# leer el yaml de un correo, desde una ruta local o desde una url. para las
# publicaciones conviene la url directa al archivo del mes, así el contenido se
# actualiza cada vez que se renderiza
leer_noticias <- function(archivo) {
  if (stringr::str_detect(archivo, "^https?://")) {
    conexion <- url(archivo, encoding = "UTF-8")
    on.exit(close(conexion))
    texto <- readLines(conexion, warn = FALSE)
    yaml::yaml.load(paste(texto, collapse = "\n"))
  } else {
    yaml::read_yaml(archivo)
  }
}


# convertir a html el markdown de los títulos y descripciones del yaml
# (enlaces, `código`, negritas, itálicas), sin el párrafo que lo envuelve
md_a_html <- function(texto) {
  if (!length(texto) || is.na(texto) || !nzchar(texto)) {
    return("")
  }

  texto |>
    commonmark::markdown_html() |>
    stringr::str_remove("^\\s*<p>") |>
    stringr::str_remove("</p>\\s*$") |>
    stringr::str_trim()
}


# grilla de cuadros, cada uno con imagen, título, descripción y enlace. la
# cantidad de columnas la define el css (clase `.noticias-fila`)
cuadros_noticias <- function(elementos, enlace = "Leer más") {
  cuadros <- vapply(
    elementos,
    \(elemento) {
      imagen <- ""
      if (!is.null(elemento$imagen) && nzchar(elemento$imagen)) {
        imagen <- paste0(
          '<img src="', elemento$imagen, '" alt="" loading="lazy">'
        )
      }

      paste0(
        '<div class="noticia">\n',
        imagen,
        '<h3 class="noticia-titulo"><a href="', elemento$url, '">',
        md_a_html(elemento$titulo), "</a></h3>\n",
        '<div class="noticia-texto">', md_a_html(elemento$descripcion),
        "</div>\n",
        '<p class="noticia-enlace"><a href="', elemento$url, '">',
        enlace, " →</a></p>\n",
        "</div>"
      )
    },
    character(1)
  )

  paste0(
    '<div class="noticias-fila">\n',
    paste(cuadros, collapse = "\n"),
    "\n</div>\n"
  )
}


# lista vertical de sitios web, con título y descripción pero sin cuadros
lista_sitios <- function(elementos) {
  items <- vapply(
    elementos,
    \(elemento) {
      paste0(
        '<li><a class="sitio-titulo" href="', elemento$url, '">',
        md_a_html(elemento$titulo), "</a><br>",
        '<span class="sitio-descripcion">',
        md_a_html(elemento$descripcion), "</span></li>"
      )
    },
    character(1)
  )

  paste0(
    '<ul class="lista-sitios">\n',
    paste(items, collapse = "\n"),
    "\n</ul>\n"
  )
}


# imprimir html dentro de un bloque crudo de quarto, para que pandoc lo pase
# intacto al .md que lee hugo
imprimir_html <- function(html) {
  cat("\n```{=html}\n", html, "\n```\n", sep = "")
}


#' Generar una publicación de noticias
#'
#' Imprime (no retorna) una publicación armada con un yaml de la lista de
#' correos: las secciones de `secciones_noticias` y el cierre del correo. Se usa
#' en un chunk con `#| echo: false` y `#| results: asis`.
#'
#' @param archivo Ruta local o URL del yaml.
#'
#' @returns Nada, imprime el contenido en la salida del chunk (invisible).
generar_noticias <- function(archivo) {
  contenido <- leer_noticias(archivo)

  for (seccion in names(secciones_noticias)) {
    config <- secciones_noticias[[seccion]]
    elementos <- contenido[[seccion]]

    # la sección puede no existir en este correo (ej. `sitios` es opcional)
    if (!length(elementos)) next

    cat("\n## ", config$titulo, "\n\n", config$intro, "\n", sep = "")

    if (identical(config$tipo, "lista")) {
      imprimir_html(lista_sitios(elementos))
    } else {
      imprimir_html(cuadros_noticias(elementos, enlace = config$enlace))
    }
  }

  if (!is.null(contenido$cierre)) {
    imprimir_html(paste0(
      '<div class="noticias-cierre">',
      md_a_html(contenido$cierre),
      "</div>"
    ))
  }

  invisible(NULL)
}
