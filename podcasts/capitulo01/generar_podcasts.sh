#!/bin/bash
# Genera guiones y audios para el Capítulo 1

DIR="/media/john/casoDos/AlgebraLineal_ModificadoV2_26Abril/docs/podcasts/capitulo01"
EDGETTS="/home/john/.local/bin/edge-tts"
VOICE="es-MX-JorgeNeural"

cd "$DIR" || exit 1

# Función para generar audio
generar() {
    local id=$1
    local texto=$2
    echo "$texto" > "${id}.txt"
    "$EDGETTS" --voice "$VOICE" --file "${id}.txt" --write-media "${id}.mp3"
    echo "✓ Generado: ${id}.mp3"
}

# ============================================
# DEFINICIONES
# ============================================

generar "def-ec-lineal" \
"Definición: Ecuación lineal. Imagina que tienes varias variables, como x uno, x dos, hasta x n. Cada una está multiplicada por un número real, llamado coeficiente, y todas están sumadas e igualadas a una constante. Eso es todo. No hay cuadrados, no hay raíces, no hay productos entre variables. Solo sumas de variables con exponente uno. Una solución es simplemente encontrar los valores numéricos que hagan verdadera esa igualdad. Es el bloque de construcción más básico de todo el álgebra lineal."

generar "def-sistema-lineal" \
"Definición: Sistema de ecuaciones lineales. Ahora imagina que no tienes una sola ecuación, sino varias que deben cumplirse exactamente al mismo tiempo. Eso es un sistema de ecuaciones lineales. Cada ecuación comparte las mismas variables, y una solución del sistema es un conjunto de valores que satisface todas las ecuaciones simultáneamente. Dependiendo de cómo se relacionen estas ecuaciones, puedes tener una única solución, infinitas soluciones, o ninguna solución en absoluto."

generar "def-conjunto-solucion" \
"Definición: Conjunto solución y sistemas equivalentes. El conjunto solución es simplemente la colección de todas las soluciones posibles de un sistema. Dos sistemas se llaman equivalentes cuando tienen exactamente el mismo conjunto solución, aunque las ecuaciones se vean diferentes. Esta idea es clave porque nos permite transformar un sistema complicado en otro más sencillo, sin cambiar sus soluciones."

generar "def-matriz" \
"Definición: Matriz. Una matriz es un arreglo rectangular de números organizados en filas y columnas. Si tiene m filas y n columnas, decimos que es de tamaño m por n. El elemento que está en la fila i y la columna j se denota a sub i j. Las matrices nos permiten representar de forma compacta un sistema completo de ecuaciones, y son la herramienta fundamental para resolverlos de manera eficiente."

generar "def-matriz-aumentada" \
"Definición: Matriz aumentada. Dado un sistema de ecuaciones lineales, la matriz de coeficientes contiene solo los coeficientes de las variables. Pero si añadimos una columna extra con los términos independientes, obtenemos la matriz aumentada. Esta representación es extremadamente útil porque nos permite aplicar operaciones sobre toda la ecuación de una sola vez, simplificando el proceso de resolución."

generar "def-op-elementales" \
"Definición: Operaciones elementales de fila. Existen tres operaciones que podemos realizar sobre las filas de una matriz sin cambiar las soluciones del sistema. Primero, intercambiar dos filas. Segundo, multiplicar una fila por un número distinto de cero. Tercero, sumar a una fila un múltiplo de otra fila. Estas tres operaciones son la base de todos los métodos de eliminación gaussiana."

generar "def-pivote" \
"Definición: Pivote. En una matriz, el pivote de una fila es el primer elemento no nulo de esa fila, contando de izquierda a derecha. Los pivotes juegan un papel crucial en la eliminación gaussiana, porque nos indican qué variables son principales y nos guían en el proceso de reducción de la matriz a formas más simples."

generar "def-escalonada" \
"Definición: Forma escalonada. Una matriz está en forma escalonada cuando cumple tres condiciones. Las filas nulas están abajo. El pivote de cada fila está a la derecha del pivote de la fila anterior. Y todos los elementos debajo de cada pivote son cero. Esta forma nos permite identificar rápidamente las variables libres y aplicar sustitución hacia atrás."

generar "def-escalonada-reducida" \
"Definición: Forma escalonada reducida. Es una forma escalonada con dos condiciones adicionales. Cada pivote debe ser igual a uno, y cada pivote debe ser el único elemento no nulo en su columna. Esta forma es tan limpia que las soluciones del sistema se pueden leer directamente, sin necesidad de hacer sustitución hacia atrás. Es la meta final del método de Gauss-Jordan."

generar "def-gauss" \
"Definición: Eliminación de Gauss. Este método consiste en aplicar operaciones elementales de fila para transformar la matriz aumentada a una forma escalonada equivalente. Una vez en forma escalonada, resolvemos el sistema mediante sustitución hacia atrás, empezando desde la última ecuación y subiendo. Es uno de los algoritmos más eficientes para resolver sistemas de ecuaciones lineales."

