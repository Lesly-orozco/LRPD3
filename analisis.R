# 1. Importar la base de datos
datos <- read.csv(
  "datos/s14_glucosa_circun.csv",
  stringsAsFactors = FALSE
)

# 2. Verificar dimensiones
dim(datos)

# 3. Revisar nombres de variables
names(datos)

# 4. Revisar estructura
str(datos)

# 5. Mostrar primeros registros
head(datos)

# 6. Identificar datos faltantes
colSums(is.na(datos))
# ==========================================
# 7. DIAGNOSTICO Y CALIDAD DE LOS DATOS
# ==========================================

# Porcentaje de datos faltantes
faltantes <- data.frame(
  Variable = names(datos),
  Cantidad = colSums(is.na(datos)),
  Porcentaje = round(
    colMeans(is.na(datos)) * 100, 2
  )
)

print(faltantes)

# Revisar registros duplicados
cat("Registros duplicados:",
    sum(duplicated(datos$id)), "\n")

# Revisar categorias de sexo
table(datos$sexo, useNA = "ifany")

# Revisar sindrome metabolico
table(datos$sindrom_metabolico, useNA = "ifany")

# Estadisticas descriptivas
estadisticas <- data.frame(
  Variable = c(
    "Edad",
    "Circunferencia de cintura",
    "IMC",
    "Acido urico",
    "Glucosa",
    "HDL",
    "Trigliceridos"
  ),
  Media = c(
    mean(datos$edad, na.rm = TRUE),
    mean(datos$circun_cintura, na.rm = TRUE),
    mean(datos$imc, na.rm = TRUE),
    mean(datos$acido_urico, na.rm = TRUE),
    mean(datos$glucosa, na.rm = TRUE),
    mean(datos$hdl, na.rm = TRUE),
    mean(datos$trigliceridos, na.rm = TRUE)
  ),
  Mediana = c(
    median(datos$edad, na.rm = TRUE),
    median(datos$circun_cintura, na.rm = TRUE),
    median(datos$imc, na.rm = TRUE),
    median(datos$acido_urico, na.rm = TRUE),
    median(datos$glucosa, na.rm = TRUE),
    median(datos$hdl, na.rm = TRUE),
    median(datos$trigliceridos, na.rm = TRUE)
  ),
  Desviacion = c(
    sd(datos$edad, na.rm = TRUE),
    sd(datos$circun_cintura, na.rm = TRUE),
    sd(datos$imc, na.rm = TRUE),
    sd(datos$acido_urico, na.rm = TRUE),
    sd(datos$glucosa, na.rm = TRUE),
    sd(datos$hdl, na.rm = TRUE),
    sd(datos$trigliceridos, na.rm = TRUE)
  )
)

estadisticas[, -1] <- round(estadisticas[, -1], 2)

print(estadisticas)
write.csv(
  faltantes,
  "resultados/tablas/datos_faltantes.csv",
  row.names = FALSE
)

write.csv(
  estadisticas,
  "resultados/tablas/estadisticas_descriptivas.csv",
  row.names = FALSE
)
list.files("resultados/tablas")
# ==========================================
# 8. ANALISIS GRAFICO
# ==========================================

# Histograma de glucosa
png("resultados/graficos/histograma_glucosa.png",
    width = 1000, height = 700)

hist(
  datos$glucosa,
  main = "Distribucion de glucosa",
  xlab = "Glucosa",
  ylab = "Frecuencia",
  col = "lightblue",
  border = "white"
)

dev.off()


# Grafico de dispersion: cintura y glucosa
png("resultados/graficos/cintura_glucosa.png",
    width = 1000, height = 700)

plot(
  datos$circun_cintura,
  datos$glucosa,
  main = "Circunferencia de cintura y glucosa",
  xlab = "Circunferencia de cintura",
  ylab = "Glucosa",
  pch = 19
)

dev.off()


# Grafico de dispersion: edad y glucosa
png("resultados/graficos/edad_glucosa.png",
    width = 1000, height = 700)

