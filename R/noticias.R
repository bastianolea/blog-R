# Genera una publicación de noticias a partir de los mismos archivos YAML que
# usa la lista de correos (repo `lista_correos`, carpeta `contenido/`), para
# reutilizar ese contenido como publicaciones de este blog.
#
# Uso dentro de un chunk de una publicación .qmd:
#
# ```{r}
# #| echo: false
# #| results: asis
# source(here::here("R/noticias.R"))
#
# generar_noticias("https://raw.githubusercontent.com/bastianolea/lista_correos/main/contenido/2026-12-31.yml")
# ```
#
# El HTML se imprime dentro de un bloque crudo de Quarto (`{=html}`) porque
# Pandoc descarta los `<div>` sueltos escritos en un .qmd. Los estilos de las
# clases `.noticias*` viven en `assets/custom.scss`.


# secciones que se generan, en orden. la clave de cada sección debe coincidir
# con una clave del YAML, y `tipo` define cómo se dibuja su contenido:
# "cuadros" (columnas con imagen) o "lista" (títulos con enlace y descripción)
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


#' Leer el YAML de un correo de la lista de correos
#'
#' @param archivo Ruta local o URL directa a un archivo `.yml` del repositorio
#'   `lista_correos` (por ejemplo, el enlace `raw.githubusercontent.com`).
#'
#' @returns Una lista con el contenido del YAML.
#' @export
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


#' Convertir markdown a HTML dentro de un párrafo
#'
#' Convierte el markdown de los títulos y descripciones del YAML (enlaces,
#' `código`, negritas, itálicas) a HTML, sin el párrafo que lo envuelve, para
#' poder insertarlo dentro de los cuadros.
#'
#' @param texto Texto en markdown.
#'
#' @returns Una línea de HTML.
#' @export
md_a_html <- function(texto) {
  if (is.null(texto) || is.na(texto) || !nzchar(texto)) {
    return("")
  }

  texto |>
    commonmark::markdown_html() |>
    stringr::str_remove("^\\s*<p>") |>
    stringr::str_remove("</p>\\s*$") |>
    stringr::str_trim()
}


#' Crear el HTML de un cuadro de noticia
#'
#' @param elemento Un elemento de una sección del YAML, con `titulo`,
#'   `descripcion`, `url` y, opcionalmente, `imagen`.
#' @param enlace Texto del enlace al final del cuadro.
#'
#' @returns Una línea de HTML con el cuadro.
#' @export
cuadro_noticia <- function(elemento, enlace = "Leer más") {
  url <- elemento$url
  titulo <- md_a_html(elemento$titulo)
  descripcion <- md_a_html(elemento$descripcion)

  imagen <- ""
  if (!is.null(elemento$imagen) && nzchar(elemento$imagen)) {
    imagen <- paste0(
      '<img src="', elemento$imagen, '" alt="" loading="lazy">'
    )
  }

  paste0(
    '<div class="noticia">\n',
    imagen,
    '<h3 class="noticia-titulo"><a href="', url, '">', titulo, "</a></h3>\n",
    '<div class="noticia-texto">', descripcion, "</div>\n",
    '<p class="noticia-enlace"><a href="', url, '">', enlace, " →</a></p>\n",
    "</div>"
  )
}


#' Crear la grilla de cuadros de noticias
#'
#' Los cuadros van en una sola grilla: la cantidad de columnas la define el CSS
#' (`.noticias-fila` en `assets/custom.scss`), según el ancho de la pantalla.
#'
#' @param elementos Lista de elementos de una sección del YAML.
#' @param enlace Texto del enlace al final de cada cuadro.
#'
#' @returns HTML de la grilla.
#' @export
cuadros_noticias <- function(elementos, enlace = "Leer más") {
  cuadros <- vapply(
    elementos,
    \(elemento) cuadro_noticia(elemento, enlace = enlace),
    character(1)
  )

  paste0(
    '<div class="noticias-fila">\n',
    paste(cuadros, collapse = "\n"),
    "\n</div>\n"
  )
}