generar "def-gauss-jordan" \
"Definición: Eliminación de Gauss-Jordan. Es una extensión del método de Gauss. En lugar de detenernos en la forma escalonada, continuamos aplicando operaciones elementales hasta obtener la forma escalonada reducida. La ventaja es que la solución del sistema puede leerse directamente, sin necesidad de hacer sustitución hacia atrás. Es un poco más de trabajo pero da la respuesta de inmediato."

generar "def-suma-matrices" \
"Definición: Suma de matrices. Para sumar dos matrices, ambas deben tener exactamente el mismo tamaño. La suma se realiza elemento a elemento. Es decir, el elemento i j de la matriz resultante es la suma de los elementos i j de las matrices originales. Es una operación muy natural y cumple propiedades similares a la suma de números reales."

generar "def-producto-escalar" \
"Definición: Producto por escalar. Multiplicar una matriz por un número real, llamado escalar, significa multiplicar cada elemento de la matriz por ese número. Es una operación distributiva respecto a la suma de matrices, y nos permite escalar cualquier matriz tanto como queramos."

generar "def-producto-matrices" \
"Definición: Producto de matrices. El producto de dos matrices se define cuando el número de columnas de la primera coincide con el número de filas de la segunda. El elemento i j del producto se calcula multiplicando la fila i de la primera matriz por la columna j de la segunda, sumando los productos elemento a elemento. Aunque parece complicado, es una de las operaciones más importantes del álgebra lineal, y no es conmutativa en general."

generar "def-transpuesta" \
"Definición: Matriz transpuesta. La transpuesta de una matriz se obtiene intercambiando sus filas por columnas. Es decir, el elemento i j de la matriz original se convierte en el elemento j i de la transpuesta. La transpuesta cumple propiedades muy útiles, como que la transpuesta de un producto es el producto de las transpuestas en orden inverso."

generar "def-matriz-inversa" \
"Definición: Matriz inversa. Una matriz cuadrada A tiene inversa si existe otra matriz, llamada A inversa, tal que al multiplicarlas en cualquier orden se obtiene la matriz identidad. No todas las matrices tienen inversa. Las que sí la tienen se llaman invertibles o no singulares, y son fundamentales para resolver sistemas de ecuaciones."

# ============================================
# TEOREMAS
# ============================================

generar "teo-equiv-filas" \
"Teorema: Equivalencia por operaciones elementales. Si transformamos la matriz aumentada de un sistema usando operaciones elementales de fila, el sistema resultante es equivalente al original. Esto significa que tienen exactamente el mismo conjunto de soluciones. Es la garantía teórica que nos permite simplificar sistemas sin perder información. Sin este teorema, la eliminación gaussiana no tendría sentido."

generar "teo-rouche-frobenius" \
"Teorema de Rouché-Frobenius. Este poderoso teorema nos dice cuándo un sistema tiene solución y cuántas soluciones tiene. Comparando el rango de la matriz de coeficientes con el rango de la matriz aumentada, podemos clasificar cualquier sistema. Si los rangos son diferentes, el sistema es incompatible. Si son iguales e iguales al número de incógnitas, hay solución única. Si son iguales pero menores que el número de incógnitas, hay infinitas soluciones."

generar "teo-prop-producto" \
"Teorema: Propiedades del producto de matrices. El producto de matrices es asociativo, lo que significa que podemos agrupar las matrices de diferentes maneras sin cambiar el resultado. También es distributivo respecto a la suma. Sin embargo, y esto es crucial, el producto de matrices no es conmutativo en general. Es decir, A por B no es igual a B por A. Esta diferencia con los números reales es fuente de muchos errores, así que hay que tener cuidado."

generar "teo-prop-transpuesta" \
"Teorema: Propiedades de la transpuesta. La transpuesta de una transpuesta nos devuelve la matriz original. La transpuesta de una suma es la suma de las transpuestas. El escalar sale sin problema. Y la propiedad más interesante: la transpuesta de un producto es el producto de las transpuestas en orden inverso. Es decir, A B transpuesta es igual a B transpuesta por A transpuesta. Este cambio de orden es muy importante en muchas demostraciones."

generar "teo-unicidad-inversa" \
"Teorema: Unicidad de la inversa. Si una matriz tiene inversa, entonces esa inversa es única. No puede haber dos matrices diferentes que cumplan la condición de ser inversa de la misma matriz. Esta unicidad nos permite hablar de la inversa sin ambigüedad, y es la razón por la que usamos la notación A con exponente menos uno."

generar "teo-inv-producto" \
"Teorema: Propiedades de la matriz inversa. La inversa de una inversa devuelve la matriz original. La inversa de un producto es el producto de las inversas en orden inverso, similar a lo que pasa con la transpuesta. Y la inversa de una transpuesta es la transpuesta de la inversa. Estas tres propiedades hacen que trabajar con matrices invertibles sea muy manejable."

echo ""
echo "=== TODOS LOS PODCASTS GENERADOS ==="
ls -lh *.mp3
