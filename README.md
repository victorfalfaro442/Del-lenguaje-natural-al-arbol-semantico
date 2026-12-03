# 🧠 Detector de Proposiciones y Árboles Semánticos

<p align="center">
  <img src="https://img.shields.io/badge/Python-3.10%2B-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python">
  <img src="https://img.shields.io/badge/Interfaz-Tkinter-orange?style=for-the-badge" alt="Tkinter">
  <img src="https://img.shields.io/badge/Lógica-Proposicional-8A2BE2?style=for-the-badge" alt="Lógica proposicional">
  <img src="https://img.shields.io/badge/Sistemas-Expertos-2EA44F?style=for-the-badge" alt="Sistemas expertos">
  <img src="https://img.shields.io/badge/Proyecto-Académico-blue?style=for-the-badge" alt="Proyecto académico">
</p>

<p align="center">
  <a href="https://github.com/victorfalfaro442/Del-lenguaje-natural-al-arbol-semantico">
    <img src="https://img.shields.io/badge/GitHub-Repositorio-181717?style=for-the-badge&logo=github" alt="GitHub">
  </a>
</p>

## 📌 Descripción general

Este repositorio contiene el desarrollo de un proyecto académico orientado al estudio de la **lógica proposicional y los sistemas expertos**, mediante una aplicación de escritorio desarrollada en Python.

El proyecto permite interpretar oraciones escritas en lenguaje natural, identificar proposiciones y relaciones lógicas, construir bases de conocimientos y representar gráficamente árboles semánticos para explorar diferentes mundos posibles.

A lo largo de las entregas académicas, el sistema ha evolucionado desde un parser de proposiciones y un motor de árboles semánticos hasta incorporar mecanismos de inferencia propios de los sistemas expertos, mediante encadenamiento hacia adelante y hacia atrás, así como una interfaz de reconocimiento y síntesis de voz.

El repositorio está organizado para que cada entrega pueda consultarse de manera independiente, conservando el trabajo desarrollado en el segundo parcial y agregando las nuevas funcionalidades correspondientes al tercer parcial.

---

# 📂 Organización del repositorio

El repositorio se encuentra dividido en dos carpetas principales, correspondientes a las entregas del segundo y tercer parcial.

```text
Del-lenguaje-natural-al-arbol-semantico/
│
├── README.md
│
├── Detector_De_Lenguaje/
│   └── Archivos correspondientes al SEGUNDO PARCIAL
│
└── 3er-parcial/
    │
    ├── extractor_reglas_3er_parcial.py
    ├── requirements.txt
    └── README.md
```

### 📁 Segundo parcial — `Detector_De_Lenguaje/`

En esta carpeta se encuentra el desarrollo original de la segunda entrega.

Su objetivo principal es identificar proposiciones y relaciones lógicas a partir de oraciones en lenguaje natural, construir una base de conocimientos y generar árboles semánticos que permitan determinar las interpretaciones posibles de las premisas.

**Funcionalidades desarrolladas:**

- Identificación y numeración de proposiciones.
- Extracción de relaciones y conectores lógicos.
- Construcción de árboles semánticos ramificados.
- Detección de contradicciones.
- Identificación de ramas abiertas y cerradas.
- Enumeración de mundos posibles.
- Representación gráfica e interactiva del árbol.
- Almacenamiento de la base de conocimientos mediante JSON.

➡️ **[Consultar carpeta del segundo parcial](./Detector_De_Lenguaje/)**

### 📁 Tercer parcial — `3er-parcial/`

Esta carpeta contiene exclusivamente los archivos correspondientes a las modificaciones y funcionalidades nuevas de la tercera entrega.

Se incorpora una versión ampliada del sistema que conserva las capacidades fundamentales del proyecto anterior y agrega un motor de inferencia para sistemas expertos, así como una interfaz de voz.

**Nuevas funcionalidades desarrolladas:**

- Encadenamiento hacia adelante.
- Encadenamiento hacia atrás.
- Demostración de metas mediante reglas y submetas.
- Registro del orden de disparo de las reglas.
- Reconocimiento de voz mediante micrófono.
- Generación de respuestas habladas.
- Manejo de hechos y conclusiones positivas y negativas.

➡️ **[Consultar carpeta del tercer parcial](./3er-parcial/)**

> 💡 La carpeta del segundo parcial se conserva como la entrega original. La carpeta del tercer parcial contiene los archivos de la nueva entrega y no requiere duplicar la carpeta anterior en el repositorio.

