LRPD3: Análisis estadístico de glucosa y factores asociados

Universidad Privada San Juan Bautista

Asignatura: Sistematización y Métodos Estadísticos

Integrantes:

Orozco Torres, Lesly Jakeline

Ramos Lliuya, Areli

Docente: Landeo Alafaro, Elmer Leonidas

1. Descripción general del proyecto

El presente proyecto tiene como finalidad desarrollar un análisis estadístico de una base de datos relacionada con indicadores antropométricos, bioquímicos y características demográficas de los participantes, prestando especial atención a la concentración de glucosa y su posible relación con determinadas variables explicativas.

Para el desarrollo de la práctica se utilizó la base de datos s14_glucosa_circun.csv, proporcionada por el docente. Esta contiene 194 registros y 10 variables, entre ellas edad, sexo, circunferencia de cintura, índice de masa corporal (IMC), ácido úrico, glucosa, HDL, triglicéridos y síndrome metabólico.

El procesamiento de los datos se realizó mediante el lenguaje de programación R y el entorno de desarrollo RStudio. Se aplicaron procedimientos de revisión, identificación de datos faltantes, estadística descriptiva, representación gráfica y modelamiento mediante regresión lineal múltiple.

El proyecto se documentó en un repositorio de GitHub con el propósito de conservar los archivos utilizados, organizar los resultados y facilitar la reproducibilidad del procedimiento estadístico.

2. Objetivo del análisis

Analizar la relación entre la concentración de glucosa y las variables circunferencia de cintura, edad y sexo mediante un modelo de regresión lineal múltiple, complementando el análisis con procedimientos de estadística descriptiva y evaluación de los supuestos del modelo.

Asimismo, se busca identificar la presencia de datos faltantes, describir las características de las variables estudiadas y comunicar los resultados mediante tablas y gráficos que permitan una interpretación estadística fundamentada.

3. Procedencia y características de los datos

La base de datos utilizada fue proporcionada por el docente para el desarrollo de la práctica.

Nombre del archivo: s14_glucosa_circun.csv

Número de registros: 194.

Número de variables: 10.

Formato: CSV.

Software utilizado: R y RStudio.

Versión de R: 4.6.1.

Procedencia: Base de datos asignada por el docente.

Unidades de medición: No especificadas en la información proporcionada para la práctica.

Las variables consideradas en el análisis incluyen información demográfica y antropométrica, así como indicadores bioquímicos relacionados con el metabolismo.

4. Metodología

El procedimiento estadístico se desarrolló en diferentes etapas para garantizar una organización adecuada de la información y documentar cada decisión tomada durante el análisis.

4.1. Importación y exploración de los datos

Inicialmente, se importó el archivo CSV al entorno de RStudio. Posteriormente, se examinó la estructura de la base de datos mediante funciones como str(), head(), dim() y summary().

Esta etapa permitió identificar el número de observaciones, las variables disponibles, sus tipos de datos y los primeros registros. La exploración inicial fue necesaria para reconocer la estructura de la información antes de realizar los procedimientos estadísticos.

4.2. Identificación de datos faltantes

Se realizó una revisión de los valores ausentes en la base de datos mediante la función `colSums(is.na())` de R. Este procedimiento permitió identificar la cantidad de datos faltantes en cada variable y reconocer cuáles requerían especial atención antes de realizar el análisis estadístico.

Los resultados obtenidos fueron los siguientes:

| Variable | Datos faltantes | Porcentaje de datos faltantes |
|:---|---:|---:|
| IMC | 13 | 6.70 % |
| Glucosa | 22 | 11.34 % |
| Síndrome metabólico | 8 | 4.12 % |

Los resultados muestran que la variable glucosa presenta la mayor cantidad de datos faltantes, con 22 registros, equivalente al 11.34 % del total. En segundo lugar, se encuentra el IMC, con 13 datos ausentes (6.70 %), mientras que el síndrome metabólico presenta 8 datos faltantes (4.12 %).

La identificación de estos valores fue importante para determinar la disponibilidad de información y evitar que los datos ausentes fueran considerados como valores válidos durante los cálculos.

4.3. Análisis estadístico descriptivo

Se realizó el análisis estadístico descriptivo de las variables edad, índice de masa corporal (IMC) y glucosa, con la finalidad de conocer su comportamiento y distribución dentro de la población estudiada.

Para ello, se calcularon medidas de tendencia central y dispersión, como la media, mediana, desviación estándar, valor mínimo y valor máximo. Estos indicadores permiten resumir la información y reconocer las diferencias existentes entre los registros analizados.

