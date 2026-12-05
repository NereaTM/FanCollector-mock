# FanCollector · Mock API

Servidor WireMock para simular la API de FanCollector y probar peticiones sin depender del backend real.

## Tecnologías utilizadas

![WireMock](https://img.shields.io/badge/WireMock-48C9B0?style=for-the-badge)
![JSON](https://img.shields.io/badge/JSON-000000?style=for-the-badge&logo=json&logoColor=white)
![Postman](https://img.shields.io/badge/Postman-FF6C37?style=for-the-badge&logo=postman&logoColor=white)
![Newman](https://img.shields.io/badge/Newman-FF6C37?style=for-the-badge&logo=postman&logoColor=white)

## Funcionalidades

- Simulación de operaciones GET, POST, PUT, PATCH y DELETE.
- Recursos de usuarios, colecciones, ítems y sus relaciones.
- Respuestas de éxito y escenarios de error 400 y 404.
- Colección de Postman y entorno para ejecutar peticiones.

Las rutas y condiciones se definen en `mappings/` y las respuestas JSON en `__files/`. Los datos son simulados: las operaciones no modifican una base de datos.

## Ejecución

Requiere Java 8 o superior.

```bash
git clone https://github.com/NereaTM/FanCollector-mock.git
cd FanCollector-mock
java -jar wiremock-jre8-standalone-2.35.0.jar --port 8089 --global-response-templating
```

API disponible en `http://localhost:8089`.

Para probarla, importa los archivos de `postman/` en Postman. También puedes ejecutar la colección con Newman instalado:

```bash
newman run postman/Wiremock.postman_collection.json -e postman/Wiremock.variables_postman.json
```
