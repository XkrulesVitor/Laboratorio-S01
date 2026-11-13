data Esboco = Esboco
  { titulo  :: String
  , tecnica :: String
  , horas   :: Int
  }

esbocoMaisRecente :: [Esboco] -> String
esbocoMaisRecente []    = "O caderno está vazio."
esbocoMaisRecente (e:_) = titulo e ++ " (" ++ tecnica e ++ ")"

contarEsbocos :: [Esboco] -> Int
contarEsbocos []        = 0
contarEsbocos (_:resto) = 1 + contarEsbocos resto

horasDesenhando :: [Esboco] -> Int
horasDesenhando []        = 0
horasDesenhando (e:resto) = horas e + horasDesenhando resto

main :: IO ()
main = do
  let caderno =
        [ Esboco { titulo = "Torre Antiga", tecnica = "nanquim", horas = 4 }
        , Esboco { titulo = "Corvo na Neve", tecnica = "carvão", horas = 3 }
        , Esboco { titulo = "Floresta Sombria", tecnica = "grafite", horas = 5 }
        ]

  putStrLn ("Mais recente: " ++ esbocoMaisRecente caderno)
  putStrLn ("Total de esboços: " ++ show (contarEsbocos caderno))
  putStrLn ("Horas desenhando: " ++ show (horasDesenhando caderno))
  putStrLn (esbocoMaisRecente [])

  let cadernoNovo = Esboco { titulo = "Gárgula de Pedra", tecnica = "nanquim", horas = 2 } : caderno

  putStrLn "--- Caderno novo ---"
  putStrLn ("Mais recente: " ++ esbocoMaisRecente cadernoNovo)
  putStrLn ("Total de esboços: " ++ show (contarEsbocos cadernoNovo))

  putStrLn "--- Caderno anterior ---"
  putStrLn ("Mais recente: " ++ esbocoMaisRecente caderno)
  putStrLn ("Total de esboços: " ++ show (contarEsbocos caderno))

  -- putStrLn (titulo (head []))
