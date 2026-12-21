(deftemplate indice_cromatico
  0 10
  (
    (poco_cruda (0 1) (4 1) (6 0.5) (7 0))
    (medio_hecha (3 0) (5 1) (6 1) (8 0))
    (doradita (5 0) (7 1) (10 1))
  )
)

(deftemplate temperatura_horno
  150 250
  (
    (baja (150 0) (160 1) (180 1) (190 0))
    (media (170 0) (190 1) (210 1) (230 0))
    (alta (210 0) (220 1) (240 1) (250 0))
  )
)

(defrule regla_1
  (indice_cromatico poco_cruda)
=>
  (assert (temperatura_horno media))
)

(defrule regla_2
  (indice_cromatico medio_hecha)
=>
  (assert (temperatura_horno alta))
)

(defrule regla_3
  (indice_cromatico doradita)
=>
  (assert (temperatura_horno baja))
)