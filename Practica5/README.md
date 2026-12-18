# Práctica 5: *Listas por recursión* 

## **Objetivos:** 

- Implementar funciones recursivas que operen sobre los datos del tipo lista. 
- Familiarizarse con el uso de pruebas unitarias. 

## **Tiempo requerido para llevar a cabo la práctica:** 

12 horas, aproximadamente. 

## **Ejercicio favorito:**

A decir verdad, mi ejercicio favorito fue el tercero: la función `replica`. 

Me gustó porque fue simple. 

Desde luego, fue estimulante el reto que trajeron las últimas tres funciones. 

Pero este ejercicio fue mi favorito porque lo logré con facilidad y sentí así alguna seguridad con mi conocimiento. 

## **Comentarios:**

En esta ocasión, hallé dificultades de todo tipo para llevar a cabo la práctica satisfactoriamente. 

En particular, diseñar los algoritmos para lograr las funciones recursivas `recuperaElemento`, `rota` y `extranio` fue un reto. 

He aprendido que, al definir una función, es necesario considerar todas las entradas posibles, para así manejar adecuadamente los errores y los casos límite. 

## **¿Qué es la *recursión de cola* (tail recursion)?**

La *recursión de cola* es un fenómeno relativo a las funciones recursivas, como las que hemos estudiado a lo largo del curso. 

Se dice de una función el tener recursión de cola cuando la llamada a sí misma (la recursión propiamente dicha) es la última operación que la función ejecuta antes de devolver el resultado final. 

En otras palabras: el valor de retorno de una función con recursión de cola es siempre devuelto directamente, no quedando, pues, operación aritmética, constructor o combinación alguna pendiente sobre el resultado de la llamada recursiva. 

## **¿Cuál es la relación entre las funciones de orden superior `foldr` y `foldl` con esta clase de recursión?** 

Para responder a esta pregunta, digamos primero lo que sea `fold`. 

El nombre `fold` designa una familia de funciones de orden superior cuyos miembros procesan una estructura de datos (generada recursivamente) en un orden y una sucesión particular, y construyen así un valor de retorno. 

Más precisamente, las funciones de la familia `fold` operan descomponiendo una estructura de datos (una lista, normalmente) y combinando sus elementos, para producir solamente un resultado. 

La función `foldl` es una función con recursión de cola: recorre la lista de izquierda a derecha, actualizando un acumulador a cada paso del recorrido, y devolviendo finalmente una llamada recursiva directa sobre la cola de la lista. 

La función `foldr` es una función que, a diferencia de la anterior, no tiene recursión de cola. `foldr` asocia las operaciones hacia la derecha, dejando pendiente la aplicación de la función combinadora hasta que la llamada recursiva sobre el resto de la lista concluye. 

## **Referencias:**

- Foldr Foldl Foldl'. (2019). HaskellWiki. Recuperado el 15 de diciembre de 2026, de: https://wiki.haskell.org/index.php?title=Foldr_Foldl_Foldl%27&oldid=62842 
- Lipovača, M. (2011). *Learn You a Haskell for Great Good!* No Starch Press. https://learnyouahaskell.github.io/ 
- Marlow, S. (Ed.). (2010). *The Haskell 2010 language report*. Haskell.org. https://www.haskell.org/onlinereport/haskell2010/
- Tail recursion. (2019). HaskellWiki. Recuperado el 15 de diciembre de 2026, de: https://wiki.haskell.org/index.php?title=Tail_recursion&oldid=62916 