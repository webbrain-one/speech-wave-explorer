

# Explorador de Ondas de Voz

![Python](https://img.shields.io/badge/Python-3.11%2B-blue?logo=python&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)
![Status](https://img.shields.io/badge/status-portfolio%20project-lightgrey)

Una pequeña herramienta interactiva de línea de comandos para explorar grabaciones de voz. Carga archivos `.wav`, recorta automáticamente los silencios al inicio y al final de cada clip, detecta la palabra hablada en su interior y traza la señal como forma de onda, histograma de magnitud o espectrograma. Una o varias grabaciones pueden trazarse juntas para su comparación.

## Características

- 🎙️ Carga archivos `.wav` de 16 bits, en mono o estéreo (el estéreo se mezcla automáticamente a mono).
- ✂️ Detección automática de extremos del habla que recorta el silencio inicial y final.
- 📈 Tres tipos de gráfico: forma de onda (con los límites del habla marcados), histograma de magnitud y espectrograma.
- 🪟 Función de ventana seleccionable (Hamming / Hanning / ninguna) y tamaño de ventana.
- 🆚 Superposición de múltiples grabaciones en un solo gráfico para compararlas lado a lado.
- 🎧 Sintetiza tonos de prueba armónicos aleatorios con el comando `gen`.
- 💬 REPL interactivo amigable con mensajes de error útiles.

## Cómo Funciona

- **Detección de extremos** estima un nivel de ruido desde los primeros 100 ms del clip y luego marca cada ventana corta cuya amplitud absoluta media supere ese umbral como habla. Las brechas y picos breves se suavizan antes de dibujar los límites del habla.
- **Análisis de frecuencia** utiliza una Transformada Discreta de Fourier (FFT de NumPy por detrás) con una ventana Hamming/Hanning opcional, mientras que el espectrograma se construye con `signal.spectrogram` de SciPy.

## Instalación y Ejecución

Este es un programa de Python para línea de comandos. Python 3 es necesario para ejecutarlo. También es posible ejecutar este programa a través del Dockerfile proporcionado (mediante el Makefile); sin embargo, deberás modificar el Makefile para incluir un puerto de visualización para Docker y poder ver los gráficos de Pyplot. Se recomienda ejecutar este programa directamente en tu computadora sin usar Docker.

### Instalación en Computadora Local

Para ejecutar este programa en tu computadora local, ejecuta el siguiente comando de Git:

```
git clone https://github.com/andrejanesic/speech-wave-explorer.git
```

Esto clonará el repositorio en tu computadora local.

Este programa requiere Python, por lo que si no está instalado en tu computadora, puedes descargarlo desde el [sitio web de Python.org.](https://www.python.org/downloads/)

A continuación, instala las bibliotecas requeridas (idealmente dentro de un entorno virtual):

```
python -m venv .venv
source .venv/bin/activate        # on Windows: .venv\Scripts\activate
pip install -r requirements.txt
```

¡Ya está listo para usar!

## Especificación de la Tarea

Este programa fue desarrollado como una asignación individual para la clase de [[5025] Reconocimiento de Voz](https://raf.edu.rs/en/component/content/article/192-english/subjects/3359-speech-recognition), cohorte 2022/23, en la [Facultad de Computación, Universidad Union, Belgrado.](https://rs.linkedin.com/school/racunarski-fakultet/)

### Descripción de la Tarea

Desarrollar una herramienta para graficar el espectro de frecuencia de grabaciones de palabras. Se permite el uso de un algoritmo DFT existente.

### Entrada

La entrada consta de 5 archivos de ondas de sonido. Los archivos deben ser `.wav` sin procesar/no editados.

Cada registro debe contener una sola palabra hablada. Puede haber silencio de duración arbitraria antes y después de la palabra hablada. Las partes silenciosas del registro deben recortarse programáticamente antes de procesar el sonido.

Tras eliminar el silencio, la onda de sonido debe procesarse algorítmicamente.

El programa debe permitir la selección y el procesamiento de **dos** señales de sonido, con el fin de permitir la graficación comparativa.

### Aviso

El sistema debe mostrar un mensaje de error en caso de que no se reconozca habla.

### Salida

El programa debe mostrar el espectro de frecuencia de las ondas de 4 formas diferentes:

1. Graficar toda la señal del archivo `.wav` elegido, con las marcas de tiempo del inicio y el final del habla indicadas en el gráfico. El eje horizontal debe ser el tiempo, y el eje vertical los valores de la onda de sonido. Las marcas de tiempo al inicio y al final deben estar visiblemente marcadas con dos líneas verticales rojas. En caso de que no se reconozca habla, dichas líneas deben omitirse.
2. Graficar toda la señal de dos ondas de sonido, como se describe en el punto 1. Los indicadores de marca de tiempo del habla deben tener colores distintos para cada archivo.
3. Graficar el espectro de frecuencia para una ventana de tiempo seleccionada en forma de histograma. El eje horizontal debe representar la frecuencia, y el eje vertical la magnitud. La frecuencia debe mostrarse en `Hz` y la magnitud debe escalarse al rango de `0-100`.
4. Graficar el espectro de frecuencia de dos ondas de sonido en forma de espectrograma. El diagrama debe mostrar el tiempo en el eje horizontal, la frecuencia en el eje vertical, con los puntos representando el valor de la magnitud. Ambos ejes deben estar etiquetados, con un número fijo de líneas de cuadrícula auxiliares distribuidas equitativamente. Las marcas de tiempo de inicio y fin de las palabras habladas deben mostrarse claramente como en el punto 1. Muestra una leyenda de los colores que representan la magnitud.

### Parámetros

El programa debe parametrizarse mediante:

1. Uno o dos archivos `.wav` para el análisis, elegidos por el usuario.
2. Selección por el usuario de la función de ventana (Hamming, Hanning o ninguna).
3. Tamaño de la ventana DFT.
4. Selección del tipo de gráfico del espectro de frecuencia y selección de la onda de sonido a graficar (o ambas en caso de los puntos 2 y 4 de Salida).

## Cómo Usarlo

Ejecuta el programa mediante el siguiente comando en tu terminal:

```
python main.py
```

![Greeting screen](./res/greeting.png)

### Carga de Ondas de Sonido

Para analizar una onda de sonido, deberás cargarla.

El programa cargará automáticamente todas las ondas de sonido en formato `.wav` desde la carpeta `input`.

Para cargar tus propias ondas de sonido, copia el archivo que deseas cargar en la carpeta `input` del programa y luego ingresa:

```
> load <filename>
```

Puedes omitir la extensión ".wav" del nombre del archivo. _(Todos los archivos de `input` se cargarán automáticamente al iniciar el programa, por lo que no necesitas cargarlos nuevamente.)_

Para ver qué ondas de sonido están cargadas, escribe:

```
> list
```

Verás una lista de todas las ondas de sonido con las que puedes trabajar, y recibirás información sobre si han sido limpiadas de ruido o no.

![List command example](./res/list.png)

### Análisis/Graficación de Ondas

A continuación, puedes graficar una o más ondas de sonido con un simple gráfico de amplitud-tiempo ingresando el siguiente comando:

```
> plot male-alpha male-bravo
```

![Waveform plot example](./res/waveform.png)

El gráfico incluirá líneas verticales al inicio y al final del habla detectado para todas las ondas de sonido especificadas.

_**NOTA:** omitir los nombres de las ondas de sonido a graficar trazará **todas** las ondas cargadas, ¡lo cual podría tardar un rato!_

#### Eliminación de Ruido

A continuación, es posible que desees limpiar las partes no vocales (ruido) de una onda de sonido dada. Para hacerlo, ejecuta:

```
> cut male-bravo
```

Grafiquemos la onda de sonido `male-bravo` para ver su forma de onda ahora:

![Example waveform plot of a cleaned signal](./res/waveform-cut.png)

El ruido ha sido eliminado de la señal.

Ahora podemos graficar una señal como histograma o espectrograma. Para hacerlo, especifica el tipo de gráfico con el parámetro `-t <waveform|spectrogram|histogram>`. También puedes especificar la función de ventana usando `-f <none|hamming|hanning>`, y un ancho de ventana usando `-w <width in ms>`. Veamos algunos ejemplos:

```
> plot male-bravo -t histogram -w 150
```

![Histogram example](./res/histogram.png)

```
> plot male-bravo -t spectrogram -w 100 -f hamming
```

![Spectrogram example](./res/spectrogram.png)

_**NOTA:** Aunque el gráfico de histograma puede aceptar múltiples ondas de sonido, los espectrogramas actualmente solo soportan graficar una onda de sonido a la vez._

### Generación

El programa también puede generar una onda de sonido arbitraria con el comando `gen`. Esto creará un nuevo sonido en la carpeta `output`. Por ejemplo:

```
gen sample 10 2000
```

Este comando generará una onda de sonido llamada `sample.wav` en la carpeta `output`, compuesta por 10 armónicos elementales, y con una duración total de señal de 2,000 ms (2 s). Los armónicos se generan de forma aleatoria. Así es como podría verse el sonido:

![Generated sound example](./res/output.png)

## Licencia

Publicado bajo la [Licencia MIT](./LICENSE).
