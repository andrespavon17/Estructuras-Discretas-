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