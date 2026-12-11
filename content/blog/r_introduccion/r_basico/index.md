---
title: Introducción al lenguaje de programación R
subtitle: Tutorial paso a paso para empezar a programar en R desde cero
author: Bastián Olea Herrera
date: '2024-11-16'
modified: '2026-12-11'
format:
  hugo-md:
    output-file: index
    output-ext: md
weight: 3
series: Introducción a R
slug: []
categories:
  - Tutoriales
tags:
  - funciones
  - básico
excerpt: >-
  Si quieres aprender R desde cero, este tutorial es para ti! Sigue las
  instrucciones paso a paso para aprender los aspectos básicos del lenguaje R,
  explicados para personas sin ningún conocimiento previo de programación. Es tu
  oportunidad de entrar al análisis de datos!
execute:
  error: true
---


{{< icono-lateral "fa-brands fa-r-project" >}}

Este tutorial contiene instrucciones paso a paso para aprender los aspectos más básicos del lenguaje R. Va dirigida a personas **sin ningún conocimiento previo** de R, así que si quieres aprender R desde cero, ¡sigue este tutorial!

Si sigues estas instrucciones de principio a fin, aprenderás a:

- Usar el programa RStudio,
- Gestionar tus [scripts](#scripts) para el análisis,
- Realizar las primeras [operaciones matemáticas](#operaciones-matemáticas),
- Comprender los distintos [tipos de datos](#tipos-de-datos) que existen en R,
- Manejar las [operaciones fundamentales](#primeras-operaciones-en-r) para todo análisis en R: objetos, comparaciones, asignaciones, vectores, y funciones.

{{< cuadro "La idea de esta guía es aproximarnos a los **principios básicos de R**, en partes pequeñas y con ejemplos simples, para poder entenderlos más fácilmente." >}}

{{< icono "star" >}} Una vez que entendamos estos principios básicos, veremos que son aplicables a bases de datos de cientos o millones de observaciones simultáneamente, sin demasiada diferencia!

Entender estos aspectos básicos del lenguaje es fundamental para que, en un futuro cercano, puedas usar R para analizar datos, [crear visualizaciones](/blog/ggplot2/), [generar reportes](/blog/quarto_reportes/), [hacer tablas de datos](/blog/tablas_gt/), [desarrollar aplicaciones](/blog/shiny/), y mucho más!

{{< imagen "featured.png" >}}

### Instalación de R

{{< icono-lateral "circle-down" >}}

Para **instalar R**, el lenguaje de programación, y además RStudio, el programa que te ayuda a trabajar con el lenguaje, dirígete a este post donde doy todas las instrucciones: [Primer paso: Instalar R](/blog/r_introduccion/instalar_r/)

Pero en resumen, lo que necesitamos es instalar el lenguaje de programación R:

{{< boton "Descargar R" "https://cran.r-project.org" "fas fa-download" >}}

Y luego, instalar también el programa RStudio para poder usar el lenguaje de programación con más comodidad:

{{< boton "Descargar RStudio" "https://docs.posit.co/ide/user/download.html" "fas fa-download" >}}
{{< relacionada "/blog/r_introduccion/instalar_r/" >}}

### RStudio

RStudio es el programa (o IDE) que instalarás en tu computadora para usar el lenguaje R. Una vez que [hayamos instalado R y R Studio](/blog/r_introduccion/instalar_r/), abrimos RStudio.

{{< info "Si por cualquier motivo no puedes instalar RStudio, puedes usarlo en la nube mediante un navegador web con el servicio [Posit Cloud](https://posit.cloud)." >}}

En tu computador, RStudio debería verse más o menos así:

![](rstudio.png)

Vemos que RStudio tiene cuatro paneles.

{{< aviso "Si solo ves tres paneles, es porque todavía no hay ningún _script_ abierto. En la siguiente sección vamos a crear uno!" >}}

De izquierda a derecha, y de arriba a abajo, los paneles principales son:"

1.  **Panel de scripts:** aquí tenemos nuestros archivos de texto con nuestro código. Podemos tener varias pestañas de distintos archivos de texto.
2.  **Panel de entorno:** acá veremos los objetos que vayamos creando, que pueden ser números, texto, tablas de datos, funciones, gráficos y otros.
3.  **Panel de consola:** en la consola se imprimen los resultados que arroja R a partir del código que ejecutamos en los scripts. También podemos ejecutar código directamente en la consola.
4.  **Panel de archivos:** en este panel podemos navegar los archivos y carpetas de nuestro proyecto y/o computador. Este panel también tiene pestañas para ver los gráficos que creemos (*Plots*), los paquetes instalados (*Packages*) y la ayuda de R (*Help*).

{{< cuadro "Recientemente, se agregó un [asistente de IA a RStudio](/blog/posit_assistant/), llamado Posit Assistant, que te puede ayudar a programar e interpretar datos y resultados! Puedes abrirlo con el botón en la parte superior derecha. " >}}
{{< relacionada "/blog/posit_assistant/" >}}

### Scripts

{{< icono-lateral "file-code" >}}

Al trabajar en R, realizamos nuestros análisis y pruebas mediante *scripts.* Los **scripts** son archivos de texto que terminan en `.R`. En estos archivos de texto escribimos nuestro código, intentando tener una instrucción por línea.

{{< icono "keyboard" >}} Para crear un script, en el menú superior de RStudio vamos a *File \> New File \> R Script*, o presionamos las teclas `comando + shift + N` en Mac y `control + shift + N` en Windows. Para guardarlo, presionamos `comando + S` en Mac o `control + S` en Windows, y le ponemos un nombre que termine en `.R`.

Una vez que tenemos el script abierto, ejecutamos las instrucciones línea por línea, poniendo el cursor de texto en la línea que deseamos ejecutar, y presionando el **botón *"Run"*** (arriba a la derecha en el panel de scripts), o bien, presionando las teclas `comando + enter` en Mac y `control + enter` en Windows.

<div class="teclas">
<div class="tecla"><span class="tecla-simbolo">&#8984;</span><span class="tecla-nombre">command</span></div>
<div class="tecla"><span class="tecla-simbolo">&#8617;</span><span class="tecla-nombre">enter</span></div>
</div>
{{< bajada "Atajo de teclado para ejecutar la línea actual en Mac" >}}
<div class="teclas">
<div class="tecla"><span class="tecla-simbolo">&#8963;</span><span class="tecla-nombre">control</span></div>
<div class="tecla"><span class="tecla-simbolo">&#8617;</span><span class="tecla-nombre">enter</span></div>
</div>
{{< bajada "Atajo de teclado para ejecutar la línea actual en Windows" >}}

Al **ejecutar** una línea o instrucción, el comando se va a enviar a la **consola**, que es el panel de abajo donde se muestran las operaciones realizadas, y la consola va a retornar la respuesta o resultado.

La **consola** es la forma directa de interactuar con el lenguaje R. En ella, las instrucciones se escriben, un comando a la vez, y se presiona *enter* para enviar los comandos.

{{< info "La consola va a dar un resultado efímero, que sirve para que lo puedas ver rápido, pero no queda guardado. Tú tienes que escribir código que guarde tus resultados!" >}}
<div class="cuadros-verticales">
  <div class="cuadro-vertical">Script de R</div>
  <div class="flecha">↓</div>
  <div class="cuadro-vertical-oscuro">Escribir comandos</div>
  <div class="flecha">↓</div>
    <div class="cuadro-vertical-oscuro">Ejecutar comandos</div>
  <div class="flecha">↓</div>
  <div class="cuadro-vertical">R procesa en la consola</div>
  <div class="flecha">↓</div>
  <div class="cuadro-vertical">La consola entrega el resultado</div>
</div>
{{< bajada "Flujo de ejecución: los comandos del script se envían a la consola de R, que los ejecuta y muestra el resultado" >}}

Si escribimos nuestros comandos en scripts, los comandos van a quedar guardados en texto para que los puedas volver a ejecutar, revisar, etc. Así vas a poder [reproducir tus análisis!](/blog/2025-11-13/)

{{< relacionada "/blog/r_introduccion/proyectos/" >}}

#### Comentarios

{{< icono-lateral "comment" >}}

Si una línea de tus scripts contiene un *signo gato* `#`, todo lo que esté después del gato se transformará en un **comentario**. Esto significa que lo que esté después del signo **no se ejecuta**, y por lo tanto, puedes escribir lo que quieras.

Los comentarios pueden ir en una línea propia, o al final de una línea de código:

``` r
# esto es un comentario, R no lo ejecuta
2 + 2 # esto también es un comentario
```

    [1] 4

{{< cuadro "Se recomienda que dejes comentarios en tus scripts (iniciando una línea con el _signo gato_), para ir dejando registro de las cosas que estás haciendo, tus ideas y objetivos, ya que es muy fácil olvidarse de lo que se está haciendo." >}}
{{< info "Para convertir una línea en comentario (o quitarle el comentario) rápidamente, selecciónala y presiona `comando + shift + C` en Mac, o `control + shift + C` en Windows." >}}

## Primeras operaciones en R

Ahora que tenemos nuestro R y RStudio preparados, empezaremos a utilizar R para entender sus aspectos más básicos.

{{< aviso "La idea es que vayas **copiando** estos códigos y los vayas **ejecutando** uno a uno en R, para ver y entender cómo funciona." >}}

### Tipos de datos

{{< icono-lateral "square-poll-vertical" >}}

Un *dato* es una unidad mínima de información. Puede ser un número, una palabra, o incluso un dato que falta o que se desconoce (`NA`). Esta clasificación es lo que se denomina el *tipo* de un dato, y el tipo de un dato determina, en cierto modo, lo que podemos hacer con él.

Los tipos principales son:

***Numéricos:***

``` r
1
2
3.1
```

Con los datos numéricos se pueden realizar todo tipo de operaciones matemáticas y transformaciones numéricas.

{{< aviso "En R el separador de decimales es el **punto**, no la coma: el número tres coma uno se escribe `3.1`. Si escribes `3,1`, R va a entender otra cosa y probablemente obtendrás un error." >}}

\_\*\*Carácter\_ o \_texto:\*\*\_

``` r
"hola"
```

Los textos van entre comillas, y pueden contener cualquier carácter dentro. Pueden representar nombres de ciudades, de personas, categorías de alguna variable, etc.

***Lógicos:*** <span id="tipo-logico"></span>

``` r
TRUE
FALSE
```

Los datos de tipo lógico son una forma de representar una condición verdadera o falsa. Por ejemplo, si una variable se llama `tiene_mascota`, `TRUE` o `FALSE` indicarían si se cumple o no para cada caso.

{{< detalles "Sobre los objetos" >}}

En el lenguaje R, todo lo que existe es un **objeto**: los números, los textos y, como veremos más adelante, también las tablas de datos, los gráficos y las funciones. En lo que hemos visto hasta ahora, el objeto y su contenido son equivalentes (`1` es igual a `1`), pero pronto veremos cómo ponerle un *nombre* a un dato para guardarlo y reutilizarlo!

{{< /detalles >}}

### Operaciones matemáticas

{{< icono-lateral "calculator" >}}

Quizás lo más básico que podemos hacer con un lenguaje de programación es sacar cálculos matemáticos.

En R, esto es tan sencillo como escribir la expresión matemática, y teniendo el cursor de texto en la línea que queremos ejecutar, presionamos el botón *Run* (arriba a la derecha del script) o presionamos las teclas comando + enter.

O bien, puedes escribir la operación en la Consola, y usarla como calculadora.

A lo largo de este tutorial, vamos a ir viendo bloques de código, seguidos de su resultado.

``` r
2 + 2 # suma
```

    [1] 4

En estos dos bloques, el primero es la operación que hicimos, y el segundo es el resultado que entrega a la consola de R; en este caso, el resultado de 2 + 2.

``` r
50 * 100 # multiplicación
```

    [1] 5000

``` r
4556 - 1000 # resta
```

    [1] 3556

``` r
6565 / 89 # división
```

    [1] 73.76404

Si escribimos estas operaciones en un script, podemos ejecutar las instrucciones en cualquier orden y cuando deseemos. Sólo debemos ir poniendo el cursor de texto en la línea que queramos y ejecutarla. O bien, podemos seleccionar varias líneas y ejecutarlas todas al mismo tiempo, teniendo cuidado de seleccionar las operaciones completas[^1].

Como el tipo de los datos determina las operaciones que podemos realizar, veremos que hay ciertas operaciones que no podemos hacer con ciertos datos. Si intentamos sumar dos datos de tipo carácter (texto), obtenemos un **error**, que dice que estamos usando un dato que no es numérico.

``` r
"1" + "1"
```

    Error in `"1" + "1"`:
    ! non-numeric argument to binary operator

{{< info "La consola de R te va a entregar tres tipos de mensajes: los **errores**, que detienen la ejecución (como el de arriba); las **advertencias** (_warnings_), que solamente avisan que algo podría estar mal, y los **mensajes**, que solo entregan información." >}}

### Comparaciones

{{< icono-lateral "scale-unbalanced" >}}

Las comparaciones son una de las **operaciones computacionales más básicas**, pero a su vez pueden ser muy poderosas.

En una comparación, se utilizan símbolos específicos que realizan operaciones, llamados **operadores**, para pedirle a R que compare distintos datos.

Al comparar datos, la respuesta obtenida siempre va a ser `TRUE` o `FALSE`, dependiendo de si la comparación se cumple o no.

Por ejemplo: ¿es 1 igual a 1?

``` r
1 == 1
```

    [1] TRUE

La *igualdad* se escribe `==`, y se usa para evaluar si dos cifras son iguales. En este caso, la comparación entre 1 y 1 retorna `TRUE` (verdadero), porque 1 es igual a 1!

{{< aviso "Un error común es escribir un solo signo igual (`=`) cuando queremos comparar. Para **comparar** siempre hay que usar dos signos iguales (`==`)!" >}}

Intentemos otra comparación:

``` r
1 == 2
```

    [1] FALSE

1 no es igual a 2, por lo que la comparación retorna `FALSE` (falso).

La operación inversa de la igualdad es la *desigualdad*: evaluar si un dato es distinto de otro.

``` r
40 != 30
```

    [1] TRUE

40 es distinto a 30, por lo que la comparación retorna `FALSE`. Si evaluamos si dos cifras iguales son distintas, lógicamente la respuesta va a ser verdadero (`TRUE`).

``` r
40 != 40
```

    [1] FALSE

Los operadores *mayor que* (`>`) y *menor que* (`<`) retornan si una cifra es mayor o menor, respectivamente.

``` r
31 > 18
```

    [1] TRUE

``` r
40 < 80
```

    [1] TRUE

También existen los operadores mayor o igual, y menor o igual:

``` r
40 >= 40
```

    [1] TRUE

``` r
50 >= 40
```

    [1] TRUE

``` r
4 <= 5
```

    [1] TRUE

Además, podemos combinar varias comparaciones con los operadores lógicos: `&` (el operador *y* que significa que se deben cumplir ambas condiciones a la vez), `|` (operador *o* que significa que se debe cumplir al menos una) y `!` (operador *no*, que invierte el resultado).

``` r
5 > 3 & 5 < 10 # 5 es mayor que 3 y menor que 10
```

    [1] TRUE

``` r
5 > 10 | 5 == 5 # 5 es mayor que 10 o es igual a 5
```

    [1] TRUE

``` r
!(5 > 3) # lo contrario de "5 es mayor que 3"
```

    [1] FALSE

### Asignaciones

{{< icono-lateral "file-circle-plus" >}}

Un **objeto** en R puede contener información de cualquier tipo, y la gracia es que podemos crear todos los objetos que queramos para realizar nuestros análisis.

*¿Cómo crear un objeto?* Creamos un objeto *asignando* un dato o valor a un *nombre.* Es decir, tenemos un dato, y queremos que ese dato esté contenido en un nuevo objeto, el cual tendrá un nombre específico. Así podemos llamar al nombre para obtener lo que asignamos en él.

Para **crear un objeto** usamos el operador de **asignación**: `<-`. Es una flecha que apunta desde el dato hacia el nombre, y se lee como *"guarda en este nombre estos datos"*.

Por ejemplo:

``` r
nombre <- "Basti"
```

{{< bajada "En el objeto `nombre`, guarda el dato que contiene el texto `'Basti'`." >}}
{{< info "Los nombres de objetos no pueden contener espacios ni símbolos extraños, solo letras, números y guiones bajos." >}}

#### Crear objetos

Al crear un objeto nuevo, el objeto va a tener un nombre: el *símbolo* que va a contener el dato, y por medio del cual vamos a llamar al dato contenido en el objeto.

``` r
nombre <- "Basti"

nombre
```

    [1] "Basti"

La consola retorna el dato contenido en el objeto!

{{< info "Una buena práctica es escribir los nombres en minúscula y separar las palabras con guión bajo, como en `edad_promedio` o `precio_total`. También que los nombres sean descriptivos! La idea es que sepas más o menos lo que contienen." >}}

Creemos otro objeto:

``` r
año <- 1993
```

De esta forma guardamos un dato para usarlo más adelante.

{{< info "Al crear un objeto, aparece en el panel de entorno o _Environment,_ en el panel superior derecho de RStudio." >}}

Para ver los contenidos del objeto, simplemente lo llamamos por su nombre:

``` r
año
```

    [1] 1993

Podemos usar los objetos para realizar operaciones matemáticas, porque llamar a un objeto reutiliza el dato que está dentro de ese objeto:

``` r
año + 10
```

    [1] 2003

``` r
2027 - año
```

    [1] 34

Podemos crear un nuevo objeto a partir de un cálculo, escribiendo un cálculo y asignándolo a un nuevo objeto:

``` r
edad <- 2027 - año
edad
```

    [1] 34

{{< icono "keyboard" >}} Escribir la flecha a mano es incómodo, así que RStudio tiene un atajo de teclado: `option + -` en Mac, y `alt + -` en Windows.

<div class="teclas">
<div class="tecla"><span class="tecla-simbolo">&#8997;</span><span class="tecla-nombre">option</span></div>
<div class="tecla tecla-centro">-</div>
</div>
{{< bajada "Atajo de teclado para escribir el operador de asignación en Mac" >}}
<div class="teclas">
<div class="tecla"><span class="tecla-nombre">alt</span></div>
<div class="tecla tecla-centro">-</div>
</div>
{{< bajada "Atajo de teclado para escribir el operador de asignación en Windows" >}}

### Ejemplos de objetos

Para practicar con la idea de que los objetos son símbolos que contienen datos, crearemos distintos objetos y los usaremos para hacer distintos cálculos sencillos.

#### Ejemplo 1

En este ejemplo, definiremos unas cifras que representan el cálculo de un presupuesto.

Primero, definimos varios datos. Cuando un dato hace referencia a un aspecto real de algo, ya sea una propiedad o cualidad, se le denomina *variable,* debido a que estas cualidades no son fijas, sino que cambian en las distintas observaciones, contextos o realidades.

{{< info "En estadística, una _variable_ es una característica que medimos (como la edad o el ingreso) y que, en una tabla de datos, corresponderá a una **columna**." >}}

Creamos un `presupuesto`, y definimos dos objetos más: `pizza` y `bebida`, cada una con su precio.

``` r
presupuesto <- 100000
pizza <- 12000
bebida <- 2500
```

Restamos todos los objetos para ver cuánto queda de presupuesto:

``` r
presupuesto - pizza - bebida
```

    [1] 85500

También podemos usar paréntesis para ordenar nuestras operaciones:

``` r
presupuesto - (pizza + bebida) 
```

    [1] 85500

#### Ejemplo 2

Repetimos la creación de un presupuesto al definir nuestras variables:

``` r
presupuesto <- 100000
pizza <- 12000
bebida <- 2500
```

{{< aviso "Al asignar un valor a un nombre que ya existe (como `presupuesto`), el objeto anterior se **sobrescribe** con el nuevo valor, y R no avisa que lo hizo. Esto es útil para actualizar valores, pero hay que tener cuidado de no pisar un objeto que todavía necesitamos." >}}

El objeto `pizza` representa el precio de una sola pizza. Pero en este ejemplo, necesitamos comprar varias pizzas, así que crearemos un objeto nuevo a partir de una operación:

``` r
pizzas_totales <- pizza * 4
pizzas_totales
```

    [1] 48000

También tenemos que considerar la compra de bebidas:

``` r
bebidas_totales <- bebida * 2
bebidas_totales
```

    [1] 5000

Ahora hacemos el cálculo del presupuesto considerando los dos objetos nuevos que creamos, y guardamos el resultado en otro objeto:

``` r
total <- pizzas_totales + bebidas_totales
total
```

    [1] 53000

Restamos el total de las compras con el presupuesto disponible:

``` r
restante <- presupuesto - total
```

Ahora revisamos el resultado:

``` r
restante
```

    [1] 47000

{{< icono "lightbulb" >}} La gracia de hacerlo así es que facilita la posibilidad de ir modificando los precios de los objetos, sus cantidades, y luego volver a ejecutar todas las líneas para llegar al resultado actualizado.

{{< icono "pencil" >}} ***Ejercicio:***

- Intenta volver al principio del ejemplo, donde se definen las variables, y modifica el precio de alguna. Luego, vuelve a ejecutar los cálculos para llegar al nuevo monto restante.
- Intenta reescribir este último ejemplo, pero haciendo que las cantidades de pizzas y bebidas sean también variables que se definan al principio del cálculo, junto con el resto de las variables. Define estas nuevas variables con valores distintos, y llega al nuevo resultado.

{{< detalles "Ver una posible solución" >}}

``` r
presupuesto <- 100000
pizza <- 12000
bebida <- 2500

cantidad_pizzas <- 3
cantidad_bebidas <- 4

total <- (pizza * cantidad_pizzas) + (bebida * cantidad_bebidas)
restante <- presupuesto - total
restante
```

{{< /detalles >}}
{{< cuadro "🍕 Si bien estos ejemplos pueden parecer muy básicos estamos aprendiendo las bases que nos permitirán realizar procesos de análisis más complejos siguiendo los mismos principios!" >}}

## Vectores

{{< icono-lateral "chart-column" >}}

Hasta este punto, hemos visto operaciones sobre un solo dato a la vez; es decir, sobre objetos que contienen un solo elemento.

Pero en la vida real, probablemente queremos realizar cálculos sobre múltiples datos a la vez, ya sea desde planillas Excel o enormes bases de datos.

Los **vectores** en R son objetos que contienen una secuencia de datos, una cadena de valores. Una propiedad de los vectores es su *largo:* un vector que contiene un solo dato es un objeto de largo 1.

Los vectores tienen elementos, tienen un largo, y tienen un [tipo](#tipos-de-datos).

#### Crear vectores

Podemos **crear un vector** con la función `c()`:

``` r
c(1, 2, 3, 4, 5, 6, 7, 8)
```

    [1] 1 2 3 4 5 6 7 8

La función `c()` *combina* valores en un vector que los contiene. En la línea de código anterior creamos un vector, una secuencia de valores, que tiene 8 elementos.

{{< icono "circle-info" >}} En un vector podemos almacenar cualquier dato, siempre y cuando sean **todos del mismo tipo**.

``` r
c(40, 2, 7, 345)
```

    [1]  40   2   7 345

``` r
c("a", "b", "c", "d")
```

    [1] "a" "b" "c" "d"

#### Secuencias de números

Si queremos crear un vector que contenga una **secuencia continua de números**, podemos usar el operador `:` entre el número de inicio y el número final de la secuencia:

``` r
1:10 # números de 1 al 10
```

     [1]  1  2  3  4  5  6  7  8  9 10

``` r
1990:2010 # años del 1990 al 2010
```

     [1] 1990 1991 1992 1993 1994 1995 1996 1997 1998 1999 2000 2001 2002 2003 2004
    [16] 2005 2006 2007 2008 2009 2010

#### Operaciones sobre vectores

Podemos realizar **operaciones** sobre los vectores, dado que son secuencias de datos, y la operación se va a aplicar a todos sus elementos:

``` r
c(1, 2, 4, 8) + 100
```

    [1] 101 102 104 108

``` r
c(31, 32, 56, 74) - 2024
```

    [1] -1993 -1992 -1968 -1950

``` r
1:10 * 20
```

     [1]  20  40  60  80 100 120 140 160 180 200

También podemos hacer **comparaciones** sobre los elementos de un vector:

``` r
c(3, 3, 4, 5, 4, 3) == 3
```

    [1]  TRUE  TRUE FALSE FALSE FALSE  TRUE

``` r
c("sí", "no", "sí", "sí") == "no"
```

    [1] FALSE  TRUE FALSE FALSE

Pero el potencial de los vectores es cuando están asignados a un objeto. Asignamos a un objeto el vector de números:

``` r
edades <- c(25, 27, 30, 45, 37, 28, 46, 54)
```

Teniendo un objeto que contiene una secuencia de datos, ahora podemos realizar operaciones escritas de una forma más abstracta o resumida, y que se empiezan a acercar a casos de uso reales.

``` r
edades - 40
```

    [1] -15 -13 -10   5  -3 -12   6  14

``` r
edades > 30
```

    [1] FALSE FALSE FALSE  TRUE  TRUE FALSE  TRUE  TRUE

``` r
edades == 30
```

    [1] FALSE FALSE  TRUE FALSE FALSE FALSE FALSE FALSE

#### Filtrar vectores

<span id="filtrar-vectores"></span>Para acceder a uno de los valores específicos de un vector, usamos las sintaxis de **corchetes**. Dentro de corchetes ponemos el elemento o elementos del vector que queremos extraer.

``` r
edades[3]
```

    [1] 30

``` r
edades[1:3]
```

    [1] 25 27 30

Aquí obtuvimos el tercer elemento del vector `edades`, y luego los elementos del 1 al 3, usando un vector.

Así como accedemos a los elementos de un vector usando corchetes con el número de la posición del elemento, también podemos **filtrar un vector** entregando en los corchetes un [vector lógico](#tipo-logico) (`TRUE`/`FALSE`):

``` r
ejemplo <- c(1, 2, 3)

ejemplo[c(FALSE, FALSE, TRUE)]
```

    [1] 3

Creamos un vector de 3 elementos, y le entregamos *falso, falso,* y *verdadero*, por lo que el resultado es solamente el tercer elemento del vector.

¿Para qué sirve esto? Para usar el resultado de una comparación u otra operación para filtrar los vectores!

``` r
filtro <- edades > 30

edades[filtro]
```

    [1] 45 37 46 54

En este ejemplo filtramos el vector `edades` para que solamente nos entregue aquellas que son mayores a 30!

{{< info "Este es el mismo principio que usaremos luego para filtrar bases de datos!" >}}

### Tipos de datos en vectores

Por definición, los valores de los vectores en R son todos de un mismo tipo. Esto se debe a que queremos realizar operaciones sobre los vectores, y como las operaciones dependen del tipo de cada dato (no podríamos sumar letras), garantizar que los vectores sean de un mismo tipo permite que siempre podamos realizar operaciones en todos sus elementos.

{{< info "Éste es uno de esos casos donde R limita lo que puedes hacer para evitarte dolores de cabeza más adelante. Créeme!" >}}

Cuando creamos un vector de distintos tipos de datos, R va a reducirlo por defecto a un solo tipo, mediante un proceso llamado **coerción**:

``` r
c(1, 2, 3, 4, "cinco")
```

    [1] "1"     "2"     "3"     "4"     "cinco"

Si notamos la salida de la consola, podemos ver que los números aparecen envueltos en comillas, porque la presencia de un elemento de tipo carácter dentro del vector hizo que todos los demás elementos fueran convertidos a carácter!

La coerción sigue un orden: los datos lógicos se convierten a numéricos, y los numéricos se convierten a carácter, porque el texto es el tipo que puede representar a todos los demás:

``` r
c(TRUE, 2) # el dato lógico pasa a ser el número 1
```

    [1] 1 2

``` r
c(1, "a", TRUE) # todo pasa a ser texto
```

    [1] "1"    "a"    "TRUE"

Mish!

### Ejemplos de vectores

#### Ejemplo 1

Un vector con años de nacimiento, y luego restamos el año actual al vector, para obtener las edades actuales de las personas que nacieron en esos años.

``` r
años <- c(1992, 1997, 1986, 1980, 1999)
edades <- 2024 - años
edades
```

    [1] 32 27 38 44 25

Si el objeto resultante le sumamos 10, podemos obtener las edades que tendrían estas personas 10 años después.

``` r
edades_futuras <- edades + 10
edades_futuras
```

    [1] 42 37 48 54 35

#### Ejemplo 2

Tenemos un vector con precios de productos, y un objeto que contiene un determinado valor, que sería el presupuesto que tenemos. Queremos saber qué productos son más baratos que el presupuesto. Entonces, comparamos los elementos del vector `precios` con el `presupuesto`:

``` r
# definir precios
precios <- c(10500, 26990, 9900, 56700, 12350, 12000, 24990)

# definir presupuesto
presupuesto <- 15000

# ver qué precios son menores al presupuesto
comparacion <- precios < presupuesto

comparacion
```

    [1]  TRUE FALSE  TRUE FALSE  TRUE  TRUE FALSE

El resultado es un vector de valores lógicos que indican si el precio es menor o no que el presupuesto.

Podemos usar ese resultado para [**filtrar** el vector](#filtrar-vectores) `precios`, porque cada valor verdadero o falso se corresponde con el valor de la misma posición en el vector original. Es decir, el primer elemento del vector `precios` es menor al `presupuesto`, el segundo no, el tercero sí, etc. Comprobémoslo:

``` r
precios
```

    [1] 10500 26990  9900 56700 12350 12000 24990

``` r
comparacion
```

    [1]  TRUE FALSE  TRUE FALSE  TRUE  TRUE FALSE

Veamos el primer valor de `precios`:

``` r
precios[1]
```

    [1] 10500

El primer valor es 10500, y el primer elemento del vector `comparacion` es:

``` r
comparacion[1]
```

    [1] TRUE

Y como la comparación retorna puros verdaderos o falsos...

``` r
precios < presupuesto
```

    [1]  TRUE FALSE  TRUE FALSE  TRUE  TRUE FALSE

Entonces podemos obtener exactamente los precios que cumplen la condición si les entregamos la comparación de precios como filtro del vector `precios`:

``` r
precios[precios < presupuesto]
```

    [1] 10500  9900 12350 12000

Esto funciona porque, como habíamos mencionado antes, se pueden seleccionar elementos específicos del vector usando corchetes, y en este caso, los elementos que están siendo seleccionados son los que resultan `TRUE` de la comparación `precios < presupuesto`.

{{< relacionada "/blog/crear_dataframes/" >}}

------------------------------------------------------------------------

## Funciones

{{< icono-lateral "magnifying-glass-chart" >}}

Las **funciones** son pequeños programas que podemos aplicar a nuestros objetos o vectores, y posteriormente a columnas de nuestras bases de datos, o a las bases de datos completas.

{{< icono "star" >}} Las funciones nos van a permitir crear herramientas útiles y realizar procesos complejos sobre nuestros datos, porque dentro de ellas se pueden ejecutar operaciones mucho más complejas que las que hemos visto hasta el momento!

Una función es una herramienta que recibe ciertos datos de entrada, llamados **argumentos**, y a partir de ellos entrega un resultado. Por ejemplo:

``` r
funcion(argumento_1, argumento_2, ...)
```

Dependiendo de lo que haga la función, en sus argumentos podemos poner varias cosas: uno o varios vectores, tablas de datos, u objetos más complejos que veremos adelante.

Una función sencilla es la función `mean()`, que calcula el **promedio** de los valores de un vector:

``` r
mean(c(10, 20, 39))
```

    [1] 23

Ejemplo con un vector:

``` r
cifras <- c(1, 5, 4, 7, 8, 4, 3, 2, 9, 0, 2)
mean(cifras)
```

    [1] 4.090909

Ahora un ejemplo con años, con los que se calculan edades, y luego se calcula el promedio de edad:

``` r
años <- c(1992, 1997, 1986, 1980, 1999, 2010, 1993, 1976)
edades <- 2024 - años
mean(edades)
```

    [1] 32.375

Como R es un lenguaje pensado para la estadística y el análisis de datos, hay varias funciones matemáticas que operan sobre vectores de números:

``` r
mean(edades) # promedio
```

    [1] 32.375

``` r
min(edades) # mínimo
```

    [1] 14

``` r
max(edades) # máximo
```

    [1] 48

``` r
median(edades) # mediana
```

    [1] 31.5

``` r
sum(edades) # suma
```

    [1] 259

{{< relacionada "/blog/estadisticos_descriptivos/" >}}

También hay funciones que no realizan cálculos sobre los datos, sino que nos dicen *cosas* sobre ellos. Por ejemplo, el **largo** de un vector:

``` r
length(edades)
```

    [1] 8

Algo que podría ser importante de confirmar, como hemos visto, sería el **tipo** de un vector. Para esto, existen varias funciones:

``` r
class(edades)
```

    [1] "numeric"

La función `class()` permite saber la clase de un objeto, que es una propiedad de los objetos relacionada a su *tipo.* En este caso retorna *numeric,* porque se trata de números, pero en realidad el tipo es otro:

``` r
typeof(edades)
```

    [1] "double"

Esto ocurre porque los **números en R** pueden ser de distintos tipos: los números enteros se guardan como *integer*, y el resto de los números, que pueden tener decimales, como *double* (y hay varios tipos más complejos!). Pero en general suficiente con saber si un objeto es o no numérico.

{{< detalles "Ver más sobre _integer_ y _double_" >}}

El tipo *double* es el formato que usa R por defecto para los números: se llama así porque es un número de *doble precisión*, y puede guardar tanto decimales como números enteros. Por eso `c(1, 2)` es de tipo *double*, aunque no tenga decimales. El tipo *integer* aparece, por ejemplo, cuando creamos secuencias con el operador `:`:

``` r
typeof(c(1, 2))
```

    [1] "double"

``` r
typeof(1:2)
```

    [1] "integer"

En ambos casos `is.numeric()` retorna `TRUE`, por lo que en la práctica se pueden usar de la misma forma.

{{< relacionada "/blog/2026-07-21/" >}}
{{< /detalles >}}

Otras funciones permiten consultar si un objeto es de un tipo específico:

``` r
is.numeric(edades)
```

    [1] TRUE

``` r
is.character(edades)
```

    [1] FALSE

Si tenemos un vector de un tipo que no nos sirve, podemos convertirlo a uno que sí nos sirva:

``` r
numeros <- c(1, 2, 3, 4, "perro")
numeros_2 <- as.numeric(numeros) # convertir a números
```

    Warning: NAs introduced by coercion

``` r
numeros_2
```

    [1]  1  2  3  4 NA

{{< icono "triangle-exclamation" >}} R nos entrega una **alerta**: dice que hay `NA` introducidos por *coerción.* Los valores **`NA`** son también llamados valores *perdidos* o *ausentes*, y representan información que falta o que se desconoce. En este caso, el último elemento del vector es convertido a un dato perdido, porque el texto *perro* no puede convertirse a ningún número 🐕

Para saber si un dato es `NA` usamos la función `is.na()`. Esto es importante porque comparar con `NA` usando `==` no funciona: el resultado de cualquier comparación con un dato desconocido es también desconocido.

``` r
is.na(numeros_2)
```

    [1] FALSE FALSE FALSE FALSE  TRUE

``` r
NA == NA
```

    [1] NA

Los valores `NA` también afectan a las funciones matemáticas: si un vector contiene un `NA`, el promedio también será `NA`, porque R no puede calcular el promedio de datos que no conoce. Para ignorarlos, las funciones tienen el argumento `na.rm = TRUE` (*na remove*, remover los `NA`):

``` r
mean(numeros_2)
```

    [1] NA

``` r
mean(numeros_2, na.rm = TRUE)
```

    [1] 2.5

{{< relacionada "/blog/2025-10-21/" >}}

Otras funciones para consultar y convertir tipos de datos:

``` r
is.character("texto") # retorna TRUE si el objeto es un texto
```

    [1] TRUE

``` r
is.character(11111) # retorna FALSE si el objeto no es un texto
```

    [1] FALSE

``` r
is.numeric(4985984) # retorna TRUE si el objeto es un número
```

    [1] TRUE

``` r
as.character(4444) # convierte el número en texto
```

    [1] "4444"

Si necesitamos saber qué hace una función, o cómo funciona, podemos escribir en la consola un `?` seguido por el nombre de la función, como en `?as.numeric`, o bien, entrar al panel de ayuda de RStudio (*Help*), que se encuentra en la parte inferior derecha de la pantalla, y buscar la función que queramos aclarar.

{{< info "En la ayuda de R aparecen las funciones explicadas, con una descripción (_Description_), la forma de usarlas (_Usage_), el detalle de cada uno de sus argumentos (_Arguments_), y ejemplos (_Examples_) que puedes copiar y ejecutar para ver cómo funcionan." >}}

### Números al azar

{{< icono-lateral "dice" >}}

La función `sample()` permite obtener una cantidad de elementos al azar desde otro conjunto de elementos. Por ejemplo, obtengamos un número al azar entre uno y 10 millones:

``` r
numeros <- 1:10000000
sample(numeros, size = 1)
```

    [1] 3766485

La función recibe como primer argumento el vector de elementos, y como segundo argumento la cantidad de elementos que queremos obtener al azar.

Los argumentos se pueden entregar **por nombre** (como en `size = 1`) o **por posición**, es decir, en el orden en que la función los espera. Por lo tanto, `sample(numeros, size = 1)` y `sample(numeros, 1)` hacen exactamente lo mismo. Escribir el nombre hace que el código sea más fácil de entender.

{{< icono "pencil" >}} Intenta cambiando el segundo argumento para que te entregue cuatro números al azar.

{{< detalles "Ver solución" >}}

``` r
sample(numeros, size = 4)
```

    [1] 8553235   59173 8059965 1109489

{{< /detalles >}}

### Secuencias

{{< icono-lateral "arrow-down-1-9" >}}

Podemos utilizar la función `seq()` para crear una secuencia de números entre dos números, definiendo en el argumento `from` el número inicial, en `to` el número final, y en `by` el salto entre cada cifra:

``` r
seq(from = 10, to = 100, by = 5)
```

     [1]  10  15  20  25  30  35  40  45  50  55  60  65  70  75  80  85  90  95 100

El resultado es un vector que empieza desde el 10 y va hasta el 100, de 5 en 5.

Creemos un vector del 1 al 2, avanzando de 0.1 en 0.1:

``` r
seq(from = 1, to = 2, by = 0.1)
```

     [1] 1.0 1.1 1.2 1.3 1.4 1.5 1.6 1.7 1.8 1.9 2.0

Recordemos que también podemos usar funciones para definir los argumentos de cualquier otra función. En este caso, en vez de escribir los números que queremos para el inicio o el final de la secuencia, podemos usar números que se obtienen desde aplicar una función a un vector:

``` r
seq(from = min(edades), to = max(edades), by = 10)
```

    [1] 14 24 34 44

Esta función puede ser útil, por ejemplo, para crear una secuencia de años:

``` r
años <- seq(1900, 2020, 10)
```

### Redactar textos

{{< icono-lateral "pen" >}}

Otra función básica es `paste()`, que te permite unir varios elementos en un solo texto:

``` r
texto_1 <- "Hola"
texto_2 <- "amigues"
paste(texto_1, texto_2)
```

    [1] "Hola amigues"

Por defecto, `paste()` separa los elementos con un espacio, pero podemos cambiarlo con el argumento `sep`. Existe también la función `paste0()`, que une los elementos sin ningún separador. Y si le entregamos un vector con el argumento `collapse`, une todos los elementos del vector en un solo texto:

``` r
paste("a", "b", sep = "-")
```

    [1] "a-b"

``` r
paste0("a", "b")
```

    [1] "ab"

``` r
paste(c("gato", "mapache", "pudú"), collapse = ", ")
```

    [1] "gato, mapache, pudú"

{{< relacionada "/blog/redactar_texto/" >}}

Podemos unir varios elementos, sacados de vectores o calculados con funciones, para generar un texto más complejo:

``` r
años <- c(1992, 1997, 1986, 1980, 1999, 2010, 1993, 1976)
edades <- 2024 - años
promedio <- mean(edades)

paste("Entre las", length(edades), "edades analizadas,",
      "el promedio fue de", promedio,
      "y la edad máxima fue de", max(edades), "años."
)
```

    [1] "Entre las 8 edades analizadas, el promedio fue de 32.375 y la edad máxima fue de 48 años."

{{< icono "lightbulb" >}} Podemos usar esta función combinada con `sample()` para obtener un muestreo aleatorio de cualquier tipo de elementos, lo que puede servir para hacer algunas cosas entretenidas:

``` r
animales <- c("gato", "mapache", "castor", "pollo", "ratón", "pudú")
paste("el animal más lindo es el", sample(animales, 1))
```

    [1] "el animal más lindo es el pudú"

### Redondear datos

{{< icono-lateral "circle-dot" >}}

En el ejemplo anterior, obtuvimos que el promedio de edades era 32.375. Si queremos redondear este número, podemos usar la función `round()`, cuyo primer argumento es el número o números que queremos redondear, y el segundo es la cantidad de decimales:

``` r
round(mean(edades), digits = 1)
```

    [1] 32.4

{{< info "Cuando un número termina exactamente en `.5`, R lo redondea al número **par** más cercano, y no siempre hacia arriba como se enseña en el colegio. Por ejemplo, `round(0.5)` da `0`, `round(1.5)` da `2` y `round(2.5)` también da `2`. Es una convención usada en estadística para que los redondeos no se inclinen sistemáticamente hacia un lado." >}}
{{< relacionada "/blog/2026-07-21/" >}}

### Condicionales

{{< icono-lateral "code-branch" >}}

Una función condicional permite hacer algo si se cumple o no una condición. Esto que puede sonar sencillo puede resultar tremendamente útil.

En la función `ifelse()`, el primer argumento es una comparación, y luego hay que especificar dos argumentos más: el primero es lo que queremos si la comparación es *verdadera*, y lo segundo es lo que queremos si la comparación es *falsa*. La expresión *"if else"* viene del inglés y significa en castellano "si se cumple esto, haz esto; si no, haz esto otro".

La función `ifelse()` evalúa la condición en cada elemento de un vector, por lo que sirve para clasificar datos. Es distinta de la sentencia `if () {} else {}`, que sirve para controlar el flujo de un programa y evalúa una sola condición a la vez.

Por ejemplo, evaluamos si un número es mayor a 5, y si es así, retornamos la palabra *alto,* y si no, retornamos la palabra *bajo*:

``` r
numero <- 10
ifelse(numero > 5, 
       yes = "alto", no = "bajo")
```

    [1] "alto"

``` r
numero <- 3
ifelse(numero > 5, 
       yes = "alto", no = "bajo")
```

    [1] "bajo"

Tenemos un vector de la cantidad de dulces que comieron unas personas. Si definimos que comer 4 o más dulces es mucho, aplicamos la función `ifelse()` para categorizar las cantidades de dulces que comieron las personas:

``` r
dulces <- c(3, 2, 4, 3, 5, 6, 5, 7, 6, 2, 1, 2, 3, 2)

dulces_2 <- ifelse(dulces >= 4, 
                   yes = "muchos", 
                   no = "normal")
dulces_2
```

     [1] "normal" "normal" "muchos" "normal" "muchos" "muchos" "muchos" "muchos"
     [9] "muchos" "normal" "normal" "normal" "normal" "normal"

Luego, podemos usar una suma condicionada para saber cuántas personas comieron muchos dulces:

``` r
sum(dulces_2 == "muchos") # cantidad de personas que comieron "muchos" dulces
```

    [1] 6

{{< info "Esto funciona porque, al hacer operaciones matemáticas, R trata los valores lógicos como números: `TRUE` vale 1 y `FALSE` vale 0. Por eso, sumar el resultado de una comparación cuenta cuántos elementos cumplen la condición." >}}

Con este otro ejemplo, aprenderemos a usar el operador de inclusión, `%in%`, que determina si cada elemento de un vector está dentro de otro conjunto de elementos. Creamos un vector con colores, y un segundo vector que contiene un subgrupo de esos colores: los que yo considero más lindos. Luego, usamos `%in%` para saber cuáles de los elementos del primer vector están dentro del grupo de colores lindos:

``` r
colores <- c("rojo", "verde", "azul", "rosado", "amarillo", 
             "morado", "naranjo", "gris", "lavanda", "celeste")
lindos <- c("morado", "rosado")

colores %in% lindos
```

     [1] FALSE FALSE FALSE  TRUE FALSE  TRUE FALSE FALSE FALSE FALSE

Luego, aplicaremos el mismo principio, pero dentro de un `ifelse()`, para asignarle la categoría lindo o feo a cada uno de los colores:

``` r
opinión <- ifelse(colores %in% lindos, 
                  yes = "lindos",
                  no = "feos")

opinión
```

     [1] "feos"   "feos"   "feos"   "lindos" "feos"   "lindos" "feos"   "feos"  
     [9] "feos"   "feos"  

Finalmente, podemos hacer una tabla con los resultados, o una suma condicionada, para saber cuántos colores caen en cada categoría:

``` r
table(opinión)
```

    opinión
      feos lindos 
         8      2 

``` r
paste("Hay", sum(opinión == "feos"), "colores feos,",
      "y", sum(opinión == "lindos"), "colores lindos")
```

    [1] "Hay 8 colores feos, y 2 colores lindos"

{{< info "La función `ifelse()` es parte de R base, es decir, viene incluida en R sin instalar nada. Cuando trabajamos con tablas de datos, el paquete `{dplyr}` ofrece `if_else()`, una versión más estricta con los tipos de datos, y `case_when()`, que permite evaluar varias condiciones a la vez en vez de solo dos." >}}
{{< relacionada "/blog/r_introduccion/dplyr_mutate/" >}}

------------------------------------------------------------------------

## Conclusión

Si bien en estas instrucciones no aprendimos a analizar datos, **comprender los principios de programación es fundamental para pasar al análisis de datos**, porque así tienes las herramientas para resolver dudas recurrentes y una familiaridad con elementos básicos del lenguaje que es necesaria. Por ejemplo, saber lo que es un vector, o entender las particularidades de los tipos o clases, ahorra caer en los errores más recurrentes de personas que entran a R a trabajar directamente con tablas de datos sin entender qué está pasando internamente.

El entender cómo funcionan estas pequeñas herramientas, y familiarizarse con su uso nos facilitará bastante la aplicación del lenguaje al procesamiento de tablas, bases de datos, y otras situaciones en las que podemos aplicar R para ayudarnos y para producir resultados.

{{< etiqueta "básico" >}}
{{< cuadro "Si entendiste este tutorial y quieres pasar al siguiente nivel, revisa [**Herramientas básicas para programar con R**](/blog/r_introduccion/r_intermedio) para aprender cómo aplicar lo que aprendiste dentro de flujos de procesamiento de datos más complejos. Luego podrías atreverte a intentar con este otro tutorial, en el cual se abarcan herramientas básicas de manipulación de datos: [**Introducción a {dplyr} con datos de población**](/blog/r_introduccion/tutorial_dplyr_censo/)." >}}
{{< relacionada "/blog/r_introduccion/r_intermedio/" >}}
{{< relacionada "/blog/r_introduccion/dplyr_intro/" >}}
{{< relacionada "/blog/r_introduccion/recursos_r/" "Para seguir aprendiendo" >}}
{{< cafecito >}}
{{< cursos >}}

[^1]: Si ejecutamos una línea incompleta, puede ser que la consola de R quede esperando que terminemos la expresión o que la completemos, y esto puede ser muy confuso para usuarios principiantes. Por ejemplo, si ejecutamos `1 +`, la consola va a quedar esperando que le demos el número que está esperando que venga, y cualquier otra cosa que le entreguemos va a intentar sumársela a la operación anterior que quedó inconclusa.