plot(
  datos$edad,
  datos$glucosa,
  main = "Edad y glucosa",
  xlab = "Edad",
  ylab = "Glucosa",
  pch = 19
)

dev.off()


# Comprobar los graficos guardados
list.files("resultados/graficos")
# ==========================================
# 9. MODELO DE REGRESION LINEAL MULTIPLE
# ==========================================

# Seleccionar las variables del estudio
variables_modelo <- datos[, c(
  "glucosa",
  "circun_cintura",
  "edad",
  "sexo"
)]

# Conservar registros completos
datos_modelo <- na.omit(variables_modelo)
# ==========================================
# 10. DIAGNOSTICO DEL MODELO
# ==========================================

# Guardar los cuatro graficos diagnosticos
png(
  "resultados/graficos/diagnostico_modelo.png",
  width = 1200,
  height = 1000
)

par(mfrow = c(2, 2))
plot(modelo)
dev.off()

# Prueba de normalidad de los residuos
shapiro.test(residuals(modelo))

# Revisar observaciones influyentes
cooks <- cooks.distance(modelo)

# Identificar posibles observaciones influyentes
which(cooks > 4 / nrow(datos_modelo))

# Valor maximo de distancia de Cook
max(cooks)
# Convertir sexo en variable categorica
datos_modelo$sexo <- factor(datos_modelo$sexo)

# Revisar cantidad de participantes
cat("Participantes incluidos:",
    nrow(datos_modelo), "\n")

# Revisar categorias de sexo
table(datos_modelo$sexo)

# Ajustar el modelo
modelo <- lm(
  glucosa ~ circun_cintura + edad + sexo,
  data = datos_modelo
)

# Mostrar resultados
summary(modelo)

# Calcular intervalos de confianza
confint(modelo)
# Prueba de normalidad
shapiro.test(residuals(modelo))

# Mostrar los cuatro gráficos diagnósticos
par(mfrow = c(2, 2))
plot(modelo)
# =========================================
install.packages("lmtest")
library(lmtest)

# Prueba de Breusch-Pagan
bptest
# ==========================================
# 11. GUARDAR LOS RESULTADOS DEL MODELO
# ==========================================

# Crear tabla de coeficientes
tabla_modelo <- as.data.frame(
  coef(summary(modelo))
)

# Incorporar intervalos de confianza
intervalos <- confint(modelo)

tabla_modelo$Variable <- rownames(tabla_modelo)
tabla_modelo$IC_inferior <- intervalos[, 1]
tabla_modelo$IC_superior <- intervalos[, 2]

# Organizar las columnas
tabla_modelo <- tabla_modelo[, c(
  "Variable",
  "Estimate",
  "Std. Error",
  "t value",
  "Pr(>|t|)",
  "IC_inferior",
  "IC_superior"
)]

rownames(tabla_modelo) <- NULL

# Mostrar la tabla
print(tabla_modelo)
# Guardar tabla de coeficientes
write.csv(
  tabla_modelo,
  "resultados/tablas/coeficientes_modelo.csv",
  row.names = FALSE
)

# Guardar resumen del modelo
capture.output(
  summary(modelo),
  file = "resultados/modelo_final.txt"
)

# Guardar informacion de la sesion
capture.output(
  sessionInfo(),
  file = "resultados/sessionInfo.txt"
)

# Comprobar archivos
list.files("resultados")
list.files("resultados/tablas")
# ==========================================
# 12. GUARDAR PRUEBAS DE DIAGNOSTICO
# ==========================================

# Prueba de normalidad
prueba_normalidad <- shapiro.test(residuals(modelo))

# Prueba de homogeneidad de varianzas
prueba_bp <- lmtest::bptest(modelo)

# Guardar resultados
capture.output(
  prueba_normalidad,
  prueba_bp,
  file = "resultados/pruebas_diagnosticas.txt"
)

# Comprobar archivos
list.files("resultados")