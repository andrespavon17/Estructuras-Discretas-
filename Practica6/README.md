# Práctica 6: *Árboles binarios* 

## **Objetivos:** 

- Implementar funciones recursivas que operen sobre los datos del tipo árbol. 
- Continuar la labor de codificación con pruebas unitarias. 
- Aprender a construir la representación gráfica de los árboles binarios con texto plano Mermaid. 
- Familiarizarse con el concepto de *Binary Search Tree* (BST), y, en particular con el concepto de BST *balanceado*. 

## **Tiempo requerido para llevar a cabo la práctica:** 
5 horas, aproximadamente. 

## **Ejercicio favorito:**



## **Comentarios:**



## **Árboles binarios**

Para esta práctica consideramos datos del tipo: 

`data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Show, Eq, Ord)` 

A continuación, ofrecemos la representación gráfica de algunos árboles binarios: 

1. Árbol binario de altura 3

```Mermaid
graph TB;
    A((1))-->B((2))
    A-->C((3));
    B-->D((4))
    B-->E((5))
    C-->F((6))
    C-->G((7))
```

2. Árbol binario de altura 5

```Mermaid
graph TB;
    A((hola))-->B((miaw))
    A-->C((adiós));
    B-->D((ey))
    B-->E((ay))
    C-->F((bien))
    C-->G((mal))
    D-->H((viaje))
    D-->I((nunca))
    E-->J((chamba))
    E-->K((casita))
    F-->L((edificio))
    F-->M((hospital))
    G-->N((bosque))
    G-->O((viento))
    H-->P((awa))
    H-->Q((azul))
    I-->R((camión))
    I-->S((sortija))
    J-->T((gatito))
    J-->U((doggie))
    K-->V((pez))
    K-->X((tomate))
    L-->Y((sol))
    L-->Z((lluvia))
    M-->A1((limón))
    M-->B1((azúcar))
    N-->C1((queso))
    N-->D1((soda))
    O-->E1((árbol))
    O-->F1((ratón))

```

## **Una pregunta sobre la función `listaArbol`: ¿qué sucede cuando la lista no está ordenada y qué cuando sí está ordenada?**

## **De acuerdo con el ejemplo de la función `foldl` o `foldr`, ¿es el árbol resultante un *BST balanceado*?**

## **De manera conceptual, ¿cuál sería la idea para que `foldl` o `foldr` nos ayude a insertar BST balanceados?**

## **¿Cuáles son las ventajas que tienen las funciones `foldl` sobre `foldr`?**

## **¿Cuáles son las ventajas que tienen las funciones `foldr` sobre `foldl`?**

## **Referencias:**

- Foldr Foldl Foldl'. (2019). HaskellWiki. Recuperado el 16 de diciembre de 2026, de: https://wiki.haskell.org/index.php?title=Foldr_Foldl_Foldl%27&oldid=62842 
- Lipovača, M. (2011). *Learn You a Haskell for Great Good!* No Starch Press. https://learnyouahaskell.github.io/ 
- Marlow, S. (Ed.). (2010). *The Haskell 2010 language report*. Haskell.org. https://www.haskell.org/onlinereport/haskell2010/