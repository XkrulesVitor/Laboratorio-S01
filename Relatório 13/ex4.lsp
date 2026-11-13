(defstruct dominio
  nome
  elemento
  dificuldade
  mora)

(defun bonus-elemental (elemento)
  (case elemento
    (:electro 1.5)
    (:hydro   1.2)
    (otherwise 1)))

(defun recompensa-final (d)
  (* (dominio-mora d) (bonus-elemental (dominio-elemento d))))

(defun rota (lista dificuldade-maxima)
  (let* ((possiveis (remove-if-not (lambda (d) (<= (dominio-dificuldade d) dificuldade-maxima))
                                   lista))
         (textos    (mapcar (lambda (d)
                              (format nil "~a - Mora final: ~,1f"
                                      (dominio-nome d)
                                      (recompensa-final d)))
                            possiveis)))
    textos))

(defun main ()
  (let ((dominios
          (list
           (make-dominio :nome "Jardim de Cecilia" :elemento :hydro :dificuldade 2 :mora 2000)
           (make-dominio :nome "Palacio Oculto de Zhou" :elemento :pyro :dificuldade 4 :mora 3000)
           (make-dominio :nome "Pico de Vindagnyr" :elemento :cryo :dificuldade 5 :mora 4000)
           (make-dominio :nome "Jardim Violeta" :elemento :electro :dificuldade 3 :mora 2500)
           (make-dominio :nome "Vale das Lembrancas" :elemento :anemo :dificuldade 1 :mora 1500))))
    (format t "--- Rota (Dificuldade ate 3) ---~%")
    (dolist (item (rota dominios 3))
      (format t "~a~%" item))

    (format t "Total de mora da lista inteira: ~,1f~%"
            (reduce #'+ (mapcar #'recompensa-final dominios)))

    (let ((copia (copy-dominio (car dominios))))
      (setf (dominio-mora copia) 5000)
      (format t "Mora da copia alterada: ~a~%" (dominio-mora copia))
      (format t "Mora do original: ~a~%" (dominio-mora (car dominios))))))

(main)
