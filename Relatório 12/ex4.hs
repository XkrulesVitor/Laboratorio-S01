data Etapa = NaFila | NoBanho | Concluido
  deriving (Show, Eq)

data Atendimento = Atendimento
  { cliente :: String
  , servico :: String
  , valor   :: Double
  , etapa   :: Etapa
  }

descrever :: Atendimento -> String
descrever a =
  cliente a ++ " - " ++ servico a ++ " (" ++ show (etapa a) ++ ")"

concluir :: Atendimento -> Atendimento
concluir a = a { etapa = Concluido }

arrecadado :: [Atendimento] -> Double
arrecadado atendimentos =
  sum (map valor (filter (\a -> etapa a == Concluido) atendimentos))

main :: IO ()
main = do
  let a1 = Atendimento { cliente = "Sem-Rosto", servico = "Banho de Ervas", valor = 150.0, etapa = NoBanho }
  let a2 = Atendimento { cliente = "Espírito do Rio", servico = "Limpeza Completa", valor = 300.0, etapa = NoBanho }
  let a3 = Atendimento { cliente = "Espírito do Rabanete", servico = "Banho Termal", valor = 80.0, etapa = NaFila }

  let atendimentos = [a1, a2, a3]
  let atualizados = [concluir a1, concluir a2, a3]

  putStrLn "--- Atendimentos originais ---"
  mapM_ putStrLn (map descrever atendimentos)
  putStrLn ("Arrecadado: R$ " ++ show (arrecadado atendimentos))

  putStrLn "--- Atendimentos atualizados ---"
  mapM_ putStrLn (map descrever atualizados)
  putStrLn ("Arrecadado: R$ " ++ show (arrecadado atualizados))
