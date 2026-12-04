# ejemplo 1
library(JevR)

contenido <- "Mapaches"

# crear preguntas
preguntas <- list(
  bonito = jev_noul("¿Son bonitos?"),
  peligro = jev_noul("¿Son peligrosos?"),
  color = jev_choice(
    "¿De qué color son?",
    c(cafe = "Café", gris = "Gris", negro = "Negro", verde = "Verde")
  )
)

# realizar consulta
respuesta <- jev(
  state = contenido,
  questions = preguntas
)

respuesta

jev_tidy(respuesta)

jev_probabilities(respuesta, 3)


# ejemplo 2

library(dplyr)
library(JevR)

datos <- tibble(
  nombres = c(
    "Bastián",
    "Carolina",
    "Ariel",
    "Perro",
    "Ignacia",
    "Pedro",
    "Azul",
    "Juanita",
    "Mapache"
  ),
  valor = rep(4, 9)
)

# crear preguntas
preguntas <- list(
  validez = jev_noul(
    "¿Estos son nombres de personas humanas?"
  ),
  tipo = jev_choice(
    "¿Se trata de un nombre o de un animal?",
    c(nombre = "Nombre", animal = "Animal")
  ),
  sexo = jev_choice(
    "¿Es un nombre masculino o femenino?",
    c(masculino = "Masculino", femenino = "Femenino")
  ),
  genero = jev_score(
    "¿Dónde se ubica el nombre en un espectro de género?",
    c("Masculino", "Neutro", "Femenino")
  )
)

# ejecutar consultas
resultados <- jev_map(datos, preguntas)

# unir resultados con datos originales
resultados |>
  bind_cols(datos) |>
  relocate(nombres) |>
  select(-starts_with(".")) |>
  knitr::kable()


# ejemplo 3

respuesta

jev_tidy(respuesta)

jev_probabilities(respuesta, 1)
