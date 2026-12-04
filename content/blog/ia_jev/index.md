---
title: >-
  Jev, una inteligencia artificial que responde sólo con probabilidades,
  clasificaciones y nivel de confianza
subtitle: Usar IA no generativa para clasificar información en R
author: Bastián Olea Herrera
date: '2026-12-04'
slug: []
categories: []
tags:
  - inteligencia artificial
  - procesamiento de datos
draft: false
format:
  hugo-md:
    output-file: index
    output-ext: md
execute:
  message: false
  warning: false
excerpt: >-
  Los modelos de IA no generativa, o modelos discriminativos, tienen la
  particularidad de comprender lenguaje natural y responder en probabilidades o
  clasificaciones. Ésto los hace mucho más precisos y estables para usarlos en
  tareas de automatización y procesamiento de datos. En esta publicación veremos
  cómo usar Jev en R para crear nuevas variables sobre nuestros datos a partir
  de inteligencia artificial.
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

Sin embargo, existen otros tipos de IA. [Jev](https://typesafe.ai/blog/introducing-system-one-models-and-jev) es un modelo de **inteligencia artificial *no* generativa** lanzado en septiembre de 2026 por [TypeSafe](https://typesafe.ai). A diferencia de los modelos de lenguaje que ya conocemos, como Claude o ChatGPT, Jev *no* es generativo, porque su *output* no es texto, ni siquiera lenguaje, sino **probabilidades**. Se trata de un modelo discriminativo que se usa para tareas de clasificación, y por lo tanto responde con la **probabilidad** de lo que se le pregunte, y el puntaje de **confianza** con la que plantea dicha respuesta.

{{< imagen "jev_featured.png" >}}

La **diferencia** entre los modelos de lenguaje (LLM) y modelos discriminativos como Jev podría explicarse en términos **cognitivos** siguiendo la [teoría de los dos sistemas de pensamiento de Daniel Kahneman](https://en.wikipedia.org/wiki/Thinking,_Fast_and_Slow#Two_systems):
- Los pensamientos del *sistema 1*, como los de Jev, son rápidos, inconcientes e instintivos,
- Los pensamientos del *sistema 2* son más reflexivos, lentos y concientes, como el proceso que *simula pensamiento* en los modelos de leguaje (LLM) de la inteligencia artificial generativa.

Por esta razón, TypeSafe denomina a Jev como un **modelo de sistema 1** (*system one*). Su operación puede ser similar a otras IA, pero su forma de razonamiento, y por consiguiente su aplicabilidad, son muy distintos.

## Comparación de IA generativa versus modelos discrminatorios

Al igual como otras IAs, Jev recibe texto en lenguaje natural, pero retorna **valores *tipados*** junto a sus **probabilidades**.

Esto marca la diferencia para tareas donde necesitas evaluar una o más planteamientos sobre un conjunto de datos, o donde requieres clasificarlas en una o más categorías las observaciones.

Por ejemplo:

<div class="cuadros-horizontales" style="flex-wrap: wrap; align-items: stretch; gap: 16px;">

<div class="cuadro" style="flex: 1 1 220px; margin: 0; display: flex; flex-direction: column; gap: 10px;">
<strong style="text-align: center;">IA generativa</strong>
<p>Preguntas en lenguaje natural producen respuestas en lenguaje natural:</p>
<div class="cuadro" style="margin: 0;"><strong>Pregunta:</strong><br><em>¿Estos datos son numéricos?</em></div>
<div class="cuadro" style="margin: 0; flex: 1;"><strong>Respuesta:</strong><br><em>¡Excelente pregunta! Efectivamente los datos son numéricos, ¿en qué más podría ayudarte? Emoji emoji emoji…</em></div>
</div>

<div class="cuadro" style="flex: 1 1 220px; margin: 0; display: flex; flex-direction: column; gap: 10px;">
<strong style="text-align: center;">IA generativa guiada con <em>prompts</em></strong>
<p>Se intenta obtener respuestas precisas por medio de instrucciones y barreras:</p>
<div class="cuadro" style="margin: 0;"><strong>Pregunta:</strong><br><em>Eres un clasificador de datos y tu tarea es identificar si estos datos son numéricos. Responde solamente con una palabra: "Sí" o "No". No agregues comentarios ni explicaciones.</em></div>
<div class="cuadro" style="margin: 0; flex: 1;"><strong>Respuesta:</strong><br><em>Sí</em></div>
</div>

<div class="cuadro" style="flex: 1 1 220px; margin: 0; display: flex; flex-direction: column; gap: 10px;">
<strong style="text-align: center;">IA <em>no</em> generativa</strong>
<p>El sistema recibe una pregunta con un tipo de respuesta especificado, y responde sólo con el tipo correcto:</p>
<div class="cuadro" style="margin: 0;"><strong>Pregunta:</strong><br><em>¿Estos datos son numéricos?</em></div>
<div class="cuadro" style="margin: 0;"><strong>Tipo:</strong><br><em>Noul</em></div>
<div class="cuadro" style="margin: 0; flex: 1;"><strong>Respuesta:</strong><br><code>0.999</code></div>
</div>

</div>

{{< icono "circle-info" >}} Aquí se ve la diferencia principal entre IA generativa y modelos discriminativos: los primeros simulan lenguaje humano y pueden ser *forzados* a servir otras tareas, mientras que los modelos discriminativos no generativos están diseñados para responder con precisión en tareas más limitadas.

## Catacterísticas de Jev

<!-- ### Inputs -->
<!-- Jev requiere de dos cosas para responder: el _estado_ y las preguntas tipadas. -->
<!-- #### Estado -->
<!-- El _estado_ es el contexto que recibe Jev, que a diferencia de los LLM, donde son texto o mensajes de chat, acá pueden ser tres: -->
<!-- 1. **Mensajes**: -->
<!-- 2. **Objetos**: -->
<!-- 3. **Valores**: _arrays_ -->

### Tipos de preguntas

Jev puede responder tres tipos de preguntas, y sus respuestas dependen del tipo de pregunta usado:

| Tipo | Descripción | Ejemplo | *Output* |
|------------|------------------------|-----------------|-------------------|
| ***Noul*** | Responde con la probabilidad entre 0 y 1 de que la respuesta sea afirmativa o que lo planteado sea cierto. | *¿Estos datos son nombres de humanos?* | `0.93` |
| **Elección** | Elige entre distintas categorías, y entrega las probabilidades para cada una, junto a la confianza de su elección | *¿Estos nombres son masculinos o femeninos?* | `masculino` `confidence: 9.98` |
| **Puntaje** | Evalúa el valor dentro de un espectro y retorna el puntaje y su confianza. El puntaje irá entre 0 y `n-1` de la cantidad de cortes en el espectro. | *¿Qué tan positiva o negativa es esta opinión?* (*Muy positiva*, *Neutra*, *Muy negativa*) | `1.4` `confidence: 0.82` |

Estas preguntas se aplican sobre el **estado** que le entreguemos a Jev, que a diferencia de los LLM (donde son texto o mensajes de chat), aquí puede ser un sólo mensaje, un objeto con varios atributos, o un *array* de valores. Es decir que puede aplicarse a elementos simples, complejos, o múltiples elementos al mismo tiempo.

### Respuestas tipadas

{{< icono-lateral "clipboard-check" >}}

Jev **siempre** responde valores del tipo solicitado, ya sean probabilidades o categorías, con puntajes de confianza, si corresponden. Esto hace que su output sea apropiado para software, y excelente para análisis de datos. Nunca más tendrás que escirbir prompts para que la IA responda exactamente lo que quieres!

### Confianza

{{< icono-lateral "user-check" >}}

Una diferencia clave co otras IAs es que Jev siempre indica su puntaje de **confianza**, que expresa qué tan seguro está el modelo de su respuesta. Esto significa que la IA transparenta la incertidumbre, y por lo tanto permite **tomar mejores decisiones sobre sus respuestas** para evitar *alucinaciones* por diseño. Es decir, podrías filtrar respuestas de baja confianza, cuando un modelo de lenguaje tradicional te habría chamullado.

## Usando Jev sobre conjuntos de datos en R

En R podemos usar Jev facilmente gracias al [paquete `JevR`](https://github.com/mountainmath/jevr), desarrollado por [Jens von Bergmann](https://mountainmath.ca/mountain_math/about).

Para instalarlo, ejecuta:

``` r
pak::pak("mountainMath/JevR")
```

{{< icono "key" >}} Luego debes ir a [la página de TypeSafe](https://console.typesafe.ai/home), acceder a tu cuenta, entrar a *API Keys* y generar una llave de API, y luego guardarla en tu archivo `.Renviron` (que puedes abrir con `usethis::edit_r_environ()`) de la siguiente manera:

    TYPESAFE_API_KEY=apikey_71871837648237_64827364823642734

{{< info "Recuerda reiniciar R para que se lea tu archivo de entorno, o ejecutar `readRenviron()` para actualizar los valores." >}}

### Prueba de Jev en R

Hagamos una primera prueba completa con Jev, y luego veremos paso a paso cómo se usa:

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

    <jev_response> model: jev-1.14.0  tokens in/out: 365 / 82 
      bonito (noul): p(yes) = 0.690 
      peligro (noul): p(yes) = 0.460 
      color (choice): gris  [confidence 0.71] 

Como vemos, la función `jev()` requiere de un *estado* (el contenido que se quiere evaluar) y de *preguntas* dispuestas dentro de una lista. Lamentablemente, Jev no cree que los mapaches sean muy bonitos 😠

Luego podemos consultar las **probabilidades** de las respuestas:

``` r
jev_probabilities(respuesta, 3)
```

    # A tibble: 4 × 4
      option probability chosen confidence
      <chr>        <dbl> <lgl>       <dbl>
    1 cafe          0.14 FALSE        0.71
    2 gris          0.78 TRUE         0.71
    3 negro         0.08 FALSE        0.71
    4 verde         0    FALSE        0.71

Y podemos ordenar las respuestas como una tabla:

``` r
jev_tidy(respuesta)
```

    # A tibble: 1 × 7
      bonito peligro color color_confidence .model     .input_tokens .output_tokens
       <dbl>   <dbl> <chr>            <dbl> <chr>              <int>          <int>
    1   0.69    0.46 gris              0.71 jev-1.14.0           365             82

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

    # A tibble: 7 × 1
      nombres  
      <chr>    
    1 Mapache  
    2 Gallina  
    3 Gato     
    4 Rata     
    5 Perro    
    6 Cocodrilo
    7 Culebra  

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

    $domestico
    <jev_question: noul >
    {
      "type": "noul",
      "instructions": "¿Se trata de animales domésticos?"
    } 

    $tipo
    <jev_question: choice >
    {
      "type": "choice",
      "instructions": "¿Qué tipo de animal es?",
      "criteria": {
        "mamifero": "Mamífero",
        "ave": "Ave",
        "reptil": "Reptil"
      }
    } 

    $amistad
    <jev_question: score >
    {
      "type": "score",
      "instructions": "¿Qué tan amigables son estos animales?",
      "criteria": [
        "Peligroso",
        "Amigable"
      ]
    } 

Luego aplicamos las preguntas a toda la tabla de datos con `jev_map()`:

``` r
# ejecutar consultas
resultados <- jev_map(datos, preguntas)

# unir resultados con datos originales
resultados |>
  bind_cols(datos) |>
  relocate(nombres)
```

En este caso, el *dataframe* tiene una columna, entonces las preguntas se evalúan sólo contra ese *estado*, pero si el *dataframe* tiene múltiples columnas, cada fila se va a entregar como *estado*, por lo que el modelo podrá responder las preguntas **basándose en toda la información de cada fila u observación**.

Veamos la respuesta:

| nombres   | domestico | tipo     | tipo_confidence | amistad | amistad_confidence |
|:----------|----------:|:---------|---------------:|--------:|------------------:|
| Mapache   |      0.08 | mamifero |               1 |    0.13 |               0.74 |
| Gallina   |      0.94 | ave      |               1 |    0.98 |               0.96 |
| Gato      |      0.90 | mamifero |               1 |    0.98 |               0.96 |
| Rata      |      0.22 | mamifero |               1 |    0.22 |               0.56 |
| Perro     |      0.92 | mamifero |               1 |    0.99 |               0.98 |
| Cocodrilo |      0.04 | reptil   |               1 |    0.00 |               1.00 |
| Culebra   |      0.09 | reptil   |               1 |    0.40 |               0.20 |

A partir de los animales, obtenemos todas las columnas con las respuestas de la IA, incluyendo el valor de la **confianza** del modelo en cada respuesta.

Por ejemplo, podemos ver en la columna `domestico` que la **veracidad** (*noul*) de la pregunta por si son animales domésticos está cercana a `1` en gallinas 🐓, perros 🐕 y gatos 🐈, pero no a cocodrilos 🐊 ni culebras 🐍, que están casi en `0`.

La pregunta de **elección** sobre `tipo` de animal clasifica con 100% de confianza en todos los animales, confirmando que son respuestas confiables.

La pregunta de **puntaje** por la *amistad* de cada animal, un criterio más subjetivo, indica que gatos y perros son muy amistosos, y que los cocodrilos no lo son en absoluto, pero con mapaches 🦝 y ratas 🐀 pasa algo interesante: indica que son poco amigables, pero que tiene poca confianza en su respuesta (0.60 y 0.24, respectivamente), quizás porque estos animales dependen mucho de su contexto (pueden ser mapaches rabiosos versus domesticados y de ciudad, o ratas de plaga versus ratitas de mascota).

{{< cuadro "Recomiendo usar Jev para tareas de clasificación de datos, así como para crear nuevas variables a partir de la información, principalmente porque es más preciso y confiable que un LLM, pero también porque es mucho más barato que la IA generativa!" >}}
{{< etiqueta "inteligencia artificial" >}}
