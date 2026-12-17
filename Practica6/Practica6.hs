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
 Descripción: 
 Uso: 
-}

{-
 Función 3: max o min (elegir solamente 1)
 Descripción: 
 Uso: 
-}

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