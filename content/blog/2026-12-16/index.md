---
title: ¿Se te olvida hacer _pull_? Esta función te avisa al iniciar RStudio!
author: Bastián Olea Herrera
date: '2026-12-16'
slug: []
categories: []
tags:
  - git
  - GitHub
  - consejos
format:
  hugo-md:
    output-file: index
    output-ext: md
execute:
  message: false
  warning: false
excerpt: Si eres cabeza de pollo como yo, y a veces se te olvida hacer `git pull` antes de empezar a trabajar, esta función revisa si hay _commits_ pendientes de descargar a tu equipo local, y te avisa al iniciar la sesión de R.
links:
  - icon: file-code
    icon_pack: fas
    name: Código
    url: https://gist.github.com/bastianolea/b4de9f4372af6b24b6bc2331e91591fc
---

Si analizas datos en equipo, o desarrollas un mismo proyecto de R en varios computadores, lo más seguro es que [uses Git y GitHub con R](/blog/tutorial_github) para respaldar versiones de tus proyectos y sincronizar los cambios entre usuarios/as y computadores.

{{< relacionada "/blog/tutorial_github/" "Si quieres empezar a usar Git y GitHub con R:" >}}

Pero si eres como yo (cabeza de pollo 🐓) y a veces se te olvida [hacer `git pull`](/blog/git_comandos/) antes de empezar a trabajar, te va a servir esta función!

La función simplemente **revisa** si hay _commits_ pendientes de descargar a tu equipo local, y te **avisa** al iniciar la sesión de R.

Para que [se ejecute automáticamente al iniciar la sesión de R](/blog/2025-11-25/), tienes que poner la función en tu archivo `.Rprofile`, un archivo especial que se ejecuta siempre que abras RStudio o una nueva sesión de R en ese proyecto.

{{< relacionada "/blog/2025-11-25/">}}

Edita el `.Rprofile` con `usethis::edit_r_profile()` y agrega la función:

```r
#' Avisar si hay commits en GitHub pendientes de pull
#'
#' Revisa el repositorio remoto con `git fetch` y avisa si hay commits
#' que aún no están en local. Diseñada para agregarse a .Rprofile, de
#' forma que se ejecute automáticamente al iniciar la sesión de R.
#'
#' @returns Cantidad de commits pendientes
#' @export
revisar_pull_git <- function() {
  # descargar referencias del remoto sin tocar archivos locales
  system2(
    "git",
    c("fetch", "--quiet"),
    stdout = FALSE,
    stderr = FALSE,
    timeout = 15
  )

  # contar commits del remoto que no están en local
  pendientes <- suppressWarnings(
    system2(
      "git",
      c("rev-list", "--count", "HEAD..@{u}"),
      stdout = TRUE,
      stderr = FALSE
    )
  ) |>
    as.integer()

  if (isTRUE(pendientes > 0)) {
    cli::cli_alert_warning(
      "Hay {pendientes} commit{?s} nuevos en GitHub. Recuerda hacer pull!"
    )
  }

  invisible(pendientes)
}
```

Luego, en el mismo `.Rprofile`, agrega lo siguiente para que la función se ejecute:


```r
# revisar si hay cambios en github pendientes de pull
if (interactive()) {
  revisar_pull_git()
}
```

Ahora, cuando abras la sesión de R y hayan _pulls_ pendientes, te aparecerá un aviso en la consola:

{{< imagen "avisar_pull_r_featured.png" "400px" >}}

{{< relacionada "/blog/git_comandos/" >}}