# Galletas de la abuela María

Ejercicio de **sistemas expertos difusos** implementado con **FuzzyCLIPS 6.10**. El sistema determina la temperatura del horno a partir del índice cromático de unas galletas, que representa su estado de cocción en una escala de 0 a 10.

## Contenido

- Base de conocimientos y reglas difusas: [`bc.clp`](bc.clp)
- Base de hechos con el índice cromático `IC = 6`: [`bh.clp`](bh.clp)
- Resolución manual en PDF: [`resolucion_manual.pdf`](resolucion_manual.pdf)
- Resolución manual fotografiada: [`resolucion_manual.jpg`](resolucion_manual.jpg)
- Capturas de ejecución: [`img/`](img/)

## Variables y reglas

### Entrada: índice cromático

| Valor | Significado |
|---:|---|
| 0 | Galleta cruda |
| 10 | Galleta chamuscada |

Conjuntos difusos definidos en [`bc.clp`](bc.clp):

- **Poco cruda:** `(1/0, 1/4, 0.5/6, 0/7)`
- **Medio hecha:** `(0/3, 1/5, 1/6, 0/8)`
- **Doradita:** `(0/5, 1/7, 1/10)`

### Salida: temperatura del horno

La temperatura se expresa en grados Celsius, en el intervalo de 150 °C a 250 °C:

- **Baja:** `(0/150, 1/160, 1/180, 0/190)`
- **Media:** `(0/170, 1/190, 1/210, 0/230)`
- **Alta:** `(0/210, 1/220, 1/240, 0/250)`

### Base de reglas

| Regla | Condición | Consecuencia |
|---|---|---|
| R1 | Poco cruda | Temperatura media |
| R2 | Medio hecha | Temperatura alta |
| R3 | Doradita | Temperatura baja |

```clips
(defrule regla_1
  (indice_cromatico poco_cruda)
  =>
  (assert (temperatura_horno media)))

(defrule regla_2
  (indice_cromatico medio_hecha)
  =>
  (assert (temperatura_horno alta)))

(defrule regla_3
  (indice_cromatico doradita)
  =>
  (assert (temperatura_horno baja)))
```

## Resolución para IC = 6

### Difusificación

Al evaluar el índice cromático `IC = 6`:

| Conjunto | Grado de pertenencia |
|---|---:|
| Poco cruda | 0,5 |
| Medio hecha | 1 |
| Doradita | 0,5 |

### Inferencia y agregación

Se activan las tres reglas y se aplica el operador mínimo para recortar los conjuntos de salida:

- R1: temperatura media recortada a `0,5`
- R2: temperatura alta completa, con grado `1`
- R3: temperatura baja recortada a `0,5`

La unión agregada tiene estos tramos:

| Temperatura | Grado máximo agregado |
|---|---|
| 150-155 °C | Sube de 0 a 0,5 |
| 155-215 °C | Permanece en 0,5 |
| 215-220 °C | Sube de 0,5 a 1 |
| 220-240 °C | Permanece en 1 |
| 240-250 °C | Baja de 1 a 0 |

### Desdifusificación

| Método | Resultado |
|---|---:|
| Media de los máximos | **230 °C** |
| Centro de gravedad | **206,25 °C** |

La media de los máximos se obtiene del intervalo `[220, 240]`, donde el grado máximo es 1:

```text
(220 + 240) / 2 = 230 °C
```

El centro de gravedad se calcula como el momento dividido por el área del conjunto agregado:

```text
(47,5 × 200 + 12,5 × 230) / (47,5 + 12,5)
= 206,25 °C
```

Los cálculos intermedios, trapecios y gráficas están documentados en [`resolucion_manual.pdf`](resolucion_manual.pdf).

## Ejecución en FuzzyCLIPS

1. Abrir FuzzyCLIPS 6.10.
2. Cargar la base de conocimientos:

   ```clips
   (load "bc.clp")
   ```

3. Cargar la base de hechos:

   ```clips
   (load "bh.clp")
   ```

4. Reiniciar, consultar los hechos y activar las reglas:

   ```clips
   (reset)
   (facts)
   (agenda)
   (rules)
   (run)
   ```

5. Consultar el conjunto difuso de salida:

   ```clips
   (facts)
   ```
6. Calcular la media de los máximos con:
   ```clips
   (maximum-defuzzify 4)
   ```
   FuzzyCLIPS devuelve **230 °C**, coincidiendo con el cálculo manual.

7. Calcular el centro de gravedad con:

   ```clips
   (moment-defuzzify 4)
   ```

   FuzzyCLIPS devuelve aproximadamente **206,25 °C**, coincidiendo con el cálculo manual.

La ejecución también permite representar el conjunto agregado con:

```clips
(plot-fuzzy-value t / 150 250 4)
```

## Capturas de ejecución

La carpeta [`img/`](img/) contiene las capturas del proceso en FuzzyCLIPS:

- Carga de plantillas y reglas.
- Carga de hechos.
- Activación de las tres reglas.
- Facto difuso agregado de la temperatura.
- Representación gráfica del conjunto difuso.
- Cálculo de la desdifusificación por momento.

## Comprobación de resultados

| Resultado | Cálculo manual | FuzzyCLIPS |
|---|---:|---:|
| Centro de gravedad | 206,25 °C | 206,25 °C |
| Media de los máximos | 230 °C | 230 °C |