---

# 📚 SEGUNDO PARCIAL — Parser y árbol semántico

## 📌 Descripción

La segunda entrega consiste en una aplicación de escritorio desarrollada en Python para la identificación de proposiciones y relaciones lógicas a partir de oraciones escritas en lenguaje natural.

El sistema construye una base de conocimientos, identifica conectores lógicos y representa gráficamente un **árbol semántico o tableau semántico**, mediante el cual se exploran diferentes mundos posibles, se detectan contradicciones y se identifican las ramas que permanecen abiertas.

El objetivo es facilitar el estudio de la lógica proposicional y comprender cómo las premisas restringen las interpretaciones posibles.

## ✨ Características principales

- 📝 **Entrada de oraciones:** permite introducir proposiciones y reglas mediante texto.
- 🔎 **Identificación de proposiciones:** asigna identificadores como `x[1]`, `x[2]` y `x[3]`.
- 🔗 **Extracción de relaciones lógicas:** representa los conectores reconocidos mediante símbolos lógicos.
- 🌳 **Árbol semántico ramificado:** desarrolla las alternativas correspondientes a cada conector.
- ❌ **Detección de contradicciones:** cierra las ramas que contienen una proposición y su negación.
- ✅ **Identificación de mundos válidos:** muestra las ramas abiertas y sus asignaciones de valores de verdad.
- 📊 **Visualización gráfica interactiva:** genera una representación jerárquica del árbol.
- 💾 **Almacenamiento de datos:** guarda las proposiciones, reglas y premisas en un archivo JSON.
- 🧹 **Limpieza de la base de conocimientos:** permite reiniciar los datos desde la interfaz.

## 🔗 Conectores lógicos implementados

| Conector | Símbolo | Ejemplo |
|---|:---:|---|
| Conjunción | `∧` | Tengo fiebre y tengo tos |
| Disyunción | `∨` | Llueve o hace frío |
| Negación | `¬` | No tengo fiebre |
| Implicación | `→` | Si llueve entonces llevo paraguas |
| Bicondicional | `↔` | Tengo fiebre si y solo si tengo temperatura alta |
| Disyunción exclusiva | `⊕` | O bien llueve o bien graniza |

También se reconoce la expresión «ni A ni B», equivalente a la conjunción de las negaciones de ambas proposiciones.

### 🚦 Interpretación de las ramas

- 🟢 **Rama abierta:** no se ha encontrado una contradicción; representa una interpretación compatible con las fórmulas desarrolladas.
- 🔴 **Rama cerrada:** contiene una contradicción y no puede representar un mundo válido.
- 🌎 **Mundo posible:** asignación de valores de verdad compatible con las premisas y las reglas de la base de conocimientos.

Si todas las ramas se cierran, la base de conocimientos es inconsistente bajo las premisas consideradas verdaderas.

## 🖱️ Interacción con el árbol gráfico

La representación gráfica incorpora controles para facilitar el análisis de árboles con numerosos nodos.

- **Mover nodos:** permite arrastrar individualmente los nodos con el mouse.
- **Desplazamiento:** permite mover el área de visualización arrastrando el fondo.
- **Zoom:** permite acercar y alejar la gráfica mediante la rueda del mouse.
- **Selección:** permite seleccionar nodos para consultar su contenido.
- **Restauración:** permite recuperar la distribución original presionando la tecla `R`.
- **Deselección:** permite quitar la selección mediante la tecla `Esc`.

---

# 🚀 TERCER PARCIAL — Motor de inferencia e interfaz de voz

## 📌 Descripción

La tercera entrega amplía el sistema mediante la implementación de mecanismos de inferencia utilizados en los sistemas expertos.

A diferencia de la segunda entrega, cuyo enfoque principal era la interpretación de fórmulas lógicas y la construcción de árboles semánticos, esta versión incorpora un motor de producción capaz de utilizar hechos y reglas para obtener nuevas conclusiones.

También se incorpora una interfaz de voz que permite introducir información mediante un micrófono y recibir respuestas habladas.

## ✨ Nuevas funcionalidades

### 1. 🔄 Encadenamiento hacia adelante (Forward Chaining)

Permite obtener nuevas conclusiones partiendo de los hechos registrados en la base de conocimientos.

El motor analiza las reglas de producción y determina cuáles pueden ejecutarse a partir de los hechos disponibles.

Cuando el antecedente de una regla se cumple, esta se dispara y agrega su consecuente a la memoria de trabajo.

