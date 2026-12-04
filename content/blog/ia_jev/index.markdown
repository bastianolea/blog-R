---
title: Jev, una inteligencia artificial que responde sólo con probabilidades, clasificaciones y confianza
subtitle: Usar IA no generativa para clasificar información en R
author: Bastián Olea Herrera
date: '2026-12-03'
slug: []
categories: []
tags:
  - inteligencia artificial
  - procesamiento de datos
draft: true
format:
  hugo-md:
    output-file: index
    output-ext: md
execute:
  message: false
  warning: false
excerpt: Resumen del post
links:
  - icon: registered
    icon_pack: fas
    name: Paquete JevR
    url: https://github.com/mountainmath/jevr
  - icon: robot
    icon_pack: fas
    name: Jev
    url: https://typesafe.ai/blog/introducing-system-one-models-and-jev
---

La [inteligencia artificial generativa ofrece grandes beneficios para el análisis de datos y la programación](/blog/ia_r/), pero en ciertas situaciones se necesitan tomar demasiadas medidas para obtener buenos resultados. Sobre todo si estamos trabajando con tablas de datos, donde necesitamos obtener resultados estables y confiables. En muchos sentidos, **el uso de IA con datos se contradice con la naturaleza aleatoria y conversacional de la IA generativa**.

## Modelos de inteligencia artificial *no* generativos

