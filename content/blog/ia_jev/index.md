---
title: >-
  Jev, una inteligencia artificial que responde con probabilidades,
  clasificaciones y nivel de confianza
subtitle: Modelos discriminativos de IA no generativa para clasificar datos en R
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
  Hace pocos meses se lanzó Jev, un modelo de IA no generativa cuya función es
  discriminativa y clasificatoria: responde con probabilidades en vez de con
  lenguaje. Esto lo vuelve increíblemente útil (y rápido y económico!) para
  tareas de evaluación y clasificación de datos, por ejemplo para validar datos
  bajo distintos criterios, revisar casos según una rúbrica, clasificar textos o
  filas de datos, derivar revisiones humanas y más!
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

Sin embargo, existen otros tipos de IA. [Jev](https://typesafe.ai/blog/introducing-system-one-models-and-jev) es un modelo de **inteligencia artificial *no* generativa** que [TypeSafe](https://typesafe.ai) lanzó en septiembre de 2026. A diferencia de los modelos generativos que ya conocemos, como Claude o ChatGPT, Jev *no* es generativo, porque su *output* son **probabilidades en vez de texto**.

Se trata de un modelo discriminativo que se usa para tareas de clasificación: recibe una pregunta junto a sus posibles respuestas, y entrega la **probabilidad** de cada una de ellas. A partir de esas probabilidades se obtiene la respuesta más probable y un puntaje de confianza.

{{< imagen "jev_featured.png" >}}

La **diferencia** entre los modelos generativos (LLM) y modelos discriminativos como Jev puede entenderse con una analogía basada en la [teoría de los dos sistemas de pensamiento de Daniel Kahneman](https://en.wikipedia.org/wiki/Thinking,_Fast_and_Slow#Two_systems):
- Los pensamientos del *sistema 1* son rápidos, inconscientes e instintivos, parecidos a la forma en que opera Jev,
- Los pensamientos del *sistema 2* son más reflexivos, lentos y conscientes, parecidos al proceso que *simula pensamiento* en los modelos de lenguaje (LLM) de la inteligencia artificial generativa.

Por esta razón, TypeSafe denomina a Jev como un **modelo de sistema 1** (*system one*). Internamente, Jev puede ser similar a otras IA (también está basado en *transformers*, como los LLM), pero su forma de responder, y por consiguiente su aplicabilidad, son muy distintas.

## Comparación de IA generativa versus modelos discriminativos

Al igual que otras IA, Jev recibe texto en lenguaje natural, pero retorna **valores *tipados*** junto a sus probabilidades.

Esto marca la diferencia en tareas donde necesitas evaluar uno o más planteamientos sobre un conjunto de datos, o donde requieres clasificar las observaciones en categorías.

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

{{< icono "circle-info" >}} Aquí se ve la diferencia principal entre IA generativa y modelos discriminativos: los primeros **simulan lenguaje humano** y pueden ser *forzados* a servir otras tareas, mientras que los modelos discriminativos están diseñados para **responder de forma precisa y calibrada** en tareas más acotadas.

{{< relacionada "/blog/ia_r/" >}}

## Casos de uso de modelos discriminativos

Sirven para tareas donde necesitamos aplicar el mismo criterio a muchas observaciones, y obtener respuestas estables que podamos usar directamente como datos.

Algunos casos de uso:

- {{< icono "layer-group" >}} **Clasificar observaciones** en categorías, para procesar miles de filas de una tabla usando IA y crear nuevas variables a partir de la información existente.
- {{< icono "file-circle-check" >}} **Validar textos** bajo distintos criterios, por ejemplo, revisar si miles de descripciones cumplen con ciertos requisitos de contenido o formato.
- {{< icono "list-check" >}} **Evaluar casos bajo una rúbrica**, transformando cada criterio de la rúbrica en una pregunta *noul* o de puntaje, para evaluar cientos de miles de casos de forma consistente.
- {{< icono "comments" >}} **Codificar respuestas abiertas** de encuestas, asignando cada respuesta a una categoría temática o a varias, usando una pregunta *noul* por cada categoría.
- {{< icono "face-smile" >}} **Análisis de sentimiento**, ubicando opiniones, comentarios o reclamos dentro de una escala que va de muy negativo a muy positivo.
- {{< icono "broom" >}} **Revisar la calidad de los datos**, confirmando si los valores de una columna son los que deberían (nombres, direcciones, etc.).
- {{< icono "newspaper" >}} **Clasificar noticias, documentos o proyectos** según su temática o sector, por ejemplo, clasificar proyectos de inversión pública según si son de salud, educación, etc.
- {{< icono "shield-halved" >}} **Moderar contenido**, detectando comentarios ofensivos, *spam* o mensajes que requieren atención urgente.
- {{< icono "robot" >}} **Revisar respuestas de otras IA**, usando a Jev para evaluar si una respuesta generada por un LLM contiene información inventada, se sale del tema o cumple con lo solicitado.
- {{< icono "user-check" >}} **Priorizar revisiones humanas**, usando la confianza de cada respuesta para que las personas sólo revisen manualmente los casos donde el modelo tiene dudas, en vez de revisar todo.

## Características de Jev

<!-- ### Inputs -->
<!-- Jev requiere de dos cosas para responder: el _estado_ y las preguntas tipadas. -->
<!-- #### Estado -->
<!-- El _estado_ es el contexto que recibe Jev, que a diferencia de los LLM, donde son texto o mensajes de chat, acá pueden ser tres: -->
<!-- 1. **Mensajes**: -->
<!-- 2. **Objetos**: -->
<!-- 3. **Valores**: _arrays_ -->

### Tipos de preguntas

Jev puede responder 3 tipos de preguntas, y sus respuestas dependen del tipo de pregunta usado:

| Tipo | Descripción | Ejemplo | *Output* |
|-----|-------------------------------------|----------------------|---------|
| ***Noul*** | Pregunta de verdadero o falso. Responde con la probabilidad (entre 0 y 1) de que lo planteado sea cierto, donde 1 es la más alta probabilidad de que sea verdadero, y 0,5 significa que el modelo no está seguro. | *¿Estos datos son nombres de humanos?* | `0.93` |
| **Elección** | Elige entre categorías sin orden. Entrega la probabilidad de cada categoría; la respuesta es la categoría más probable, junto a la confianza de esa elección. | *¿Estos nombres son masculinos o femeninos?* | `masculino` `confidence: 0.98` |
| **Puntaje** | Ubica el valor dentro de una escala de opciones ordenadas. El puntaje es el promedio de las posiciones ponderado por sus probabilidades, entre 0 y `n-1`, donde `n` es la cantidad de opciones. | *¿Qué tan positiva o negativa es esta opinión?* (*Muy negativa*, *Neutra*, *Muy positiva*) | `1.4` `confidence: 0.82` |

Las preguntas de **elección** siempre entregan una sola categoría. Si necesitas que una observación pueda pertenecer a varias categorías a la vez, conviene hacer varias preguntas *noul*, una por cada categoría.

En el ejemplo del **puntaje**, la primera opción (\_Muy negativa) corresponde a 0 y la última (\_Muy positiva) a 2, así que un puntaje de `1.4` indica una opinión que se inclina hacia lo positivo.

{{< detalles "Sobre el _input_ o _estado_ en Jev" >}}

Estas preguntas se aplican sobre el **estado** que le entreguemos a Jev, que puede ser un texto, un objeto con varios atributos (por ejemplo, las columnas de una fila de datos), o un *array* de textos (por ejemplo, los mensajes de una conversación). Un *array* se evalúa como un solo estado: las preguntas se responden considerando todo su contenido en conjunto, y no cada elemento por separado. Para evaluar varios elementos por separado hay que hacer una consulta por cada uno, que es lo que haremos más adelante con `jev_map()`.

También hay que considerar que todas las preguntas de una consulta se responden en paralelo, así que si una pregunta depende de la respuesta de otra, hay que hacerlas en consultas separadas.

{{< /detalles >}}

### Respuestas *tipadas*

{{< icono-lateral "clipboard-check" >}}

Jev siempre responde valores del tipo solicitado, ya sean probabilidades, categorías o puntajes, acompañados de su confianza. Esto hace que su *output* sea más apropiado para software que para humanos, y que sea excelente para análisis de datos, porque **las respuestas son estables**. Puedes pedirle 10.000 inferencias y el 100% de las respuestas serán del tipo que especificaste. Ya no necesitas escribir *prompts* eternos para obligar a la IA a responder en el formato que quieres!

### Confianza

{{< icono-lateral "user-check" >}}

Una diferencia clave con otras IA es que Jev siempre indica su puntaje de **confianza**, que expresa qué tan seguro está el modelo de su respuesta. Esto transparenta la incertidumbre del modelo, y permite tomar mejores decisiones sobre sus respuestas: por ejemplo, podrías filtrar o revisar manualmente las respuestas de baja confianza, en casos en que un modelo de lenguaje tradicional te habría chamullado con total seguridad 😂

{{< detalles "Sobre al _confianza_ en Jev" >}}

La confianza se calcula a partir de las mismas probabilidades que entrega el modelo. Jev solamente produce la distribución de probabilidades entre las opciones de cada pregunta, y luego la API calcula, con fórmulas fijas, la respuesta elegida, el puntaje y la **confianza**. En las preguntas *noul* y de elección, la confianza mide qué tan concentrada está la probabilidad en la opción más probable: vale 0 cuando todas las opciones son igual de probables (por ejemplo, 50% y 50% en una pregunta de verdadero o falso), y 1 cuando toda la probabilidad se concentra en una sola opción. En las preguntas de puntaje se calcula de otra forma, considerando qué tan dispersas están las probabilidades a lo largo de la escala en torno a la opción más probable: si las probabilidades se reparten entre extremos opuestos de la escala, la confianza baja.

Por lo mismo, una confianza alta indica que el modelo está seguro, pero no garantiza que acierte. Ambas cosas coinciden sólo si el modelo está bien **calibrado**, es decir, si sus probabilidades corresponden a la frecuencia real con la que acierta (que de todas las respuestas con 80% de probabilidad, aproximadamente el 80% sean correctas).

{{< icono "triangle-exclamation" >}} TypeSafe aún no ha publicado detalles técnicos para verificar la calibración del modelo.

{{< /detalles >}}

## Usando Jev sobre conjuntos de datos en R

En R podemos usar Jev fácilmente gracias al [paquete `{JevR}`](https://github.com/mountainmath/jevr), desarrollado por [Jens von Bergmann](https://mountainmath.ca/mountain_math/about).

Para instalarlo, ejecuta:

``` r
pak::pak("mountainMath/JevR")
```

{{< icono "key" >}} Luego debes ir a [la página de TypeSafe](https://console.typesafe.ai/home), acceder a tu cuenta, entrar a *API Keys* y generar una llave de API, y luego guardarla en tu archivo `.Renviron` (que puedes abrir con `usethis::edit_r_environ()`) de la siguiente manera:

    TYPESAFE_API_KEY=apikey_71871837648237_64827364823642734

{{< info "Recuerda reiniciar R para que se lea tu archivo de entorno, o ejecutar `readRenviron()` para actualizar los valores." >}}

### Probando Jev en R

Hagamos una primera prueba completa con Jev, y luego veremos paso a paso cómo se usa.

Como estamos en mi blog, le vamos a preguntar a la IA sobre mapaches:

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
```

Como vemos, la función `jev()` requiere de un *estado* (el contenido que se quiere evaluar) y de *preguntas* dispuestas dentro de una `list()`.

``` r
respuesta
```

    <jev_response> model: jev-1.14.0  tokens in/out: 365 / 82 
      bonito (noul): p(yes) = 0.700 
      peligro (noul): p(yes) = 0.450 
      color (choice): gris  [confidence 0.68] 

Lamentablemente, Jev no cree[^1] que los mapaches sean muy bonitos 😠

Podemos consultar las **probabilidades** de las respuestas:

``` r
jev_probabilities(respuesta, 3)
```

    # A tibble: 4 × 4
      option probability chosen confidence
      <chr>        <dbl> <lgl>       <dbl>
    1 cafe          0.16 FALSE        0.68
    2 gris          0.76 TRUE         0.68
    3 negro         0.08 FALSE        0.68
    4 verde         0    FALSE        0.68

Y podemos ordenar las respuestas como una tabla:

``` r
jev_tidy(respuesta)
```

    # A tibble: 1 × 7
      bonito peligro color color_confidence .model     .input_tokens .output_tokens
       <dbl>   <dbl> <chr>            <dbl> <chr>              <int>          <int>
    1    0.7    0.45 gris              0.68 jev-1.14.0           365             82

{{< relacionada "/blog/inteligencia_artificial_mall/" >}}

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
```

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

Si ejecutamos el objeto `preguntas`, vemos `{JevR}` creó una lista con las preguntas redactadas en JSON para ser entregadas a la API del modelo:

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

Luego aplicamos las preguntas a toda la tabla de datos con `jev_map()` para que el modelo las evalúe y responda:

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

{{< relacionada "/blog/datos_estructurados_llm/" >}}

Por ejemplo, podemos ver en la columna `domestico` que la **probabilidad** de que sean animales domésticos (pregunta *noul*) está cercana a `1` en gallinas 🐓, perros 🐕 y gatos 🐈, pero no en cocodrilos 🐊 ni culebras 🐍, que están casi en `0`.

La pregunta de **elección** sobre el `tipo` de animal tiene confianza 1 en todos los animales, lo que significa que el modelo concentró toda la probabilidad en una sola categoría. Esto indica que el modelo está seguro de sus clasificaciones, aunque no garantiza que acierte, por lo que siempre conviene revisar una muestra de los resultados.

La pregunta de **puntaje** por la *amistad* de cada animal, un criterio más subjetivo, tiene sólo dos opciones, así que el puntaje va entre 0 (*Peligroso*) y 1 (*Amigable*). Los resultados indican que gatos y perros son muy amistosos, y que los cocodrilos 🐊 no lo son en absoluto ☹️, pero con mapaches 🦝 y ratas 🐀 pasa algo interesante: indica que son poco amigables, pero con poca confianza en su respuesta (0.60 y 0.24, respectivamente). En un puntaje, una **confianza baja** significa que las probabilidades están repartidas entre ambos extremos de la escala, lo que tiene sentido porque estos animales dependen mucho de su contexto (pueden ser mapaches rabiosos versus domesticados y de ciudad, o ratas de plaga versus ratitas de mascota).

{{< cuadro "Recomiendo usar Jev para tareas de clasificación de datos, así como para crear nuevas variables a partir de la información, principalmente porque sus respuestas son estables y vienen acompañadas de una medida de incertidumbre, pero también porque es mucho más económico y rápido que los LLM en estas tareas!" >}}
{{< etiqueta "inteligencia artificial" >}}

[^1]: **Nunca olvidar** que las inteligencias artificiales pueden cometer errores!
