(defstruct erva
  nome
  preco-por-grama
  toxicidade)

(defun classifica-erva (erva)
  (cond ((>= (erva-toxicidade erva) 7) "veneno")
        ((>= (erva-toxicidade erva) 4) "use com cuidado")
        (t "segura")))

(defun preco-da-dose (erva gramas)
  (* (erva-preco-por-grama erva) gramas))

(defun descreve-erva (erva)
  (format nil "~a - R$~,2f/g (~a)"
          (erva-nome erva)
          (erva-preco-por-grama erva)
          (classifica-erva erva)))

(defun aviso (erva)
  (if (>= (erva-toxicidade erva) 7)
      "Maomao vai testar a erva em si mesma antes."
      "Erva liberada para o paciente."))

(defun main ()
  (let ((estoque
          (list
           (make-erva :nome "Beladona" :preco-por-grama 15.50 :toxicidade 9)
           (make-erva :nome "Aconito Diluido" :preco-por-grama 8.00 :toxicidade 5)
           (make-erva :nome "Camomila" :preco-por-grama 2.50 :toxicidade 1))))
    (dolist (e estoque)
      (format t "~a - ~a~%" (descreve-erva e) (aviso e)))
    (format t "Preco da dose (10g de ~a): R$~,2f~%"
            (erva-nome (car estoque))
            (preco-da-dose (car estoque) 10))))

(main)
