module Auxiliar where 

{-
 Función auxiliar: concatena 
 Descripción: recibe dos listas y devuelve una solamente lista con los elementos de todas las listas)
 Uso: 
 concatena [1, 2, 3] [4, 5]
 [1, 2, 3, 4, 5]
-}

concatena :: [a] -> [a] -> [a]
concatena [] ys = ys 
concatena (x:xs) ys = x : (concatena xs ys) 

{-
 Función auxiliar: longList 
 Descripción: toma una lista, y devuelve un entero que representa la longitud de la lista (la cantidad de elementos de la lista)
 Uso: 
 longList [1, 2, 3]
 3
-}

longList :: [a] -> Int 
longList [] = 0
longList (x:xs) = 1 + longList xs 