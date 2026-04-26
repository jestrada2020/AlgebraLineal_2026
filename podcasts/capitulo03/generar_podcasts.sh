#!/bin/bash
# Genera guiones y audios para el Capítulo 3

DIR="/media/john/casoDos/AlgebraLineal_ModificadoV2_26Abril/docs/podcasts/capitulo03"
EDGETTS="/home/john/.local/bin/edge-tts"
VOICE="es-MX-JorgeNeural"

cd "$DIR" || exit 1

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

generar "def-vector-Rn" \
"Definición: Vector en R n. Un vector en R n es simplemente una lista ordenada de n números reales. Imagina una fila de números encerrada entre paréntesis. Cada número se llama componente o coordenada del vector. El conjunto de todos estos vectores se denota R n. En dos o tres dimensiones, podemos visualizarlos como flechas que salen del origen."

generar "def-operaciones-vectores" \
"Definición: Operaciones con vectores. En R n definimos dos operaciones básicas. La suma vectorial se hace componente a componente: sumas la primera con la primera, la segunda con la segunda, y así sucesivamente. El producto por escalar multiplica cada componente por un número real. Estas operaciones hacen que R n se comporte como una estructura algebraica muy rica."

generar "def-producto-punto" \
"Definición: Producto punto. El producto punto de dos vectores es un número real que se obtiene multiplicando las componentes correspondientes y sumando los resultados. Es decir, multiplicas la primera con la primera, la segunda con la segunda, sumas todo, y obtienes un escalar. Esta operación es fundamental porque nos permite definir longitudes, ángulos y perpendicularidad."

generar "def-norma" \
"Definición: Norma. La norma de un vector es su longitud o magnitud. Se calcula como la raíz cuadrada de la suma de los cuadrados de sus componentes. Es la generalización del teorema de Pitágoras a n dimensiones. Un vector con norma igual a uno se llama vector unitario."

generar "def-angulo" \
"Definición: Ángulo entre vectores. El ángulo entre dos vectores no nulos se define usando el coseno. Específicamente, el coseno del ángulo es el producto punto de los vectores dividido por el producto de sus normas. Este valor siempre está entre cero y pi, lo que nos da un ángulo bien definido."

generar "def-ortogonalidad" \
"Definición: Ortogonalidad. Dos vectores son ortogonales, o perpendiculares, cuando su producto punto es cero. Geométricamente, esto significa que forman un ángulo de noventa grados. La ortogonalidad es uno de los conceptos más importantes del álgebra lineal, con aplicaciones en proyecciones, bases ortonormales y mucho más."

generar "def-espacio-vectorial" \
"Definición: Espacio vectorial. Un espacio vectorial es un conjunto de elementos, llamados vectores, en el que podemos sumar vectores y multiplicarlos por escalares, y el resultado sigue estando en el conjunto. Además, debe cumplir ocho axiomas: conmutatividad, asociatividad, existencia de elemento neutro, inverso aditivo, y cuatro propiedades de distributividad con los escalares. Ejemplos incluyen R n, las matrices, los polinomios y las funciones continuas."

generar "def-subespacio" \
"Definición: Subespacio vectorial. Un subespacio es un subconjunto de un espacio vectorial que por sí mismo es un espacio vectorial. Es decir, si tomas dos vectores del subconjunto, su suma sigue ahí. Si multiplicas un vector del subconjunto por un escalar, el resultado sigue ahí. Todo subespacio debe contener al vector cero. Ejemplos: rectas y planos que pasan por el origen en R tres."

generar "def-combinacion-lineal" \
"Definición: Combinación lineal. Dados varios vectores, una combinación lineal es cualquier expresión que se forma multiplicando cada vector por un escalar y sumando los resultados. Es como decir: tomo un poco de este vector, un poco del otro, y los mezclo. Las combinaciones lineales son la herramienta básica para construir espacios vectoriales."

generar "def-espacio-generado" \
"Definición: Espacio generado. El espacio generado por un conjunto de vectores es el conjunto de todas las combinaciones lineales posibles de esos vectores. Es el subespacio más pequeño que contiene a todos ellos. Si piensas en los vectores como direcciones, el espacio generado es todo el territorio que puedes alcanzar moviéndote en esas direcciones."

generar "def-dependencia-lineal" \
"Definición: Dependencia e independencia lineal. Un conjunto de vectores es linealmente dependiente si al menos uno de ellos puede escribirse como combinación lineal de los otros. Equivalentemente, si existe una combinación lineal igual a cero donde no todos los coeficientes son cero. Si la única forma de obtener cero es con todos los coeficientes iguales a cero, entonces son linealmente independientes."

