# REMEMBER to restart R after you modify and save this file!

# First, execute the global .Rprofile if it exists. You may configure blogdown
# options there, too, so they apply to any blogdown projects. Feel free to
# ignore this part if it sounds too complicated to you.
if (file.exists("~/.Rprofile")) {
  base::sys.source("~/.Rprofile", envir = environment())
}


# abrir script al iniciar RStudio
setHook(
  "rstudio.sessionInit",
  function(newSession) {
    if (newSession) {
      rstudioapi::filesPaneNavigate(here::here("content/blog/"))
    }
    rstudioapi::documentOpen("_instrucciones.R")
  },
  action = "append"
)

# funciones
source("R/funciones.R")
source("R/noticias.R")


# Now set options to customize the behavior of blogdown for this project. Below
# are a few sample options; for more options, see
# https://bookdown.org/yihui/blogdown/global-options.html
options(
  # to automatically serve the site on RStudio startup, set this option to TRUE
  blogdown.serve_site.startup = TRUE,
  # to disable knitting Rmd files on save, set this option to FALSE
  blogdown.knit.on_save = TRUE,
  # build .Rmd to .md; to build to .html (via Pandoc), set this option to 'html'
  blogdown.method = 'markdown',
  # autor por defecto, para que new_post()/crear_publicacion() no dejen el
  # campo "author" vacío en el front matter
  blogdown.author = "Bastián Olea Herrera"
)

# fix Hugo version
options(blogdown.hugo.version = "0.164.0")

# revisar si hay cambios en github pendientes de pull
if (interactive()) {
  revisar_pull_git()
}