Sin embargo, existen otros tipos de IA. [Jev](https://typesafe.ai/blog/introducing-system-one-models-and-jev) es un modelo de **inteligencia artificial *no* generativa** lanzado en septiembre de 2026. A diferencia de los modelos de lenguaje que ya conocemos, como Claude o ChatGPT, Jev *no* es generativo, porque su *output* no es texto, ni siquiera lenguaje, sino **probabilidades**. Se trata de un modelo discriminativo que se usa para tareas de clasificación.

En términos cognitivos, la diferencia entre los modelos de lenguaje (LLM) y modelos discriminativos como Jev puede explicarse con la [teoría de los dos sistemas de pensamiento de Daniel Kahneman](https://en.wikipedia.org/wiki/Thinking,_Fast_and_Slow#Two_systems): los pensamientos del *sistema 1* son rápidos, inconcientes e instintivos, mientras que los del *sistema 2* de son más reflexivos, lentos y concientes, como el proceso que simula *pensamiento* en los modelos de leguaje de la inteligencia artificial generativa.

## Comparación de IA generativa vs. no generativa para clasificación

Al igual como otras IAs, Jev recibe texto en lenguaje natural, pero retorna **valores *tipados*** junto a sus **probabilidades**. Esto marca la diferencia para tareas de automatización y clasificación, donde entregas observaciones y requieres clasificarlas en una o más categorías.

Por ejemplo:

<div class="cuadros-horizontales" style="flex-wrap: wrap; align-items: stretch; gap: 16px;">
&#10;<div class="cuadro" style="flex: 1 1 220px; margin: 0; display: flex; flex-direction: column; gap: 10px;">
<strong style="text-align: center;">IA generativa</strong>
<p>Preguntas en lenguaje natural producen respuestas en lenguaje natural</p>
<div class="cuadro" style="margin: 0;"><strong>Pregunta:</strong><br><em>¿Estos datos son numéricos?</em></div>
<div class="cuadro" style="margin: 0; flex: 1;"><strong>Respuesta:</strong><br><em>¡Excelente pregunta! Efectivamente los datos son numéricos, ¿en qué más podría ayudarte?</em></div>
</div>
&#10;<div class="cuadro" style="flex: 1 1 220px; margin: 0; display: flex; flex-direction: column; gap: 10px;">
<strong style="text-align: center;">IA generativa guiada con <em>prompts</em></strong>
<p>Se intenta obtener respuestas estables y precisas por medio de barreras, pero el resultado no se puede garantizar</p>
<div class="cuadro" style="margin: 0;"><strong>Pregunta:</strong><br><em>Eres un clasificador de datos y tu tarea es identificar si estos datos son numéricos. Responde solamente con una palabra: "Sí" o "No". No agregues comentarios ni explicaciones.</em></div>
<div class="cuadro" style="margin: 0; flex: 1;"><strong>Respuesta:</strong><br><em>Sí</em></div>
</div>
&#10;<div class="cuadro" style="flex: 1 1 220px; margin: 0; display: flex; flex-direction: column; gap: 10px;">
<strong style="text-align: center;">IA <em>no</em> generativa</strong>
<p>El sistema recibe una pregunta con un tipo de respuesta especificado, y responde con el tipo correcto</p>
<div class="cuadro" style="margin: 0;"><strong>Pregunta:</strong><br><em>¿Estos datos son numéricos?</em></div>
<div class="cuadro" style="margin: 0;"><strong>Tipo:</strong><br><em>Noul</em></div>
<div class="cuadro" style="margin: 0; flex: 1;"><strong>Respuesta:</strong><br><code>0.999</code></div>
</div>
&#10;</div>

Como vemos en el ejemplo, a Jev se le especifica un tipo de pregunta, en este caso *Noul*, que es la probabilidad de que la pregunta sea afirmativa, y responde *siempre* solamente con el valor correspondiente. Jamás responderá de otra manera.

## Catacterísticas de Jev

<!-- ### Inputs -->

<!-- Jev requiere de dos cosas para responder: el _estado_ y las preguntas tipadas. -->

<!-- #### Estado -->

<!-- El _estado_ es el contexto que recibe Jev, que a diferencia de los LLM, donde son texto o mensajes de chat, acá pueden ser tres: -->

<!-- 1. **Mensajes**: -->

<!-- 2. **Objetos**: -->

<!-- 3. **Valores**: _arrays_ -->

### Tipos de preguntas

Puede ejecutar tres tipos de preguntas:

| Tipo | Descripción | Ejemplo | *Output* |
|----|----|----|----|
| ***Noul*** | Responde con la probabilidad entre 0 y 1 de que la respuesta sea afirmativa o que lo planteado sea cierto. | *¿Estos datos son nombres de humanos?* | `0.93` |
| **Elección** | Elige entre distintas categorías, y entrega las probabilidades para cada una, junto a la confianza de su elección | *¿Estos nombres son masculinos o femeninos?* | `masculino` `confidence: 9.98` |
| **Puntaje** | Evalúa el valor dentro de un espectro y retorna el puntaje y su confianza. El puntaje irá entre 0 y `n-1` de la cantidad de cortes en el espectro. | *¿Qué tan positiva o negativa es esta opinión?* (*Muy positiva*, *Neutra*, *Muy negativa*) | `1.4` `confidence: 0.82` |

### Respuestas tipadas

Jev **siempre** responde valores del tipo solicitado, ya sean probabilidades o categorías, con puntajes de confianza, si corresponden. Esto hace que su output sea apropiado para software, y excelente para análisis de datos. Nunca más tendrás que escirbir prompts para que la IA responda exactamente lo que quieres!

### Confianza

Una diferencia clave co otras IAs es que Jev siempre indica su puntaje de **confianza**, que expresa qué tan seguro está el modelo de su respuesta. Esto significa que la IA transparenta la incertidumbre, y por lo tanto permite **tomar mejores decisiones sobre sus respuestas** para evitar *alucinaciones* por diseño. Es decir, podrías filtrar respuestas de baja confianza, cuando un modelo de lenguaje tradicional te habría chamullado.

## Usando Jev en R

En R podemos usar Jev facilmente gracias al [paquete `JevR`](https://github.com/mountainmath/jevr), desarrollado por [Jens von Bergmann](https://mountainmath.ca/mountain_math/about).

Para instalarlo, ejecuta:

``` r
pak::pak("mountainMath/JevR")
```

Luego debes ir a [la página de TypeSafe](https://console.typesafe.ai/home), acceder a tu cuenta, entrar a *Api Keys* y generar una llave de API, y luego guardarla en tu archivo `.Renviron` (que puedes abrir con `usethis::edit_r_environ()`) de la siguiente manera:

    TYPESAFE_API_KEY=apikey_71871837648237_64827364823642734

### Prueba de Jev en R

Hagamos una primera prueba

``` r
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
```

    ## <jev_response> model: jev-1.14.0  tokens in/out: 365 / 82 
    ##   bonito (noul): p(yes) = 0.680 
    ##   peligro (noul): p(yes) = 0.440 
    ##   color (choice): gris  [confidence 0.63]

Luego podemos ver las probabilidades de las respuestas:

``` r
jev_probabilities(respuesta, 3)
```

    ## # A tibble: 4 × 4
    ##   option probability chosen confidence
    ##   <chr>        <dbl> <lgl>       <dbl>
    ## 1 cafe          0.2  FALSE        0.63
    ## 2 gris          0.72 TRUE         0.63
    ## 3 negro         0.08 FALSE        0.63
    ## 4 verde         0    FALSE        0.63

Y podemos ordenar las respuestas como una tabla:

``` r
jev_tidy(respuesta)
```

    ## # A tibble: 1 × 7
    ##   bonito peligro color color_confidence .model     .input_tokens .output_tokens
    ##    <dbl>   <dbl> <chr>            <dbl> <chr>              <int>          <int>
    ## 1   0.68    0.44 gris              0.63 jev-1.14.0           365             82

### Clasificación de datos con Jev en R

Hagamos un ejemplo de caso de uso de Jev: una tabla de datos donde queremos extraer información acerca de los valores existentes, como clasificarlos en distintas categorías, o evaluar si cumplen ciertos criterios.

Creemos una tabla de datos de prueba con nombres de animales:

``` r
library(dplyr)

datos <- tibble(
  nombres = c(
    "Mapache",
    "Gallina",
    "Gato",
    "Rata",
    "Perro",
    "Cocodrilo",
    "Culebra"
  )
)

datos
```

    ## # A tibble: 7 × 1
    ##   nombres  
    ##   <chr>    
    ## 1 Mapache  
    ## 2 Gallina  
    ## 3 Gato     
    ## 4 Rata     
    ## 5 Perro    
    ## 6 Cocodrilo
    ## 7 Culebra

Luego tenemos que crear las **preguntas** para Jev, que como son *tipadas*, se especifican por medio de las funciones `jev_noul()`, `jev_choice()` o `jev_score()`:

``` r
# pak::pak("mountainMath/JevR")
library(JevR)

# crear preguntas
preguntas <- list(
  domestico = jev_noul(
    "¿Se trata de animales domésticos?"
  ),
  tipo = jev_choice(
    "¿Qué tipo de animal es?",
    c(mamifero = "Mamífero", ave = "Ave", reptil = "Reptil")
  ),
  amistad = jev_score(
    "¿Qué tan amigables son estos animales?",
    c("Peligroso", "Amigable")
  )
)
```

Si ejecutamos el objeto `preguntas`, vemos que es simplemente una lista con las preguntas redactadas en JSON ser entregadas al modelo:

``` r
preguntas
```

    ## $domestico
    ## <jev_question: noul >
    ## {
    ##   "type": "noul",
    ##   "instructions": "¿Se trata de animales domésticos?"
    ## } 
    ## 
    ## $tipo
    ## <jev_question: choice >
    ## {
    ##   "type": "choice",
    ##   "instructions": "¿Qué tipo de animal es?",
    ##   "criteria": {
    ##     "mamifero": "Mamífero",
    ##     "ave": "Ave",
    ##     "reptil": "Reptil"
    ##   }
    ## } 
    ## 
    ## $amistad
    ## <jev_question: score >
    ## {
    ##   "type": "score",
    ##   "instructions": "¿Qué tan amigables son estos animales?",
    ##   "criteria": [
    ##     "Peligroso",
    ##     "Amigable"
    ##   ]
    ## }

``` r
# ejecutar consultas
resultados <- jev_map(datos, preguntas)

# unir resultados con datos originales
resultados |>
  bind_cols(datos) |>
  relocate(nombres)
```

    ## # A tibble: 7 × 10
    ##   nombres   domestico tipo     tipo_confidence amistad amistad_confidence .model
    ##   <chr>         <dbl> <chr>              <dbl>   <dbl>              <dbl> <chr> 
    ## 1 Mapache        0.07 mamifero               1    0.15               0.7  jev-1…
    ## 2 Gallina        0.94 ave                    1    0.98               0.96 jev-1…
    ## 3 Gato           0.9  mamifero               1    0.98               0.96 jev-1…
    ## 4 Rata           0.25 mamifero               1    0.16               0.68 jev-1…
    ## 5 Perro          0.91 mamifero               1    0.99               0.98 jev-1…
    ## 6 Cocodrilo      0.04 reptil                 1    0                  1    jev-1…
    ## 7 Culebra        0.09 reptil                 1    0.35               0.3  jev-1…
    ## # ℹ 3 more variables: .input_tokens <int>, .output_tokens <int>, .error <chr>

| nombres   | domestico | tipo     | tipo_confidence | amistad | amistad_confidence |
|:----------|----------:|:---------|----------------:|--------:|-------------------:|
| Mapache   |      0.07 | mamifero |               1 |    0.15 |               0.70 |
| Gallina   |      0.94 | ave      |               1 |    0.98 |               0.96 |
| Gato      |      0.90 | mamifero |               1 |    0.98 |               0.96 |
| Rata      |      0.25 | mamifero |               1 |    0.16 |               0.68 |
| Perro     |      0.91 | mamifero |               1 |    0.99 |               0.98 |
| Cocodrilo |      0.04 | reptil   |               1 |    0.00 |               1.00 |
| Culebra   |      0.09 | reptil   |               1 |    0.35 |               0.30 |

A partir de los animales, obtenemos todas las columnas con las respuestas de la IA, incluyendo el valor de la **confianza** del modelo en cada respuesta.

Por ejemplo, podemos ver en la columna `domestico` que la **veracidad** (*noul*) de la pregunta por si son animales domésticos está cercana a `1` en gallinas 🐓, perros 🐕 y gatos 🐈, pero no a cocodrilos 🐊 ni culebras 🐍, que están casi en `0`.

La pregunta de **elección** sobre `tipo` de animal clasifica con 100% de confianza en todos los animales, confirmando que son respuestas confiables.

La pregunta de **puntaje** por la *amistad* de cada animal, un criterio más subjetivo, indica que gatos y perros son muy amistosos, y que los cocodrilos no lo son en absoluto, pero con mapaches 🦝 y ratas 🐀 pasa algo interesante: indica que son poco amigables, pero que tiene poca confianza en su respuesta (0.60 y 0.24, respectivamente), quizás porque estos animales dependen mucho de su contexto (pueden ser mapaches rabiosos versus domesticados y de ciudad, o ratas de plaga versus ratitas de mascota).

{{< etiqueta “inteligencia artificial” >}}