generar "def-base" \
"Definición: Base. Una base de un espacio vectorial es un conjunto de vectores que cumple dos condiciones: son linealmente independientes, y generan todo el espacio. Es decir, cualquier vector del espacio puede escribirse de forma única como combinación lineal de los vectores de la base. Una base es como un sistema de coordenadas para el espacio."

generar "def-dimension" \
"Definición: Dimensión. La dimensión de un espacio vectorial es el número de vectores en cualquiera de sus bases. Todas las bases de un mismo espacio tienen el mismo número de elementos. Si un espacio tiene dimensión n, significa que necesitamos exactamente n vectores independientes para describir todo el espacio."

generar "def-matriz-cambio-base" \
"Definición: Matriz de cambio de base. Cuando tenemos dos bases diferentes para el mismo espacio, la matriz de cambio de base nos permite convertir las coordenadas de un vector de una base a la otra. Cada columna de esta matriz contiene las coordenadas de un vector de la primera base expresado en la segunda base."

# ============================================
# TEOREMAS
# ============================================

generar "teo-prop-vectores" \
"Teorema: Propiedades de los vectores. Las operaciones con vectores en R n satisfacen propiedades muy naturales. La suma es conmutativa y asociativa. El vector cero actúa como elemento neutro. Cada vector tiene un opuesto. El producto por escalar es distributivo respecto a la suma de vectores y respecto a la suma de escalares. Y multiplicar por uno deja el vector invariante. Estas propiedades son exactamente las que abstraemos para definir espacios vectoriales."

generar "teo-desigualdad-cauchy-schwarz" \
"Teorema: Desigualdad de Cauchy-Schwarz. Este teorema fundamental establece que el valor absoluto del producto punto de dos vectores nunca es mayor que el producto de sus normas. Es decir, el producto punto está acotado por las longitudes de los vectores. La igualdad se cumple únicamente cuando los vectores son linealmente dependientes, es decir, uno es múltiplo del otro."

generar "teo-desigualdad-triangulo" \
"Teorema: Desigualdad triangular. La longitud de la suma de dos vectores nunca es mayor que la suma de sus longitudes individuales. Geométricamente, esto dice que el camino directo entre dos puntos nunca es más largo que el camino que pasa por un tercer punto. Es una generalización de la famosa desigualdad triangular de la geometría euclidiana."

generar "teo-subespacio-trivial" \
"Teorema: Subespacios triviales. En cualquier espacio vectorial, el conjunto que solo contiene al vector cero y el espacio completo son ambos subespacios. Son los subespacidos triviales. Cualquier otro subespacio que no sea ni el cero ni todo el espacio se llama subespacio propio."

generar "teo-generado-subespacio" \
"Teorema: El espacio generado es subespacio. El conjunto de todas las combinaciones lineales de un conjunto finito de vectores siempre forma un subespacio vectorial. Esto es importante porque nos garantiza que cuando tomamos combinaciones lineales, nunca salimos del espacio vectorial."

generar "teo-dependencia-criterios" \
"Teorema: Criterios de dependencia lineal. Si un conjunto contiene el vector cero, es linealmente dependiente. Si contiene dos vectores iguales, también es dependiente. En R n, cualquier conjunto con más de n vectores es necesariamente linealmente dependiente. Estos criterios nos permiten detectar dependencia rápidamente sin hacer cálculos complicados."

generar "teo-base-unica" \
"Teorema: Unicidad de coordenadas. Si tenemos una base, cada vector del espacio puede escribirse de manera única como combinación lineal de los vectores de la base. Los coeficientes de esta combinación se llaman coordenadas del vector respecto a esa base. Esta unicidad es lo que hace útiles las bases para representar vectores numéricamente."

generar "teo-dimension-bases" \
"Teorema: Todas las bases tienen el mismo tamaño. Si un espacio vectorial tiene una base con n vectores, entonces todas sus bases tienen exactamente n vectores. Esto justifica la definición de dimensión: es un número bien definido que caracteriza al espacio. No importa qué base elijas, siempre necesitarás el mismo número de vectores."

generar "teo-cambio-coordenadas" \
"Teorema: Cambio de coordenadas. Si multiplicamos el vector de coordenadas en una base por la matriz de cambio de base, obtenemos el vector de coordenadas en la otra base. La matriz de cambio de base es siempre invertible, y su inversa es la matriz de cambio en sentido contrario. Este teorema nos permite cambiar de sistema de coordenadas de forma sistemática."

echo ""
echo "=== TODOS LOS PODCASTS GENERADOS ==="
ls -lh *.mp3