Los resultados obtenidos se presentan en la siguiente tabla:

| Variable | Media | Mediana | Desviación estándar | Mínimo | Máximo |
|:---|---:|---:|---:|---:|---:|
| Edad | 49.75 | 49.00 | 17.82 | 20.00 | 80.00 |
| IMC | 29.19 | 28.06 | 6.94 | 15.90 | 84.87 |
| Glucosa | 107.29 | 100.00 | 31.71 | 36.00 | 375.00 |

En relación con la edad, se obtuvo una media de 49.75 años y una mediana de 49 años, lo que indica que los valores centrales de esta variable son cercanos. La desviación estándar de 17.82 refleja una variabilidad considerable en las edades de los participantes.

4.4. Representación gráfica

Se elaboraron gráficos para facilitar la exploración visual de los datos y observar posibles patrones en las variables.

Se generaron las siguientes figuras:

Histograma de la distribución de glucosa.

Gráfico de dispersión entre circunferencia de cintura y glucosa.

Gráfico de dispersión entre edad y glucosa.

Gráficos de diagnóstico del modelo de regresión.

Estas representaciones permiten complementar las tablas descriptivas y reconocer posibles patrones, dispersión y observaciones que requieren una revisión adicional.

4.5. Modelo de regresión lineal múltiple

Se ajustó un modelo de regresión lineal múltiple considerando la glucosa como variable dependiente y la circunferencia de cintura, edad y sexo como variables explicativas.

La expresión del modelo fue:

glucosa ~ circun_cintura + edad + sexo

Para este procedimiento se utilizaron 172 registros completos de los 194 disponibles.

La elección de la regresión lineal múltiple permitió evaluar la asociación de cada variable explicativa con la glucosa, considerando simultáneamente las demás variables incorporadas al modelo.

5. Resultados del modelo estadístico

Los principales resultados del ajuste fueron:

| Indicador | Resultado |
|:---|---:|
| Registros analizados | 172 |
| R² | 0.006938 |
| R² ajustado | -0.0108 |
| Estadístico F | 0.3912 |
| Valor p global | 0.7595 |
| Error estándar residual | 15.11 |

El coeficiente de determinación (R²) fue de 0.006938, lo que indica que el modelo explica aproximadamente el 0.69 % de la variabilidad observada en la glucosa.

Por otro lado, el valor p global fue de 0.7595, superior al nivel de significancia de 0.05. Por lo tanto, no se encontró evidencia estadística suficiente para afirmar que las variables explicativas, consideradas conjuntamente, presentan una asociación lineal significativa con la concentración de glucosa en esta muestra.

El R² ajustado negativo también refleja la limitada capacidad explicativa del modelo.

Estos resultados deben interpretarse con prudencia, ya que la ausencia de significancia estadística no demuestra que las variables carezcan de toda relación con la glucosa, sino que el modelo evaluado no encontró evidencia suficiente para establecer dicha asociación en los datos analizados.

6. Evaluación de los supuestos del modelo

Con el propósito de evaluar la adecuación del modelo de regresión lineal múltiple, se realizaron pruebas estadísticas y una revisión gráfica de los residuos.

6.1. Normalidad de los residuos

Se aplicó la prueba de Shapiro-Wilk, obteniéndose:

Estadístico W: 0.99234.

Valor p: 0.4978.

Debido a que el valor p es superior a 0.05, no se rechazó la hipótesis nula de normalidad. Por tanto, no se encontró evidencia estadística suficiente de que los residuos se aparten de una distribución normal.

6.2. Homogeneidad de varianzas

Se utilizó la prueba de Breusch-Pagan, obteniéndose:

Estadístico BP: 2.1627.

Grados de libertad: 3.

Valor p: 0.5393.

Como el valor p es superior a 0.05, no se encontró evidencia estadística suficiente de heterocedasticidad. Este resultado es compatible con el supuesto de homogeneidad de varianzas.

6.3. Observaciones potencialmente influyentes

Se calculó la distancia de Cook para identificar registros que podrían ejercer influencia sobre el ajuste del modelo.

El valor máximo obtenido fue de 0.0615. También se identificaron observaciones que superaron el umbral exploratorio de 4/n, por lo que se consideró necesario revisar su posible influencia.

Estos registros no fueron eliminados automáticamente, debido a que superar dicho umbral no significa necesariamente que sean errores o datos incorrectos.

7. Organización del repositorio

El proyecto se organizó en GitHub para conservar el código, la base de datos y los resultados generados durante el análisis.

La estructura del repositorio es la siguiente:

```text
LRPD3/
│
├── datos/
│   └── s14_glucosa_circun.csv
│
├── resultados/
│   ├── graficos/
│   │   ├── histograma_glucosa.png
│   │   ├── cintura_glucosa.png
│   │   ├── edad_glucosa.png
│   │   └── diagnostico_modelo.png
│   │
│   ├── tablas/
│   │   ├── coeficientes_modelo.csv
│   │   ├── datos_faltantes.csv
│   │   └── estadisticas_descriptivas.csv
│   │
│   ├── modelo_final.txt
│   ├── pruebas_diagnosticas.txt
│   └── sessionInfo.txt
│
├── analisis.R
├── LRPD3.Rproj
└── README.md
```

Cada elemento cumple una función específica:

analisis.R: contiene las instrucciones utilizadas para importar, procesar, analizar y guardar los resultados.

datos/: conserva la base de datos original proporcionada para la práctica.

resultados/tablas/: almacena las tablas estadísticas generadas.

resultados/graficos/: contiene las representaciones gráficas del análisis y los diagnósticos del modelo.

modelo_final.txt: presenta el resumen del modelo ajustado.

pruebas_diagnosticas.txt: conserva los resultados de las pruebas de normalidad y homogeneidad de varianzas.

sessionInfo.txt: registra información del entorno y los paquetes utilizados para facilitar la reproducibilidad.

LRPD3.Rproj: permite abrir el proyecto desde RStudio.

8. Reproducibilidad del análisis

El análisis fue desarrollado mediante un script de R, con el objetivo de que los procedimientos puedan ejecutarse nuevamente y obtener los archivos de resultados correspondientes.

Para reproducir el trabajo se deben seguir estos pasos:

Descargar o clonar el repositorio de GitHub.

Abrir el archivo LRPD3.Rproj desde RStudio.

Verificar que la base de datos se encuentre dentro de la carpeta datos/.

Comprobar la instalación de los paquetes necesarios.

Abrir y ejecutar el archivo analisis.R desde el inicio.

Revisar las tablas y gráficos generados en la carpeta resultados/.

La organización del proyecto permite mantener una relación clara entre los datos de entrada, el código utilizado y los resultados obtenidos.

9. Limitaciones del análisis

Entre las principales limitaciones identificadas se encuentra la presencia de datos faltantes en algunas variables, situación que redujo el número de observaciones utilizadas en el modelo de regresión.

Asimismo, el modelo presentó un bajo coeficiente de determinación y no alcanzó significancia estadística global. Esto limita su capacidad para explicar la variabilidad de la glucosa mediante las variables seleccionadas.

También debe considerarse que el análisis se realizó con las variables disponibles en la base asignada y que podrían existir otros factores relacionados con la concentración de glucosa que no fueron incorporados al modelo.

Por otra parte, las pruebas de diagnóstico no garantizan por sí solas el cumplimiento absoluto de todos los supuestos. Por ello, los resultados deben interpretarse considerando tanto la evidencia estadística como las limitaciones del procedimiento.

10. Conclusiones

El análisis permitió describir las características de los 194 registros de la base de datos e identificar la presencia de valores faltantes en determinadas variables. Se elaboraron tablas descriptivas y gráficos que facilitaron la exploración de la información.

Mediante la regresión lineal múltiple se evaluó la asociación entre la glucosa, la circunferencia de cintura, la edad y el sexo, utilizando 172 observaciones completas. Sin embargo, el modelo presentó un R² de 0.006938 y un valor p global de 0.7595, por lo que no se encontró evidencia estadística suficiente de una asociación lineal conjunta significativa.

Las pruebas de Shapiro-Wilk y Breusch-Pagan no mostraron evidencia estadística suficiente de falta de normalidad ni de heterocedasticidad en los residuos. Además, la distancia de Cook permitió identificar observaciones que requieren revisión por su posible influencia.

Finalmente, la elaboración del repositorio en GitHub permitió organizar el código, los datos y los resultados, fortaleciendo la documentación y reproducibilidad del análisis estadístico.

11. Autoras y responsabilidad académica

Orozco Torres, Lesly Jakeline

Ramos Lliuya, Areli

Docente: Landeo Alafaro, Elmer Leonidas.

El trabajo se desarrolló con fines académicos, utilizando la base de datos proporcionada por el docente y documentando los procedimientos estadísticos realizados mediante R y RStudio.

Repositorio GitHub: https://github.com/Lesly-orozco/LRPD3.git
Proyecto: LRPD3 – Sistematización y Métodos Estadísticos.
