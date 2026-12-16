---
title: Herramientas básicas para programar con R
subtitle: Tutorial para programar en R, nivel intermedio
author: Bastián Olea Herrera
date: '2025-02-14'
modified: '2026-12-16'
freeze: true
format:
  hugo-md:
    output-file: index
    output-ext: md
    mermaid:
      theme: neutral
weight: 4
series: Introducción a R
categories:
  - Tutoriales
tags:
  - básico
  - funciones
  - control de flujo
  - loops
excerpt: >-
  En este tutorial veremos herramientas de programación que flexibilizarán mucho
  nuestras capacidades de análisis de datos: crear nuestras propias herramientas
  (funciones), decidir qué ocurre en nuestros procesos según los datos (control
  de flujo), y repetir operaciones automáticamente (iteraciones o _loops_).
  Continuamos los ejemplos del tutorial de introducción a R, así que es ideal
  para seguir aprendiendo.
execute:
  error: true
---


<meta name="mermaid-theme" content="neutral"/>
<script  src="index_files/libs/quarto-diagram/mermaid.min.js"></script>
<script  src="index_files/libs/quarto-diagram/mermaid-init.js"></script>
<link  href="index_files/libs/quarto-diagram/mermaid.css" rel="stylesheet" />

{{< imagen "r_intermedio_featured.png" "400px" >}}

{{< icono "circle-info" >}} Este es el segundo tutorial de una [serie de materiales introductorios](./blog/r_introduccion/) para aprender el lenguaje de programación R orientado al análisis de datos.

[En el tutorial anterior vimos los principios más fundamentales del lenguaje R](./blog/r_introduccion/r_basico/): objetos, vectores, comparaciones y funciones, para familiarizarnos con R y entender su funcionamiento básico.

{{< relacionada "/blog/r_introduccion/r_basico/" "Tutorial anterior" >}}

En este segundo tutorial aprenderemos herramientas de programación fundamentales: **funciones, condicionales** y ***loops***, que flexibilizarán mucho nuestras capacidades de análisis de datos, abriendo infinitas posibilidades!

Aprenderemos a:

1.  {{< icono "magnifying-glass-chart" >}} Crear herramientas que nos permitan hacer lo que necesitamos (crear **funciones**)
2.  {{< icono "arrows-split-up-and-left" >}} Condicionar lo que queremos que ocurra en nuestros procesos (**controlar** el flujo)
3.  {{< icono "repeat" >}} Hacer lo que necesitamos repetidamente (realizar iteraciones o ***loops***)

{{< cuadro "Hasta ahora hemos **usado** las herramientas que R trae incluidas, como `mean()`, `paste()` o `ifelse()`. En este tutorial daremos el salto a **crear nuestras propias herramientas**, y a combinarlas para automatizar nuestro trabajo." >}}

A lo largo del tutorial vamos a ir retomando varios de los ejemplos del [tutorial anterior](./blog/r_introduccion/r_basico/), para ver cómo estas nuevas herramientas nos permiten resolverlos de mejor manera.

{{< indice >}}

------------------------------------------------------------------------

## Crear funciones

{{< icono-lateral "screwdriver-wrench" >}}

La creación de funciones nos abre todo un nuevo mundo en el uso de R para analizar datos: ya no dependerás de las herramientas existentes, sino que vas a **crear nuevas herramientas** adaptadas a tus necesidades!

{{< info "Recordemos que [las funciones en R](/blog/r_introduccion/r_basico/#funciones) son pequeños programas que puedes usar para que ejecuten una _funcionalidad_ sobre tus datos." >}}

Con funciones vas a poder **personalizar** tus herramientas para analizar datos, y vas a poder realizar tus análisis mucho **más rápido** al recurrir a funciones que [condensen acciones repetitivas.](./blog/repetirse/)

Las funciones también ayudan a **simplificar** un proceso largo y complejo en una elegante función llamada `procesar_datos()` o similar, o poder generar un gráfico detallado y atractivo tan sólo con llamar algo como `graficar()`!

{{< relacionada "/blog/repetirse/" >}}

Toda función tiene tres partes: los **argumentos**, que son los datos que entran a la función; el **cuerpo**, que es el código que la función ejecuta con esos argumentos, y el **resultado**, que es lo que la función nos entrega al terminar.

<div class="cuadros-verticales">
<div class="cuadro-vertical" style="width: fit-content;">
<b>Función</b> <code> function()</code>
<div class="cuadros-verticales" style="margin-top: 8px; align-items: stretch;">
<div class="cuadro-vertical" style="margin: 4px 0;"><b>Argumentos</b><br>Datos u opciones</div>
<div class="cuadro-vertical" style="margin: 4px 0;"><b>Cuerpo</b><br>Procesamiento interno</div>
<p class="flecha">↓</p>
<div class="cuadro-vertical" style="margin: 4px 0;"><b>Resultado</b><br>
<code>return()</code>
</div>
</div>
</div>
</div>

