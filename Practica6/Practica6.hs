module Practica6 where 

import Auxiliar 

data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Show, Eq, Ord) 

{-
 Función 1: nVacios 
 Descripción: recibe un árbol, y devuelve un entero que representa la cantidad de nodos vacíos en el árbol
 Uso: 
 nVacios ((AB 4 (Vacio) (AB 3 Vacio Vacio)))
 3
-}

nVacios :: Arbol a -> Int 
nVacios Vacio = 1
nVacios (AB r ti td) = nVacios ti + nVacios td 

{-
 Función 2: refleja 
 Descripción: recibe un árbol, y devuelve un árbol en que todos los subárboles izquierdos del arbol original son los subárboles derechos, y todos los subárboles derechos del arbol original son los subárboles izquierdos
 Uso: 
 refleja (AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio)))
 AB 4 (AB 3 (AB 5 Vacio Vacio) Vacio) Vacio
-}

refleja :: Arbol a -> Arbol a
refleja Vacio = Vacio 
refleja (AB r ti td) = (AB r (refleja td) (refleja ti))

{-
 Función 3: maximo
 Descripción: recibe un árbol, y devuelve el elemento máximo de entre los nodos del árbol
 Uso: 
 maximo (AB 9.0 (AB 4.0 Vacio (AB 5.0 Vacio (AB 6.1 Vacio Vacio))) Vacio)
 9.0
-}

maximo :: (Ord a) => Arbol a -> a 
maximo Vacio = error "El árbol es vacío (i.e. no tiene elementos)"
maximo (AB r Vacio Vacio) = r
maximo (AB r ti Vacio) = maximoDos r (maximo ti)
maximo (AB r Vacio td) = maximoDos r (maximo td)
maximo (AB r ti td) =  maximoDos (maximoDos r (maximo ti)) (maximo td)

{-
 Función 4: recorrido (elegir alguno de los 3 recorridos)
 Descripción: 
 Uso: 
-}

{-
 Función 5: es balanceado
 Descripción: 
 Uso: 
-}

{-
 Función 6: listaArbol
 Descripción: 
 Uso: 
-}