module Practica5 where 

import Data.Char (toUpper)
import Auxiliar 

{-
 Función: hollerBack
 Descripción: Recibe una cadena en minúsculas y devuelve la misma cadena en mayúsculas 
 Uso: 
 hollerBack haskell
 HASKELL 
-}

hollerBack :: String -> String 
hollerBack "" = ""
hollerBack (x:xs) = toUpper x : hollerBack xs

{-
 Función: decimal_binario
 Descripción: Recibe un entero en base decimal y devuelve una lista de enteros que representa el enterio en base binaria. 
 Uso: 
 decimal_binario 10
 [1, 0, 1, 0] 
-}

decimal_binario :: Int -> [Int]
decimal_binario 0 = [0]
decimal_binario 1 = [1]
decimal_binario n =
    if n < 0 then error "No se acepta enteros negativos" 
    else concatena (decimal_binario (n `div` 2)) [n `mod` 2] 

{-
 Función: replica
 Descripción: Toma un entero `x` y un entero `n`, y devuelve una lista con `n` apariciones de `x`.  
 Uso: 
 replica 2 5
 [2, 2, 2, 2, 2] 
-}

replica :: Int -> Int -> [Int]
replica x n = 
    if n <= 0 then []
    else x : replica x (n - 1)

{-
 Función: recuperaElemento
 Descripción: Recibe una lista y un entero que representa un índice, y devuelve el elemento que está en el índice señalado (donde la cuenta de los índices comienza en el 0)
 Uso: 
 recuperaElemento [2, 4, 6] 1
 4 
-}

recuperaElemento :: [a] -> Int -> a
recuperaElemento [] _ = error "La lista está vacía" 
recuperaElemento (x:xs) n =
    if n < 0 then error "La cuenta de los índices comienza en el 0"
    else if n >= longList (x:xs) then error "El índice dado está fuera del rango"
        else if n == 0 then x
            else recuperaElemento xs (n - 1)

{-
 Función: rota
 Descripción: Recibe una lista y un entero `n`, y traslada el primer elemento de la lista al final de esta; repite el proceso `n` veces, retomando la lista resultante a cada paso
 Uso: 
 rota [1, 2, 3, 4, 5] 2
 [3, 4, 5, 1, 2]
-}

rota :: [a] -> Int -> [a]
rota [] _ = []
rota (x:xs) 0 = x:xs 
rota (x:xs) n = 
    if n < 0 then rota (x:xs) (n + longList (x:xs))
        else rota (concatena xs [x]) (n - 1)

{-
 Función: extranio 
 Descripción: Recibe un entero positivo, y regresa una lista de elementos del mismo tipo aplicando el `algoritmo extranio`
 Uso: 
 extranio 13
 [13, 40, 20, 10, 5, 16, 8, 4, 2, 1] 
-} 

extranio :: Int -> [Int]
extranio 1 = [1]
extranio n = 
    if n <= 0 then error "La función opera solamente con enteros positivos"
        else if esPar n then n : extranio (divDos n)
            else n : extranio (sumaEnt (multEnt n 3) 1) 