**Características:**

- Identificación de hechos iniciales.
- Detección de reglas de producción.
- Evaluación de antecedentes.
- Ejecución sucesiva de reglas.
- Incorporación de nuevas conclusiones.
- Registro del orden en que se dispara cada regla.
- Detección de contradicciones.
- Presentación de la memoria de trabajo final.

**Ejemplo:**

Base de conocimientos:

```text
Hechos:

Es lunes.
Tengo tiempo.

Reglas:

Si es lunes y tengo tiempo entonces voy a trabajar.

Si voy a trabajar entonces gano dinero.
```

Resultado esperado:

```text
ENCADENAMIENTO HACIA ADELANTE

1. R3 se dispara porque:
   es lunes y tengo tiempo = V
   → voy a trabajar = V

2. R4 se dispara porque:
   voy a trabajar = V
   → gano dinero = V

Conclusiones:

- Voy a trabajar = VERDADERO
- Gano dinero = VERDADERO
```

De esta manera, el sistema puede obtener conclusiones que no se encontraban explícitamente registradas como hechos iniciales.

### 2. 🎯 Encadenamiento hacia atrás (Backward Chaining)

Permite determinar si una proposición solicitada por el usuario puede demostrarse a partir de los hechos y reglas existentes.

A diferencia del encadenamiento hacia adelante, este mecanismo comienza con una meta y busca las reglas que permiten justificarla.

Para demostrar una meta, el motor identifica las condiciones necesarias y las convierte en submetas, verificando si pueden satisfacerse mediante hechos conocidos o nuevas reglas.

**Características:**

- Introducción de metas por parte del usuario.
- Búsqueda de reglas que permiten justificar una conclusión.
- Generación de submetas.
- Análisis de dependencias entre reglas.
- Seguimiento de la cadena de demostración.
- Detección de ciclos para evitar recursiones infinitas.
- Identificación de metas demostradas y no demostradas.

**Ejemplo:**

Base de conocimientos:

```text
Hechos:

Es lunes.
Tengo tiempo.

Reglas:

Si es lunes y tengo tiempo entonces voy a trabajar.

Si voy a trabajar entonces gano dinero.
```

Meta solicitada:

```text
¿Gano dinero?
```

Cadena de demostración:

```text
META: Gano dinero.

Para demostrarla se utiliza la regla:

R4:
Si voy a trabajar entonces gano dinero.

Submeta:
¿Voy a trabajar?

Para demostrarla se utiliza:

R3:
Si es lunes y tengo tiempo entonces voy a trabajar.

Submetas:
- ¿Es lunes? = V
- ¿Tengo tiempo? = V

Ambas condiciones se cumplen.

RESULTADO:
META DEMOSTRADA.
```

Si ninguna combinación de hechos y reglas permite justificar la meta, el sistema informa que no pudo demostrarse.

### 3. 🎙️ Interfaz de voz

Se incorpora una interfaz que permite interactuar con el sistema experto mediante reconocimiento de voz y síntesis de voz.

El usuario puede dictar hechos, reglas y preguntas utilizando un micrófono, evitando tener que escribir manualmente cada oración.

**Tecnologías utilizadas:**

| Biblioteca | Función |
|---|---|
| SpeechRecognition | Reconocimiento de voz y conversión de audio a texto |
| PyAudio | Captura de audio mediante el micrófono |
| pyttsx3 | Conversión de texto a voz |

**Características:**

- 🎤 Captura de audio mediante micrófono.
- 📝 Conversión de voz a texto.
- 🧠 Procesamiento de las oraciones reconocidas.
- 🔄 Ejecución de encadenamientos mediante comandos de voz.
- 🎯 Introducción de metas mediante preguntas habladas.
- 🔊 Generación de respuestas mediante voz.

El reconocimiento de voz se configura en español de México (`es-MX`).

**Ejemplos de comandos:**

| Comando de voz | Acción |
|---|---|
| Es lunes | Agrega un hecho |
| Tengo tiempo | Agrega un hecho |
| Si es lunes entonces voy a trabajar | Agrega una regla |
| Encadenamiento hacia adelante | Ejecuta el motor de inferencia |
| Meta voy a trabajar | Solicita demostrar una meta |

### 🖥️ Procedimiento de uso de las nuevas funcionalidades

Una vez iniciada la aplicación del tercer parcial, se pueden utilizar los siguientes mecanismos desde la interfaz gráfica.

