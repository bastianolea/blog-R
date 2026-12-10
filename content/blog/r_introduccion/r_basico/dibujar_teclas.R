library(grid)
library(ragg)

color_fondo <- "#EBDDF8"
color_tecla <- "#D1B2E7"
color_texto <- "#684A84"

dibujar_tecla <- function(
  x,
  y,
  ancho,
  alto,
  etiqueta = NULL,
  simbolo = NULL,
  centro = NULL
) {
  grid.roundrect(
    x = unit(x, "npc"),
    y = unit(y, "npc"),
    width = unit(ancho, "npc"),
    height = unit(alto, "npc"),
    r = unit(0.12, "snpc"),
    gp = gpar(fill = color_tecla, col = NA)
  )
  if (!is.null(centro)) {
    grid.text(
      centro,
      x = unit(x, "npc"),
      y = unit(y, "npc"),
      gp = gpar(col = color_texto, fontsize = 70)
    )
  }
  if (!is.null(etiqueta)) {
    grid.text(
      etiqueta,
      x = unit(x - ancho / 2 + 0.025, "npc"),
      y = unit(y - alto / 2 + 0.06, "npc"),
      just = "left",
      gp = gpar(col = color_texto, fontsize = 36)
    )
  }
  if (!is.null(simbolo)) {
    grid.text(
      simbolo,
      x = unit(x + ancho / 2 - 0.025, "npc"),
      y = unit(y + alto / 2 - 0.06, "npc"),
      just = "right",
      gp = gpar(col = color_texto, fontsize = 36)
    )
  }
}

archivo <- "content/blog/r_introduccion/r_basico/atajo_asignacion.png"
agg_png(archivo, width = 1580, height = 900, res = 144)
grid.rect(gp = gpar(fill = color_fondo, col = NA))
# fila mac
dibujar_tecla(0.33, 0.73, 0.22, 0.30, etiqueta = "option", simbolo = "\u2325")
dibujar_tecla(0.60, 0.73, 0.22, 0.30, centro = "-")
# fila windows
dibujar_tecla(0.33, 0.27, 0.22, 0.30, etiqueta = "alt")
dibujar_tecla(0.60, 0.27, 0.22, 0.30, centro = "-")
dev.off()


archivo <- "/Users/bolea/Documents/Otros/blog-r/content/blog/r_introduccion/r_basico/atajo_asignacion.png"
agg_png(archivo, width = 1580, height = 760, res = 144)
grid.rect(gp = gpar(fill = color_fondo, col = NA))
dibujar_tecla(0.365, 0.73, 0.22, 0.36, etiqueta = "option", simbolo = "\u2325")
dibujar_tecla(0.635, 0.73, 0.22, 0.36, centro = "-")
dibujar_tecla(0.365, 0.27, 0.22, 0.36, etiqueta = "alt")
dibujar_tecla(0.635, 0.27, 0.22, 0.36, centro = "-")
invisible(dev.off())
