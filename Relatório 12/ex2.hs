pesoMaximo :: Double
pesoMaximo = 10.0
-- pesoMaximo = 15.0

data Encomenda = Encomenda
  { destinatario :: String
  , peso         :: Double
  , frete        :: Double
  }

descrever :: Encomenda -> String
descrever e =
  destinatario e ++ " - " ++ show (peso e) ++ " kg - R$ " ++ show (frete e)

cabemNaVassoura :: [Encomenda] -> [Encomenda]
cabemNaVassoura encomendas =
  filter (\e -> peso e <= pesoMaximo) encomendas

totalDeFretes :: [Encomenda] -> Double
totalDeFretes encomendas =
  sum (map frete encomendas)

main :: IO ()
main = do
  let encomendas =
        [ Encomenda { destinatario = "Osono", peso = 3.5, frete = 15.0 }
        , Encomenda { destinatario = "Tombo", peso = 12.0, frete = 40.0 }
        , Encomenda { destinatario = "Madame", peso = 5.0, frete = 25.0 }
        , Encomenda { destinatario = "Fukuo", peso = 15.5, frete = 50.0 }
        ]
  let possiveis = cabemNaVassoura encomendas

  putStrLn "--- Todas as encomendas ---"
  mapM_ putStrLn (map descrever encomendas)

  putStrLn "--- Cabem na vassoura ---"
  mapM_ putStrLn (map descrever possiveis)

  putStrLn ("Total de fretes: R$ " ++ show (totalDeFretes possiveis))