#### 🔄 A. Ejecución del encadenamiento hacia adelante

1. Introducir un hecho en el campo de entrada de oraciones.
2. Presionar el botón **Procesar**.
3. Repetir el procedimiento para agregar todos los hechos iniciales.
4. Introducir las reglas de producción utilizando expresiones condicionales como «Si A entonces B».
5. Una vez construida la base de conocimientos, presionar **Encadenamiento hacia adelante**.
6. El sistema evaluará los antecedentes de las reglas y ejecutará aquellas que puedan dispararse.
7. Se mostrará un reporte con el orden de ejecución, las conclusiones obtenidas y la memoria de trabajo final.

#### 🎯 B. Ejecución del encadenamiento hacia atrás

1. Construir una base de conocimientos introduciendo los hechos y las reglas de producción.
2. Localizar el campo identificado como **Meta** en la interfaz.
3. Escribir la proposición que se desea demostrar.
4. Presionar el botón **Demostrar meta**.
5. El sistema buscará las reglas que permitan justificar la meta solicitada.
6. Se mostrarán las reglas utilizadas, las submetas generadas y el resultado de la demostración.

El resultado puede ser:

- ✅ **Meta demostrada:** existe una cadena de hechos y reglas que permite justificar la proposición.
- ❌ **Meta no demostrada:** no se encontró una cadena suficiente para justificarla.

#### 🎙️ C. Utilización de la interfaz de voz

1. Verificar que el micrófono esté conectado y habilitado en Windows.
2. Presionar el botón **Dictar / preguntar**.
3. Esperar la calibración del micrófono y comenzar a hablar.
4. El sistema capturará el audio y lo convertirá a texto mediante reconocimiento de voz.
5. La frase reconocida se procesará automáticamente de acuerdo con el tipo de entrada.

**Ejemplos de interacción:**

| Expresión dictada | Acción del sistema |
|---|---|
| «Es lunes» | Agrega un hecho a la base de conocimientos. |
| «Tengo tiempo» | Agrega otro hecho. |
| «Si es lunes entonces voy a trabajar» | Registra una regla de producción. |
| «Encadenamiento hacia adelante» | Ejecuta el mecanismo de inferencia hacia adelante. |
| «Meta voy a trabajar» | Solicita demostrar la meta indicada. |
| «¿Voy a trabajar?» | Interpreta la pregunta como una meta. |

Una vez procesada la información, el sistema proporciona una respuesta escrita y, cuando corresponde, una respuesta hablada mediante síntesis de voz.

> ⚠️ El reconocimiento de voz mediante Google requiere conexión a Internet. La síntesis de voz mediante `pyttsx3` funciona localmente, sin necesidad de conexión.

### 4. 🔗 Integración de los mecanismos de inferencia

Los dos mecanismos de encadenamiento utilizan la misma base de conocimientos de la aplicación.

El encadenamiento hacia adelante permite obtener conclusiones a partir de los hechos iniciales, mientras que el encadenamiento hacia atrás permite consultar si una conclusión particular puede justificarse.

Además, el motor contempla hechos y conclusiones negativas, y reconoce las expresiones bicondicionales como relaciones que pueden utilizarse en ambas direcciones.

### 5. 🌳 Conservación del árbol semántico

La tercera entrega conserva la funcionalidad de graficación del segundo parcial.

Se mantiene la generación del árbol semántico, la exploración de mundos posibles y la identificación de ramas abiertas y cerradas.

También se conserva la interacción gráfica mediante el mouse:

- Movimiento individual de nodos.
- Desplazamiento del área de visualización.
- Zoom.
- Selección de nodos.
- Restauración de posiciones.

De esta manera, las nuevas funciones de inferencia y voz se incorporan sin eliminar las herramientas de análisis lógico desarrolladas anteriormente.

---

# 📊 Comparación entre las entregas

| Funcionalidad | Segundo parcial | Tercer parcial |
|---|:---:|:---:|
| Parser de lenguaje natural | ✅ | ✅ |
| Identificación de proposiciones `x[n]` | ✅ | ✅ |
| Extracción de reglas lógicas | ✅ | ✅ |
| Conectores lógicos | ✅ | ✅ |
| Base de conocimientos | ✅ | ✅ |
| Persistencia mediante JSON | ✅ | ✅ |
| Árbol semántico | ✅ | ✅ |
| Detección de contradicciones | ✅ | ✅ |
| Enumeración de mundos posibles | ✅ | ✅ |
| Gráfica interactiva | ✅ | ✅ |
| Encadenamiento hacia adelante | — | ✅ |
| Encadenamiento hacia atrás | — | ✅ |
| Demostración de metas y submetas | — | ✅ |
| Registro del orden de disparo | — | ✅ |
| Reconocimiento de voz | — | ✅ |
| Respuestas habladas | — | ✅ |

