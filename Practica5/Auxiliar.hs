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

{-
 Función auxiliar: esPar
 Descripción: toma un entero, evalúa si es par, y devuelve un booleano, según sea el caso: 
 (1) si el entero es 0, entonces devuelve verdadero
 (2) si el entero es 1, entonces devuelve falso 
 (3) para todo otro entero, la función recurrse a sí misma sobre el resultado de restar dos al entero originarl 
 Uso 1: 
 esPar 0
 True
 Uso 2: 
 esPar 3
 False 
-}

esPar :: Int -> Bool
esPar 0 = True
esPar 1 = False 
esPar n = 
    if n < 0 then esPar ((abs n) - 2)
        else esPar (n-2)

{-
 Función auxiliar: divDos
 Descripción: recibe un entero, evalúa cuantas veces cabe el 2 en ese entero, y devuelve el resultado de la división entera del entero entre 2
 Uso: 
 divDos 5
 2
-}

divDos :: Int -> Int 
divDos n =
    if n < 2 then 0 --pues el 2 no cabe vez alguna en un entero menor que 2
    else sumaEnt 1 (divDos (n - 2))

{-
 Función: sumaEnt
 Descripción: Recibe dos enteros y devuelve el resultado la suma de ellos 
 Uso 1: 
 sumaEnt 4 5
 9
 Uso 2: 
 sumaEnt (-1) (-1)
 -2
-}

sumaEnt :: Int -> Int -> Int
sumaEnt n m = 
    if m == 0 then n
    else if m > 0 then sumaEnt (succ n) (pred m)
        else sumaEnt (pred n) (succ m) 

{-
 Función: multEnt
 Descripción: Recibe dos enteros y devuelve el resultado del producto de ellos 
 Uso 1: 
 multEnt 4 5 
 20 
 Uso 2: 
 multEnt 2 (-1)
 -2
-}

multEnt :: Int -> Int -> Int
multEnt n m = 
    if n == 0 || m == 0 then 0
    else if m > 0 then sumaEnt n (multEnt n (pred m))
        else negate (multEnt n (negate m))