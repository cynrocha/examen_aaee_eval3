# Paso 1: Usar una imagen de Java para ejecutar la aplicación
# (Se recomienda la versión 17 o 21 según tu proyecto)
FROM eclipse-temurin:17-jdk-alpine

# Paso 2: Crear un directorio para la aplicación
WORKDIR /app

# Paso 3: Copiar el archivo .jar generado por Maven al contenedor
# Nota: Asegúrate de que el nombre coincida con el generado en la carpeta /target
COPY target/*.jar app.jar

# Paso 4: Exponer el puerto que usa Spring Boot (8080 por defecto)
EXPOSE 8080

# Paso 5: Comando para ejecutar la aplicación
ENTRYPOINT ["java", "-jar", "app.jar"]
