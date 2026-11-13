(defstruct garota-magica
  nome
  escuridao
  bruxas)

(defun escuridao-total (grupo)
  (if (null grupo)
      0
      (+ (garota-magica-escuridao (car grupo))
         (escuridao-total (cdr grupo)))))

(defun total-de-bruxas (grupo)
  (reduce #'+ (mapcar #'garota-magica-bruxas grupo)))

(defun purifica (g quantidade)
  (make-garota-magica :nome      (garota-magica-nome g)
                      :escuridao (if (>= quantidade (garota-magica-escuridao g))
                                     0
                                     (- (garota-magica-escuridao g) quantidade))
                      :bruxas    (garota-magica-bruxas g)))

(defun main ()
  (let* ((homura (make-garota-magica :nome "Homura" :escuridao 65 :bruxas 12))
         (mami   (make-garota-magica :nome "Mami" :escuridao 30 :bruxas 15))
         (sayaka (make-garota-magica :nome "Sayaka" :escuridao 80 :bruxas 5))
         (grupo  (list homura mami sayaka)))
    (format t "Escuridao total: ~a~%" (escuridao-total grupo))
    (format t "Total de bruxas derrotadas: ~a~%" (total-de-bruxas grupo))

    (let ((novo-grupo
            (cons (make-garota-magica :nome "Kyoko" :escuridao 40 :bruxas 10)
                  grupo)))
      (format t "Escuridao com nova garota: ~a (grupo original: ~a)~%"
              (escuridao-total novo-grupo)
              (escuridao-total grupo)))

    (let ((sayaka-purificada (purifica sayaka 50)))
      (format t "Escuridao de ~a original: ~a~%"
              (garota-magica-nome sayaka)
              (garota-magica-escuridao sayaka))
      (format t "Escuridao de ~a purificada: ~a~%"
              (garota-magica-nome sayaka-purificada)
              (garota-magica-escuridao sayaka-purificada)))))

(main)