**Resumen de la evolución:**

- **Segundo parcial:** interpretación de lenguaje natural, lógica proposicional y construcción de árboles semánticos.
- **Tercer parcial:** incorporación de mecanismos de inferencia para sistemas expertos e interacción mediante voz, conservando las funcionalidades anteriores.

---

# 🛠️ Tecnologías utilizadas

| Tecnología | Función |
|---|---|
| 🐍 Python | Lenguaje de programación |
| 🖥️ Tkinter | Interfaz gráfica de escritorio |
| 📈 Matplotlib | Representación gráfica del árbol semántico |
| 💾 JSON | Persistencia de la base de conocimientos |
| 🎙️ SpeechRecognition | Reconocimiento de voz |
| 🎧 PyAudio | Captura de audio |
| 🔊 pyttsx3 | Síntesis de voz |

## 📦 Instalación y ejecución

### Requisitos

- Python 3.10 o posterior.
- Windows, Linux o macOS.
- Micrófono para utilizar la interfaz de voz.
- Conexión a Internet para el reconocimiento de voz configurado mediante Google.

Se recomienda utilizar Python 3.13 para ejecutar la versión correspondiente al tercer parcial.

### 1. Clonar el repositorio

```bash
git clone https://github.com/victorfalfaro442/Del-lenguaje-natural-al-arbol-semantico.git
```

### 2. Entrar al directorio

```bash
cd Del-lenguaje-natural-al-arbol-semantico
```

### 3. Instalar las dependencias del tercer parcial

Desde la raíz del repositorio:

```bash
python -m pip install -r 3er-parcial/requirements.txt
```

En Windows, si tienes varias versiones de Python instaladas, asegúrate de utilizar el intérprete correcto.

### 4. Ejecutar el tercer parcial

```bash
python 3er-parcial/extractor_reglas_3er_parcial.py
```

También es posible abrir el archivo desde IDLE o Visual Studio Code utilizando el intérprete de Python correspondiente.

### 5. Ejecutar las autopruebas

Para comprobar el funcionamiento del parser, el árbol semántico y los mecanismos de encadenamiento:

```bash
python 3er-parcial/extractor_reglas_3er_parcial.py --test
```

Las autopruebas incluyen:

- Verificación del parser y sus conectores lógicos.
- Comparación del árbol semántico con tablas de verdad.
- Pruebas de bases de conocimientos aleatorias.
- Verificación del encadenamiento hacia adelante.
- Verificación del orden de disparo de reglas.
- Demostración de metas mediante encadenamiento hacia atrás.
- Comprobación de conclusiones negativas.

> 💡 Para consultar o ejecutar el proyecto del segundo parcial, accede directamente a la carpeta `Detector_De_Lenguaje/` y utiliza el archivo principal de esa entrega.

---

# ⚠️ Consideraciones y limitaciones

- El reconocimiento de oraciones utiliza patrones y separadores definidos en el parser; no constituye un analizador completo de lenguaje natural.
- Las proposiciones deben escribirse de forma consistente. Por ejemplo, `tengo tos` y `tos` se interpretan como proposiciones diferentes.
- Las premisas introducidas se consideran verdaderas al construir el tableau semántico.
- La cantidad de mundos posibles puede crecer exponencialmente con el número de proposiciones atómicas.
- El encadenamiento hacia adelante dispara las reglas cuyos antecedentes pueden confirmarse con la información disponible.
- El encadenamiento hacia atrás busca justificar una meta mediante hechos y reglas de la base de conocimientos.
- El reconocimiento de voz depende de la disponibilidad del micrófono, de la conexión a Internet y del servicio de reconocimiento configurado.
- La calidad de la interpretación depende de la claridad de las oraciones dictadas o escritas.

---

# 👨‍💻 Autor

**Víctor Flores**

Proyecto académico orientado al estudio de la lógica proposicional, árboles semánticos y sistemas expertos.

---

<p align="center">
  🧠 <strong>Del lenguaje natural al árbol semántico</strong>
  <br>
  <em>De la representación lógica al razonamiento mediante sistemas expertos.</em>
</p>
---