#' Crear la lista de sitios web recomendados
#'
#' @param elementos Lista de elementos de la sección `sitios` del YAML, con
#'   `titulo`, `descripcion` y `url`.
#'
#' @returns HTML de la lista.
#' @export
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
    "\n</ul>"
  )
}


#' Generar una publicación de noticias completa
#'
#' Imprime (no retorna) el contenido de una publicación armada a partir de un
#' YAML de la lista de correos: la introducción del correo, las secciones con
#' sus cuadros o listas, y el cierre. Los títulos de sección se imprimen como
#' encabezados markdown, así aparecen en el índice del post; el resto del HTML
#' se imprime dentro de bloques crudos de Quarto (`{=html}`), porque Pandoc
#' descarta los `<div>` sueltos escritos en un `.qmd`.
#'
#' Se usa en un chunk con `#| echo: false` y `#| results: asis`.
#'
#' @param archivo Ruta local o URL del YAML. En las publicaciones conviene usar
#'   el enlace directo (`raw.githubusercontent.com`) al archivo del mes, así el
#'   contenido se actualiza cada vez que se renderiza.
#' @param secciones Nombres de las secciones a incluir, en el orden en que
#'   aparecerán. Por defecto, todas las de `secciones_noticias`.
#' @param incluir_intro Si se incluye el texto de introducción del correo.
#' @param incluir_cierre Si se incluye el texto de cierre del correo.
#'
#' @returns Nada, imprime el contenido en la salida del chunk (invisible).
#' @export
generar_noticias <- function(
  archivo,
  secciones = names(secciones_noticias),
  incluir_intro = TRUE,
  incluir_cierre = TRUE
) {
  contenido <- leer_noticias(archivo)

  if (incluir_intro && !is.null(contenido$introduccion)) {
    imprimir_html(paste0(
      '<div class="noticias-intro">',
      md_a_html(contenido$introduccion),
      "</div>\n"
    ))
  }

  for (seccion in secciones) {
    config <- secciones_noticias[[seccion]]
    elementos <- contenido[[seccion]]

    # la sección puede no existir en este correo (ej. `sitios` es opcional)
    if (is.null(config) || is.null(elementos) || length(elementos) == 0) {
      next
    }

    cat("\n## ", config$titulo, "\n\n", sep = "")
    cat(config$intro, "\n")

    if (identical(config$tipo, "lista")) {
      imprimir_html(lista_sitios(elementos))
    } else {
      imprimir_html(cuadros_noticias(elementos, enlace = config$enlace))
    }
  }

  if (incluir_cierre && !is.null(contenido$cierre)) {
    imprimir_html(paste0(
      '<div class="noticias-cierre">',
      md_a_html(contenido$cierre),
      "</div>\n"
    ))
  }

  invisible(NULL)
}


#' Imprimir HTML dentro de un bloque crudo de Quarto
#'
#' Envuelve el HTML en un bloque `{=html}` para que Pandoc lo pase intacto al
#' `.md` que lee Hugo (sin esto se pierden los `<div>`). Se usa dentro de un
#' chunk con `#| results: asis`.
#'
#' @param html String de HTML.
#'
#' @returns Nada, imprime el HTML en la salida del chunk (invisible).
#' @export
imprimir_html <- function(html) {
  cat("\n```{=html}\n")
  cat(html)
  cat("\n```\n")
}


#' Título sugerido para una publicación de noticias
#'
#' A partir de la fecha del YAML, arma un título como "Noticias y novedades de
#' R: diciembre de 2026" para copiar en el front matter de la publicación.
#'
#' @param archivo Ruta local o URL del YAML.
#'
#' @returns Un string con el título.
#' @export
titulo_noticias <- function(archivo) {
  meses <- c(
    "enero", "febrero", "marzo", "abril", "mayo", "junio",
    "julio", "agosto", "septiembre", "octubre", "noviembre", "diciembre"
  )

  fecha <- leer_noticias(archivo) |>
    purrr::pluck("meta", 1, "fecha") |>
    lubridate::ymd()

  paste0(
    "Noticias y novedades de R: ",
    meses[lubridate::month(fecha)],
    " de ",
    lubridate::year(fecha)
  )
}
