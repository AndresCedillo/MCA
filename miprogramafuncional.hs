--Solo es ejecutable en haskell, porque puede pasar, retornar y almacenar funciones, sin envoltorios.
--Es un lenguaje tipado fuerte, y en los lenguajes imperativos, se requiere templates, generics, o interfaces más complejas.
--No hay efectos secundarios, y en los imperativos con estado mutable, una función podría modificar variables externas.
--La expresión aplicarDosVeces f x siempre produce el mismo valor, mientras que en otros lenguajes una función puede tener efectos secundarios, no hay garantía de pureza.

--Es una función de orden superior que toma una función f y un valor x de tipo a.
--Aplica la función f al valor x y luego aplica f al resultado de la primera aplicación. Es decir, calcula f(f(x)).
aplicarDosVeces :: (a -> a) -> a -> a
aplicarDosVeces f x = f (f x)

--Una función simple que toma un entero x y devuelve el resultado de multiplicarlo por 2.
doblar :: Int -> Int
doblar x = x * 2

--Una función simple que toma un entero x y devuelve el resultado de sumarle 1.
incrementar :: Int -> Int
incrementar x = x + 1

main :: IO ()
main = do
    putStrLn ("doblar aplicado dos veces a 3 = " ++ show (aplicarDosVeces doblar 3))
    putStrLn ("incrementar aplicado dos veces a 10 = " ++ show (aplicarDosVeces incrementar 10))
