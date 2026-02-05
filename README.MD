Este proyecto implementa un entorno de desarrollo en C orientado a prácticas universitarias de la materia Modelos de Programación.
Utiliza Docker para garantizar un entorno reproducible, Makefile para la compilación del proyecto y una herramienta CLI personalizada que facilita tareas como build, run, debug y clean.
La estructura está pensada para escalar con múltiples archivos fuente y seguir buenas prácticas de desarrollo en C.

## Ejemplos de uso

### 1. Compilar el proyecto

Para compilar el proyecto utilizando el Makefile:

```sh
make
```

Opcionalmente, para recompilar desde cero:

```sh
make clean
make
```

### 2. Levantar el contenedor de Docker

Para construir la imagen de Docker por primera vez:

```sh
docker build -t mi-proyecto-c .
```

Para iniciar un contenedor interactivo con el entorno ya configurado:

```sh
docker run -it --rm -v "$(pwd)":/usr/src/app mi-proyecto-c
```

Esto montará tu proyecto local en el contenedor para un desarrollo más fluido.

### 3. Usar la herramienta CLI personalizada

Ejemplo de comandos:

```sh
./cli.sh build     # Compila el proyecto
./cli.sh run       # Ejecuta el binario generado
./cli.sh debug     # Inicia la depuración
./cli.sh clean     # Limpia los archivos generados de la compilación
```

Consulta la documentación específica de cada herramienta para más detalles.