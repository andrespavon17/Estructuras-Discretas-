module Auxiliar where 

{-
 Función auxiliar: maximoDos
 Descripción: recibe dos valores, los compara y devuelve el mayor de entre ellos
 Uso: 
 maximoDos 2 5
 5
-}

maximoDos :: (Ord a) => a -> a -> a
maximoDos z w = 
    if z > w then z
    else w 