Para **crear una función** se usa, valga la redundancia, la función `function()`. Dentro de los paréntesis de `function()` se definen los **argumentos**, que, [como vimos en el tutorial anterior](./blog/r_introduccion/r_basico/#funciones), son los elementos que pasamos *dentro* de la función, como datos, opciones y otros.

Luego de `function()` se abren unas llaves `{ }`, dentro de las cuales definiremos el **cuerpo** de la función, que es lo que hará con los argumentos que le entregamos, y lo que retornará. Con **retornar** nos referimos al producto final de esta función; es decir, lo que nos entrega al ejecutarla.

Finalmente, la función se [asigna](./blog/r_introduccion/r_basico/#asignaciones) a un nombre con `<-`, igual que cualquier otro objeto en R.

``` r
nombre_de_la_funcion <- function(argumento) {
# cuerpo de la función
# ...

# resultado
return(...)
}
```

### Ejemplos de funciones básicas

Definamos el nombre, los argumentos, y el cuerpo de una nueva función:

``` r
multiplicar_mil <- function(cifra) {
  cifra * 1000
}
```

En este ejemplo:

- Creamos una función que se llamará `multiplicar_mil()`.
- La función tendrá un solo argumento, llamado `cifra`.
- Dentro del cuerpo de la función, vemos que el objeto `cifra`, que viene desde el argumento, se multiplica por 1000.
- Como esta es la única y última operación dentro del cuerpo de la función, la función retornará el resultado de lo último que se ejecuta en ella.

{{< info "Para poder _usar_ la función, debes **ejecutar** el código que la crea, para que así aparezca en tu entorno de R (_environment_). Si modificas la función, tienes que volver a ejecutar el código para que el cambio se aplique!" >}}

Probemos nuestra primera función:

``` r
multiplicar_mil(cifra = 4)
```

    [1] 4000

Como la función tiene un sólo argumento, podemos omitir su nombre:

``` r
multiplicar_mil(4)
```

    [1] 4000

En ambos casos, el número `4` pasa dentro de la función como el objeto `cifra`.

``` r
multiplicar_mil("hola")
```

    Error in `cifra * 1000`:
    ! non-numeric argument to binary operator

Como no se pueden hacer operaciones matemáticas con textos, la función nos entrega un **error** si le damos un texto!

``` r
multiplicar_mil(c(32, 65, 87))
```

    [1] 32000 65000 87000

Por otro lado, como las [operaciones sobre vectores](./blog/r_introduccion/r_basico/#vectores) se aplican a todos sus elementos, nuestra función también funciona con un vector de varios números!

Hagamos otro ejemplo de función:

``` r
saludar <- function(persona) {
  paste("¡Hola ", persona, "!", sep = "")
}

saludar("Caro")
```

    [1] "¡Hola Caro!"

En esta función, el argumento `persona` es puesto dentro de [la función `paste()`](./blog/r_introduccion/r_basico/#redactar-textos), que genera un texto a partir de los argumentos.

``` r
personas <- c("Basti", "Paula", "Catherine", "Luis", "María José")

saludar(personas)
```

    [1] "¡Hola Basti!"      "¡Hola Paula!"      "¡Hola Catherine!" 
    [4] "¡Hola Luis!"       "¡Hola María José!"

Como en el segundo ejemplo se le entrega un vector a la función, `paste()` produce múltiples textos con cada elemento del vector. O sea que nuestra función sirve tanto para múltiples elementos como para uno solo.

Pasemos a una versión más compleja de la función anterior:

``` r
saludar <- function(persona) {
  
  # pasar el nombre a mayúsculas
  nombre_mayuscula <- toupper(persona)
  
  # crear un saludo uniendo el texto con el argumento
  saludo <- paste("¡Hola ", nombre_mayuscula, "!", sep = "")
  
  # crear números al azar
  números <- sample(1:99, length(persona)) # uno por persona
  
  # agregar números de la suerte
  saludo_2 <- paste(saludo, "Tu número de la suerte es", números)
  
  return(saludo_2)
}

saludar(personas)
```

    [1] "¡Hola BASTI! Tu número de la suerte es 45"     
    [2] "¡Hola PAULA! Tu número de la suerte es 95"     
    [3] "¡Hola CATHERINE! Tu número de la suerte es 83" 
    [4] "¡Hola LUIS! Tu número de la suerte es 92"      
    [5] "¡Hola MARÍA JOSÉ! Tu número de la suerte es 40"

En este caso, dentro del cuerpo de la función estamos realizando **varias operaciones**. Dentro de una función podemos crear nuevos objetos, y usar esos nuevos objetos para realizar otras operaciones sobre ellos.

{{< info "Los objetos que crees dentro de las funciones no salen a tu entorno de R! Solamente sale el resultado de la función (a menos que uses el operador `<<-`)" >}}

En el ejemplo, el argumento `persona` de la función es transformado a mayúsculas con `toupper()`, y luego se inserta dentro del texto con `paste()`. Después, con [la función `sample()`](./blog/r_introduccion/r_basico/#números-al-azar) se crea un vector de números al azar que contiene tantos números como elementos tenga el vector que viene del argumento, para que haya un número por persona. Finalmente, se usa nuevamente `paste()` para agregar el número aleatorio, y se entrega el objeto final, que será lo que la función retorna.

### Funciones con varios argumentos

Las funciones pueden tener más de un argumento. Creemos una función que use dos argumentos para calcular una estimación de tiempo de viaje a partir de una velocidad y una distancia dados:

``` r
calcular_tiempo <- function(velocidad, distancia) {
  
  # el tiempo de viaje equivale a la distancia dividida por la velocidad
  tiempo <- distancia/(velocidad/60) # pasar km/h a km/minutos
  
  paste("Tiempo de viaje:", round(tiempo, 1), "minutos")
}

calcular_tiempo(velocidad = 20, distancia = 5)
```

    [1] "Tiempo de viaje: 15 minutos"

Ambos argumentos pasan como los objetos respectivos, `velocidad` y `distancia`, al cuerpo de la función. Dentro de `function()` simplemente se usan los argumentos dentro del cuerpo de la función para calcular lo necesario.

{{< icono "circle-info" >}} Si ponemos los argumentos en el orden en que se especifican en la función, no es necesario que pongamos el nombre del argumento antes del valor:

``` r
calcular_tiempo(velocidad = 22, distancia = 6)
```

    [1] "Tiempo de viaje: 16.4 minutos"

``` r
calcular_tiempo(22, 6)
```

    [1] "Tiempo de viaje: 16.4 minutos"

### Argumentos por defecto

También podemos especificar valores por defecto para los argumentos al momento de crear la función. Estos valores por defecto serán aplicados si es que la persona que usa la función no define los argumentos.

``` r
# ejecutar función sin argumentos
saludar()
```

    Error in `saludar()`:
    ! argument "persona" is missing, with no default

Como no definimos los argumentos, la función retorna un error. Modifiquemos la función para que tenga argumentos por defecto:

``` r
# actualizar función con valores por defecto
saludar <- function(
    persona = "amistad") {
  paste("¡Hola ", persona, "!", sep = "")
}

# volver a ejecutar sin argumentos
saludar()
```

    [1] "¡Hola amistad!"

Ahora la función no tira un error si no se definen los argumentos!

Los argumentos por defecto son más útiles cuando representan un valor que **casi siempre** va a ser el mismo, pero que en algunos casos podríamos querer cambiar.

[En el tutorial anterior calculamos edades](./blog/r_introduccion/r_basico/#ejemplos-de-vectores) restándole los años de nacimiento al año actual. Convirtamos ese cálculo en una función, donde el año actual tenga un valor por defecto:

``` r
calcular_edad <- function(año, año_actual = 2026) {
  año_actual - año
}

años <- c(1992, 1997, 1986, 1980, 1999)

calcular_edad(años)
```

    [1] 34 29 40 46 27

Como no especificamos `año_actual`, la función usó el valor por defecto. Pero si queremos saber qué edad tendrán estas personas en otro año, simplemente cambiamos el argumento:

``` r
calcular_edad(años, año_actual = 2030)
```

    [1] 38 33 44 50 31

### Ejemplo de función

En el tutorial anterior hicimos un ejercicio de [calcular un presupuesto](./blog/r_introduccion/r_basico/#ejemplos-de-objetos) para comprar pizzas y bebidas. Para cambiar las cantidades o los precios teníamos que modificar los objetos y volver a ejecutar todas las líneas.
Ahora podemos guardar todo ese procedimiento dentro de una función:

``` r
calcular_presupuesto <- function(
    presupuesto, 
    pizzas, 
    bebidas,
    precio_pizza = 12000, 
    precio_bebida = 2500) {
  
  # calcular el gasto total
  gasto_total <- (pizzas * precio_pizza) + (bebidas * precio_bebida)
  
  # restarlo al presupuesto
  resultado <- presupuesto - gasto_total
  
  return(resultado)
}

calcular_presupuesto(presupuesto = 100000, pizzas = 4, bebidas = 2)
```

    [1] 47000

Obtuvimos el mismo resultado que en el [tutorial anterior](./blog/r_introduccion/r_basico/#ejemplos-de-objetos), pero ahora con una sola línea!

Si queremos probar con otras cantidades, o si sube el precio de las pizzas, solamente cambiamos los argumentos:

``` r
calcular_presupuesto(presupuesto = 30000, pizzas = 2, bebidas = 2, precio_pizza = 15000)
```

    [1] -5000

{{< detalles "Cómo guardar las funciones" >}}

A medida que vayas creando funciones, conviene guardarlas en un script aparte (por ejemplo, `funciones.R`), para que tu script principal quede más corto y ordenado.

Luego, al principio de tu script principal, cargas todas tus funciones con la función `source()`, que ejecuta todo el código de otro script:

``` r
# cargar las funciones propias
source("funciones.R")
```

Esto funciona mejor si trabajas con [proyectos de RStudio](./blog/r_introduccion/proyectos/), para que las rutas a los archivos siempre funcionen.

{{< icono "star" >}} Eventualmente puedes guardar una o varias funciones en [un paquete de R](./blog/desarrollo_paquetes/) para poder compartirlas de mejor forma con la comunidad!

{{< /detalles >}}

{{< icono "pencil" >}} ***Ejercicio:***

Crea una función llamada `promedio_redondeado()` que reciba un vector de números y entregue su promedio redondeado. Agrega un segundo argumento, `decimales`, que por defecto sea 1. Luego, úsala para calcular el promedio de las edades que calculamos con `calcular_edad()`.

{{< detalles "Ver una posible solución" >}}

``` r
promedio_redondeado <- function(x, decimales = 1) {
  round(mean(x), digits = decimales)
}

edades <- calcular_edad(años)

promedio_redondeado(edades)
```

    [1] 35.2

``` r
promedio_redondeado(edades, decimales = 0)
```

    [1] 35

Fíjate que dentro de nuestra función estamos usando dos funciones, `mean()` y `round()`, una dentro de la otra.

{{< /detalles >}}

Si quieres ver un ejemplo de cómo una función puede ahorrarnos mucho trabajo al consultar datos, revisa esta publicación:

{{< relacionada "/blog/funcion_consultar_datos/" >}}
{{< etiqueta "funciones" >}}

## Control de flujo

{{< icono-lateral "arrows-split-up-and-left" >}}

Las estructuras de control de flujo son el conjunto de reglas que hacen que, dentro de un proceso de análisis de datos, se realicen (o no) ciertas acciones si es que se cumplen condiciones específicas. En otras palabras, es una forma de hacer que tu proceso de análisis de datos adquiera *fluidez*, al definir momentos en los que **el flujo del procesamiento es determinado por las condiciones que tú definas**.

*¿En qué situaciones podría ser útil el control de flujo del código?*

- {{< icono "filter" >}} Si un dato no cumple con un criterio específico, corregirlo o descartarlo.
- {{< icono "broom" >}} Si los datos llegan en cierto estado, o con ciertas particularidades, realizar un paso extra de limpieza.
- {{< icono "chart-column" >}} Si dentro de los datos existen observaciones de ciertas características, visualizar los datos de una manera específica.
- {{< icono "right-left" >}} Si una columna viene en un tipo que no es el esperado, convertirla al apropiado.
- {{< icono "hand" >}} Si los datos no cumplen con ciertos criterios, detener el procesamiento para poder solucionarlo.

En la práctica, esta técnica permite **crear condicionalidad en la ejecución del código** usando una [comparación](./blog/r_introduccion/r_basico/#comparaciones), cuyo resultado (`TRUE`/`FALSE`) decide si el código siguiente se ejecutará o no. El código dentro de la condición sólo se ejecuta si la comparación retorna `TRUE`.

La estructura de un `if` es la siguiente: después de `if` va la condición entre paréntesis, y luego, entre llaves, el código que se ejecutará si la condición es verdadera. Opcionalmente, después se agrega `else` con el código que se ejecutará si la condición es falsa:

``` r
if (condición) {
  # código que se ejecuta si la condición es TRUE
} else {
  # código que se ejecuta si la condición es FALSE
}
```

<figure class=''>

<pre class="mermaid mermaid-js">flowchart TD
I[&quot;&lt;code&gt;if&lt;/code&gt;&quot;] --&gt; A{&quot;condición&lt;br&gt;&lt;code&gt;any(edades &lt; 18)&lt;/code&gt;&quot;}
A --&gt;|&quot;sí (&lt;code&gt;TRUE&lt;/code&gt;)&quot;| B[&quot;se ejecuta el código&lt;br&gt;del &lt;code&gt;if&lt;/code&gt;&quot;]
A --&gt;|&quot;no (&lt;code&gt;FALSE&lt;/code&gt;)&quot;| C[&quot;se ejecuta el código&lt;br&gt;del &lt;code&gt;else&lt;/code&gt;&quot;]
B --&gt; D[&quot;continuar script&quot;]
C --&gt; D
</pre>

</figure>

Creemos un ejemplo donde definimos un vector de números, y si alguno de estos números cumple con un criterio específico, realizaremos una operación que corrija la situación:

``` r
edades <- c(15, 17, 18, 24, 29, 31, 34, 36, 45, 49, 52)

edades
```

     [1] 15 17 18 24 29 31 34 36 45 49 52

``` r
# si viene alguna edad que sea menor a 18 años…
if (any(edades < 18)) {
  
  # filtrar vector
  menores <- edades[edades < 18]
  
  # alertar
  warning(
    paste("Se detectaron datos restringidos: eliminando",
          length(menores), "observaciones")
  )
  
  # dejar sólo datos válidos
  edades <- edades[edades >= 18]
} 
```

    Warning: Se detectaron datos restringidos: eliminando 2 observaciones

``` r
edades
```

    [1] 18 24 29 31 34 36 45 49 52

En este ejemplo, se aplica el [filtro al vector](./blog/r_introduccion/r_basico/#filtrar-vectores) sólo si los datos cumplen un cierto criterio.

{{< info "Se usa la función `any()` para detectar si es que existe _cualquier_ elemento dentro del vector que cumpla con el criterio de comparación." >}}

Probemos nuevamente cambiando el dato, agregando un mensaje que también confirma si la condición no se cumple:

``` r
edades <- c(31, 34, 36, 45, 49, 52, 62, 63)

edades
```

    [1] 31 34 36 45 49 52 62 63

``` r
# si viene alguna edad que sea menor a 18 años…
if (any(edades < 18)) {
  
  # filtrar vector
  menores <- edades[edades < 18]
  
  # alertar
  warning(
    paste("Se detectaron datos restringidos: eliminando",
          length(menores), "observaciones")
  )
  
  # dejar sólo datos válidos
  edades <- edades[edades >= 18]
  
  # pero si no se cumple…
} else {
  # emitir un mensaje
  message("OK: todos los registros corresponden a mayores de 18 años")
}
```

    OK: todos los registros corresponden a mayores de 18 años

En el `else` podemos especificar el código que se ejecutará si la condición que especificamos en el `if` retorna `FALSE`.

### Diferencias entre `if` e `ifelse()`

En el tutorial anterior aprendimos a usar [la función `ifelse()`](./blog/r_introduccion/r_basico/#condicionales), que también evalúa una condición.

La diferencia es que `ifelse()` evalúa la condición para **cada elemento** de un vector, y entrega un vector de resultados, mientras que `if` necesita recibir **un solo** `TRUE` o `FALSE`, porque decide si se ejecuta o no un **bloque de código** completo.

Es decir, `ifelse()` opera para todos los elementos de un vector, mienrtras que el operador `if` opera en un nivel más *general*, donde puedes hacer cosas ilimitadas dentro, incluyendo modificar el vector completo o reemplazarlo por otro.

Veamos qué pasa si le entregamos a `if` una comparación sobre un vector de varios elementos:

``` r
edades <- c(15, 17, 18, 24, 29)

if (edades < 18) {
  message("Hay personas menores de edad")
}
```

    Error in `if (edades < 18) ...`:
    ! the condition has length > 1

Obtenemos un error, porque la condición tiene largo mayor a 1: la comparación `edades < 18` retorna un `TRUE` o `FALSE` por cada edad, y `if` no sabe cuál de todos usar:

``` r
edades < 18
```

    [1]  TRUE  TRUE FALSE FALSE FALSE

Por eso, en los ejemplos anteriores usamos `any()`, que resume un vector lógico en un solo valor: retorna `TRUE` si **al menos uno** de los elementos es verdadero. Su contraparte es `all()`, que retorna `TRUE` solamente si **todos** los elementos son verdaderos:

``` r
any(edades < 18) # ¿hay alguna edad menor a 18?
```

    [1] TRUE

``` r
all(edades >= 18) # ¿todas las edades son mayores o iguales a 18?
```

    [1] FALSE

En cambio, si lo que queremos es obtener un resultado para cada uno de los elementos, usamos `ifelse()`:

``` r
ifelse(edades < 18, 
       yes = "menor de edad", 
       no = "mayor de edad")
```

    [1] "menor de edad" "menor de edad" "mayor de edad" "mayor de edad"
    [5] "mayor de edad"

### Condicionales dentro de funciones

El control de flujo resulta particularmente útil para crear funciones más complejas. Dentro de las funciones puedes crear condicionales que realizan operaciones específicas dependiendo de lo que se le entregue a la función.

Volvamos al ejemplo del presupuesto. Creamos una función que revise si el gasto total alcanza a cubrirse con el presupuesto, y que entregue un texto distinto en cada caso:

``` r
revisar_presupuesto <- function(gasto, presupuesto) {
  
  if (gasto <= presupuesto) {
    paste0("Alcanza! Sobran $", presupuesto - gasto)
  } else {
    paste0("No alcanza: faltan $", abs(presupuesto - gasto))
  }
}

revisar_presupuesto(gasto = 53000, presupuesto = 100000)
```

    [1] "Alcanza! Sobran $47000"

``` r
revisar_presupuesto(gasto = 120000, presupuesto = 100000)
```

    [1] "No alcanza: faltan $20000"

Dependiendo del resultado de la comparación dentro de la función, se ejecuta solamente uno de los dos bloques de código. Así, la misma función se adapta a la situación!

{{< info "La función `abs()` convierte cualquier número en su _valor absoluto_; es decir, al positivo." >}}

También podemos crear nuevos **argumentos** en la función que se usen en condicionales `if` para alterar la operación de la función. Así puedes hacer que tu función trabaje de forma distinta dependiendo de lo que le especifiques.

### Varias condiciones con `else if`

Para evaluar más de dos posibilidades, podemos encadenar condiciones con `else if`: si la primera condición no se cumple, se prueba la siguiente, y así sucesivamente. Al final, un `else` captura todos los casos que no coincidieron con ninguna de las condiciones anteriores.

Creemos una función que calcule distintos estadísticos de un vector, dependiendo de lo que le pidamos en el argumento `estadístico`:

``` r
resumir <- function(x, estadístico = "promedio") {
  
  if (estadístico == "promedio") {
    mean(x)
    
  } else if (estadístico == "mediana") {
    median(x)
    
  } else if (estadístico == "mínimo") {
    min(x)
    
  } else if (estadístico == "máximo") {
    max(x)
    
  } else {
    stop("estadístico no reconocido")
  }
}
```

Probamos la función con el vector de precios del tutorial anterior:

``` r
precios <- c(10500, 26990, 9900, 56700, 12350, 12000, 24990)

resumir(precios) # usa el argumento por defecto
```

    [1] 21918.57

``` r
resumir(precios, "mediana")
```

    [1] 12350

``` r
resumir(precios, "máximo")
```

    [1] 56700

``` r
resumir(precios, "mapache")
```

    Error in `resumir()`:
    ! estadístico no reconocido

Por cada condición que no se cumple, el código avanza a la siguiente `else if`, hasta encontrar una que coincida. Como `"mapache"` no coincide con ninguna, se llega al `else` final, que **detiene** la función con un error.

{{< info "La función `stop()` detiene la ejecución y muestra un **error** con el texto que le entreguemos. Sirve para definir casos imposibles o erróneos, y dar una explicación al usuario/a." >}}

### Validar argumentos

Un uso muy común de `if` dentro de las funciones es **revisar que los argumentos sean correctos** antes de hacer cualquier cálculo.

Veamos un ejemplo:

``` r
saludar <- function(
    persona = "amistad"
    ) {
  
  if (is.numeric(persona)) {
    stop("Prohibido saludar robots")
  }
  
  if (persona == "mapache") {
    stop("Prohibido saludar mapaches")
  }
  
  paste("¡Hola ", persona, "!", sep = "")
}

saludar("mapache")
```

    Error in `saludar()`:
    ! Prohibido saludar mapaches

``` r
saludar(00101110010)
```

    Error in `saludar()`:
    ! Prohibido saludar robots

En este caso usamos dos `if` para *validar* que el argumento cumpla ciertos criterios.

Esto podría servir para avisarnos claramente de problemas en nuestros datos. Validar los datos es una muy buena práctica para evitar errores!

{{< relacionada "/blog/validacion_basica/" >}}
<!-- {{< icono "pencil" >}} _**Ejercicio:**_ -->
<!-- En el tutorial anterior [clasificamos las cantidades de dulces](/blog/r_introduccion/r_basico/#condicionales) que comieron unas personas en _muchos_ o _normal_. Crea una función llamada `clasificar_dulces()` que reciba una cantidad de dulces, y que usando `if`, `else if` y `else` entregue `"pocos"` si la cantidad es 2 o menos, `"normal"` si es 4 o menos, y `"muchos"` en cualquier otro caso. -->
<!-- {{< detalles "Ver una posible solución" >}} -->
<!-- ```{r clasificar_dulces} -->
<!-- clasificar_dulces <- function(cantidad) { -->
<!--   if (cantidad <= 2) { -->
<!--     "pocos" -->
<!--   } else if (cantidad <= 4) { -->
<!--     "normal" -->
<!--   } else { -->
<!--     "muchos" -->
<!--   } -->
<!-- } -->
<!-- clasificar_dulces(1) -->
<!-- clasificar_dulces(3) -->
<!-- clasificar_dulces(7) -->
<!-- ``` -->
<!-- Fíjate que, como usamos `if`, esta función solamente sirve para **una cantidad a la vez**. ¿Cómo podríamos aplicarla a muchas cantidades? Eso lo veremos en la siguiente sección! -->
<!-- {{< /detalles >}} -->
<!-- {{< etiqueta "control de flujo" >}} -->

## Bucles

{{< icono-lateral "repeat" >}}

Los bucles o *loops* son operaciones extremadamente útiles que permiten repetir una operación varias veces. Así, una o varias operaciones que definas pueden aplicarse repetidas veces sobre distintos objetos.

En un *loop*, se hace una operación múltiples veces en base a un **vector** que entregues. Por cada elemento del vector, el código se ejecutará una vez. Entonces, el bucle tendrá tantos **pasos** como elementos tenga el vector.

<div class="cuadros-horizontales" style="flex-wrap: wrap; text-align: center;">
  <div class="cuadro"><b>Elementos</b><br><code>1:4</code></div>
  <span style="font-size: 1.6em;">→</span>
  <div class="cuadro"><b>Operación</b></div>
  <span style="font-size: 1.6em;">→</span>
  <div class="cuadro"><b>Repetir</b><br>4 veces</div>
</div>

Cuando entregas un vector al bucle, también indicas cómo se va a llamar la **variable que representa al paso**; es decir, el objeto que va a contener el valor del vector que corresponde al paso que se está ejecutando.

Por ejemplo:

``` r
números <- c(1, 2, 3, 4)

for (paso in números) {
  message(paste("Paso", paso))
}
```

    Paso 1

    Paso 2

    Paso 3

    Paso 4

<div class="cuadros-verticales">
<div class="cuadro-vertical-oscuro">Vector<br><code>c(1, 2, 3, 4)</code></div>
<div class="flecha">↓</div>
<div class="cuadro-vertical">Tomar el primer elemento y guardarlo en <code>paso</code></div>
<div class="flecha">↓</div>
<div class="cuadro-vertical">Ejecutar el código dentro del <em>loop</em></div>
<div class="flecha">↓ ↑</div>
<div class="cuadro-vertical">Pasar al siguiente elemento y guardarlo en <code>paso</code></div>
<div class="flecha">↓</div>
<div class="cuadro-vertical">Seguir hasta que no queden elementos</div>
<div class="flecha">↓</div>
<div class="cuadro-vertical-oscuro">Fin del <em>loop</em></div>
</div>
{{< bajada "Funcionamiento de un loop: el código se repite una vez por cada elemento del vector" >}}

En este ejemplo, creamos un vector `números` que contiene números del 1 al 4. Luego, definimos un bucle con el operador `for`, que en español se leería *"por cada"*. Lo primero que definimos luego del `for` es el nombre que tendrá cada paso, luego `in`, y luego el vector. Entonces, se leería *"por cada `paso` en `números`, ejecutar..."*.

En el ejemplo anterior, lo que se ejecutará es solamente imprimir el valor de cada paso. Es decir, en el primer paso se imprime el valor 1 de `números`, en el segundo paso el valor 2, y así sucesivamente.

{{< info "Dentro de un _loop_, la consola **no muestra** los resultados automáticamente, como sí ocurre cuando ejecutamos una línea suelta. Por eso usamos la función `print()`, que imprime explícitamente un objeto en la consola, o `message()`" >}}
{{< info "Es muy común usar `i` como nombre del paso de un _loop_, pero puedes usar cualquier nombre. Un nombre descriptivo, como `persona` o `precio`, hace que el código sea más fácil de entender." >}}

### Guardar los resultados de un loop

Imprimir resultados en la consola sirve para ver lo que está pasando, pero normalmente lo que queremos es **guardar** los resultados de cada paso para usarlos después.

Para esto, primero creamos un vector vacío, y en cada paso del *loop* vamos agregando un resultado en la posición correspondiente, usando la [sintaxis de corchetes](./blog/r_introduccion/r_basico/#filtrar-vectores) que vimos en el tutorial anterior.

Para recorrer las posiciones de un vector, usamos la función `seq_along()`, que crea una secuencia desde 1 hasta el largo del vector:

``` r
precios <- c(10500, 26990, 9900, 56700, 12350, 12000, 24990)

seq_along(precios)
```

    [1] 1 2 3 4 5 6 7

Ahora usamos estas posiciones para recorrer el vector de precios. En cada paso, si el precio es mayor a \$20.000, le aplicamos un descuento de 10%, y guardamos el precio final en un nuevo vector:

``` r
# crear un vector vacío para guardar los resultados
precios_finales <- c()

for (i in seq_along(precios)) {
  
  # obtener el precio del paso actual
  precio <- precios[i]
  
  # aplicar descuento si el precio es mayor a 20 mil
  if (precio > 20000) {
    precio <- precio * 0.9
  }
  
  # guardar el resultado en la posición i
  precios_finales[i] <- precio
}

precios_finales
```

    [1] 10500 24291  9900 51030 12350 12000 22491

En cada paso, `i` toma el valor de una posición (1, 2, 3...), con `precios[i]` obtenemos el precio de esa posición, y con `precios_finales[i] <- precio` guardamos el resultado en la misma posición del nuevo vector.

{{< info "Muchas operaciones en R son **vectorizadas**, es decir, se aplican automáticamente a todos los elementos de un vector, como vimos en el tutorial anterior con `edades - 40`. Por ejemplo, el mismo resultado se puede obtener con `ifelse(precios > 20000, precios * 0.9, precios)`. Por eso, antes de hacer un _loop_, conviene preguntarse si existe una forma vectorizada de hacer lo mismo, que suele ser más corta y rápida. Los _loops_ son más útiles para operaciones complejas que no se pueden vectorizar." >}}
<!-- Ahora podemos resolver el problema del ejercicio anterior: la función `clasificar_dulces()` solamente servía para una cantidad a la vez, pero con un _loop_ podemos aplicarla a muchas cantidades: -->
<!-- ```{r loop_dulces} -->
<!-- dulces <- c(3, 2, 4, 3, 5, 6, 5, 7, 6, 2, 1, 2, 3, 2) -->
<!-- clasificación <- c() -->
<!-- for (i in seq_along(dulces)) { -->
<!--   clasificación[i] <- clasificar_dulces(dulces[i]) -->
<!-- } -->
<!-- clasificación -->
<!-- table(clasificación) -->
<!-- ``` -->

### Loops con funciones propias

Los *loops* se vuelven aún más útiles cuando los combinamos con nuestras propias funciones. Volviendo al ejemplo del presupuesto, imaginemos que queremos saber cuánto nos sobraría con distintos presupuestos posibles:

``` r
presupuestos <- c(50000, 80000, 100000)

for (presupuesto in presupuestos) {
  
  restante <- calcular_presupuesto(presupuesto, pizzas = 4, bebidas = 2)
  
  if (restante >= 0) {
    print(paste0("Con $", presupuesto, " sobran $", restante))
  } else {
    print(paste0("Con $", presupuesto, " no alcanza: faltan $", -restante))
  }
}
```

    [1] "Con $50000 no alcanza: faltan $3000"
    [1] "Con $80000 sobran $27000"
    [1] "Con $100000 sobran $47000"

En cada paso, el *loop* toma uno de los presupuestos, lo entrega a nuestra función `calcular_presupuesto()`, y dependiendo del resultado, redacta un texto distinto. Aquí estamos usando las tres herramientas de este tutorial al mismo tiempo!

### Condicionales dentro de loops

Dentro de una iteración también podemos controlar el flujo del código con `if` y `else`, para que ciertos pasos se comporten de forma distinta:

``` r
for (persona in personas) {
  
  saludo <- paste("Hola", persona)
  
  if (persona == "María José") {
    saludo <- paste0("¡Hola amiguita ", persona, "!")
  }
  
  print(saludo)
}
```

    [1] "Hola Basti"
    [1] "Hola Paula"
    [1] "Hola Catherine"
    [1] "Hola Luis"
    [1] "¡Hola amiguita María José!"

En este caso, ponemos una excepción con un `if` para que, en un paso específico del *loop*, el comportamiento sea distinto.

También podemos usar `else if` para que haya múltiples condiciones, y que en cada condición se haga algo distinto:

``` r
for (persona in personas) {
  
  if (persona == "Basti") {
    saludo <- "¡Hola a todes!"
    
  } else if (persona == "Catherine") {  
    saludo <- "Excelente pregunta, Catherine"
    
  } else if (persona == "Luis") {
    saludo <- sample(c("Serpiente", "Perro", "Gato", "Rata", "Gallina", "Pez"), 1)
    
  } else {
    saludo <- paste("Hola", persona)
  }
  
  print(saludo)
}
```

    [1] "¡Hola a todes!"
    [1] "Hola Paula"
    [1] "Excelente pregunta, Catherine"
    [1] "Perro"
    [1] "Hola María José"

Por cada paso, el objeto `persona` asume el valor del elemento correspondiente del vector `personas`. El código avanza dentro del *loop* probando si `persona` coincide con alguna de las condiciones dadas, y si no coincide, prueba la siguiente con `else if`. Al final, si el valor no coincidió con ninguna de las comparaciones específicas, se realiza una operación general para todos los demás casos en `else`.

{{< detalles "Alternativas a los _loops_" >}}

Además de `for`, en R existen otras formas de aplicar una operación a cada elemento de un vector. Una de las más usadas es la función `map()` del paquete `{purrr}`, que recibe un vector y una función, y aplica la función a cada elemento:

``` r
library(purrr)

# aplicar presupuesto() a cada presupuesto
map(presupuestos, \(presupuesto) calcular_presupuesto(presupuesto, pizzas = 4, bebidas = 2))
```

La expresión `\(presupuesto)` crea una función *anónima* (sin nombre) que se aplica a cada elemento. La ventaja de `map()` es que guarda automáticamente los resultados, sin tener que crear un vector vacío ni usar posiciones. Es una forma muy cómoda de trabajar, por ejemplo, para generar muchos gráficos a la vez:

{{< relacionada "/blog/ggplot_purrr/" >}}
{{< /detalles >}}

*¿En qué casos sería útil usar bucles o loops?*

- Si tienes múltiples objetos, observaciones, o tablas de datos, a las cuales quieres realizarles una misma operación.
- Si realizaste un análisis, pero tienes que volver a realizar este mismo análisis sobre muchas versiones distintas de un conjunto de datos (por ejemplo, cuando los datos vienen separados en distintos archivos por mes o por año).
- Si tienes la ubicación de muchos archivos, y quieres cargarlos todos al mismo tiempo.
- Si tienes un conjunto de datos que puedes filtrar por una variable, y quieres generar múltiples visualizaciones a partir del filtrado de cada una de las categorías de dicha variable. Por ejemplo, si tienes un conjunto de datos de 10 países, puedes iterar por los nombres de los países para generar 10 gráficos, uno para cada país.
- Si tienes un conjunto de datos con muchas variables, y a todas las variables quieres calcularle estadísticos descriptivos, defines el cálculo de los estadísticos descriptivos una vez, y lo pones dentro de una iteración que vaya por todas las columnas de la tabla.

Por ejemplo, en esta publicación usamos una iteración para cargar los datos de todas las hojas de un archivo Excel:

{{< relacionada "/blog/excel_unir_hojas/" >}}

Y en esta otra usamos *loops* para generar contenido automáticamente dentro de un reporte:

{{< relacionada "/blog/quarto_loop/" >}}
{{< etiqueta "loops" >}}

## Juntando todo

{{< icono-lateral "puzzle-piece" >}}

Para terminar, hagamos un ejemplo que combine las tres herramientas que aprendimos: una función que usa control de flujo, y que luego aplicamos dentro de un *loop*.

Creamos una función que recibe los años de nacimiento de un grupo de personas, y redacta un texto que describe al grupo. Dentro de la función reutilizamos las funciones que creamos antes, `calcular_edad()` y `promedio_redondeado()`, validamos que los datos sean numéricos, y adaptamos el texto según el promedio de edad:

``` r
describir_grupo <- function(años, nombre_grupo) {
  
  # validar que los años sean números
  if (!is.numeric(años)) {
    stop("los años tienen que ser numéricos")
  }
  
  # calcular edades y su promedio con nuestras funciones
  edades <- calcular_edad(años)
  promedio <- promedio_redondeado(edades)
  
  # adaptar el texto según el promedio
  if (promedio >= 40) {
    etapa <- "un grupo más bien adulto"
  } else {
    etapa <- "un grupo más bien joven"
  }
  
  # redactar el texto final
  paste0("El grupo '", nombre_grupo, "' tiene ", length(edades),
         " personas, con un promedio de edad de ", promedio,
         " años: ", etapa, ".")
}

describir_grupo(c(1992, 1997, 1986, 1980, 1999), "curso de R")
```

    [1] "El grupo 'curso de R' tiene 5 personas, con un promedio de edad de 35.2 años: un grupo más bien joven."

Si le entregamos datos incorrectos, la función se detiene y nos avisa:

``` r
describir_grupo(c("1992", "1997"), "prueba")
```

    Error in `describir_grupo()`:
    ! los años tienen que ser numéricos

Ahora usamos un *loop* para describir varios grupos. En cada paso, usamos `if` y `else if` para obtener los años de nacimiento del grupo correspondiente, y luego se los entregamos a nuestra función:

``` r
grupos <- c("curso de R", "club de ajedrez", "equipo de fútbol")

for (grupo in grupos) {
  
  # definir los años de nacimiento de cada grupo
  if (grupo == "curso de R") {
    años <- c(1992, 1997, 1986, 1980, 1999)
    
  } else if (grupo == "club de ajedrez") {
    años <- c(1960, 1971, 1975, 1968)
    
  } else {
    años <- c(2001, 2003, 1998, 2005, 2000, 2002)
  }
  
  # describir el grupo
  print(describir_grupo(años, grupo))
}
```

    [1] "El grupo 'curso de R' tiene 5 personas, con un promedio de edad de 35.2 años: un grupo más bien joven."
    [1] "El grupo 'club de ajedrez' tiene 4 personas, con un promedio de edad de 57.5 años: un grupo más bien adulto."
    [1] "El grupo 'equipo de fútbol' tiene 6 personas, con un promedio de edad de 24.5 años: un grupo más bien joven."

Con unas pocas líneas obtuvimos una descripción redactada de cada grupo, y si mañana llegan datos nuevos, solamente tenemos que volver a ejecutar el código. Este es el principio que nos permite automatizar análisis y reportes completos!

{{< relacionada "/blog/redactar_texto/" >}}
{{< relacionada "/blog/2025-10-21b/" >}}

## Conclusión

Como puedes ver, la creación de funciones, el control de flujo, y los bucles o iteraciones son herramientas complementarias. Muchas veces, lo que podemos hacer con una función queda mejor dentro de un bucle, o un bucle que diseñamos puede ser insertado en una función para nuestra conveniencia, y dentro de funciones o de bucles siempre vamos a estar usando el control de flujo para poder adaptarnos a todos los casos posibles que encontremos en nuestros datos.

{{< etiqueta "básico" >}}

## Siguientes pasos

Luego de haber aprendido los contenidos de este tutorial, podemos [dar el siguiente paso, que es adentrarnos a los datos tabulares o *dataframes*](./blog/r_introduccion/dplyr_intro), e introducirnos al uso de R para el análisis de datos!

{{< relacionada "/blog/r_introduccion/dplyr_intro" "Siguiente tutorial" >}}
{{< cafecito >}}
{{< cursos >}}
