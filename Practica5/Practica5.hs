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
 Función: decimalBinario
 Descripción: 
 Uso: 
-}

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
 Descripción: 
 Uso: 
-}

{-
 Función: rota
 Descripción: 
 Uso: 
-}

{-
 Función: extranio 
 Descripción: 
 Uso: 
-}