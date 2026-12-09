# Fuentes Digitales Oficiales del Derecho Chileno y Jerarquía Normativa

Este documento recopila la arquitectura técnica de las fuentes oficiales de legislación chilena (Biblioteca del Congreso Nacional / Ley Chile), la jerarquía normativa del ordenamiento jurídico chileno, el marco de dominio público y datos abiertos, y las herramientas open-source existentes para el parseo de normativa chilena. Su propósito es servir de base técnica para la formalización del derecho chileno en Lean 4 (`ley-chilena-lean`).

---

## 1. Biblioteca del Congreso Nacional (BCN) / Ley Chile

La **Biblioteca del Congreso Nacional de Chile (BCN)** administra **Ley Chile** (`https://www.leychile.cl`), el repositorio oficial y consolidado de la legislación vigente e histórica de Chile. Existen tres vías programáticas principales para consumir sus datos:

### 1.1. Endpoint XML clásico (`obtxml`)
Históricamente, Ley Chile expone el texto estructurado en XML directamente mediante parámetros HTTP GET:

- **URL Base:** `https://www.leychile.cl/Consulta/obtxml`
- **Parámetros principales:**
  - `opt=7`: Servicio de obtención de XML de una norma específica.
  - `idNorma=<id>` o `idLey=<numero>`: Identificador único de la norma en BCN o número de ley.
  - `notaPIE=1` *(opcional)*: Incluye las notas al pie incorporadas por la BCN.
- **Ejemplos:**
  - `https://www.leychile.cl/Consulta/obtxml?opt=7&idNorma=242302` (Constitución Política)
  - `https://www.leychile.cl/Consulta/obtxml?opt=7&idLey=18575` (LOC Bases Generales de la Administración del Estado)

### 1.2. Esquemas XML Oficiales (XSD y XSLT)
La BCN publica los esquemas formales de intercambio para validar y transformar los XMLs de normas:

- **Esquema XSD:** `http://www.leychile.cl/esquemas/EsquemaIntercambioNorma-v1-0.xsd`
- **Ejemplo oficial:** `http://www.leychile.cl/esquemas/NormaEjemploIntercambioV4.xml`
- **Hoja de estilo XSLT:** `http://www.leychile.cl/esquemas/TestEjemploIntercambioV3.xsl`

#### Estructura Jerárquica del XML (`EsquemaIntercambioNorma`)
El documento XML se organiza secuencialmente en bloques principales:
1. **Identificación y Metadatos:** `idNorma`, tipo de norma, número, fechas de promulgación y publicación, organismo emisor, materias, estado de vigencia/derogación.
2. **Encabezado:** Título oficial y preámbulo de la norma.
3. **Cuerpo Normativo (`EstructurasFuncionales` / `EstructuraFuncional`):**
   - Modela la jerarquía anidada de divisiones legales (*Libros, Títulos, Capítulos, Párrafos, Secciones*) y sus unidades terminales (*Artículos*, *Incisos*, *Letras*, *Numerales*).
   - Soporta casos complejos como el **"doble articulado"** (normas completas insertas dentro de un artículo de otra norma modificatoria o aprobatoria, ej. decretos que fijan textos refundidos o leyes que aprueban códigos).
4. **Promulgación:** Firmas y autoridades promulgatorias.
5. **Anexos y ArchivosBinarios:** Tablas anexas o PDFs adjuntos.

### 1.3. Nueva API REST / OpenAPI (`v1`)
La BCN dispone de una interfaz REST moderna documentada bajo OpenAPI:

- **Servidor Base:** `https://www.bcn.cl/leychile/api/v1`
- **Autenticación:** Requiere solicitar una **API Key** personal previa autenticación en el portal de Ley Chile. Está sujeta a límites de tasa (*rate limiting*) diarios según sus términos de uso.
- **Endpoints clave:**
  - `/servicio/7/`: Retorna la versión XML de una norma.
  - `/servicio/7.2/`: Equivalente en formato **JSON** (`/Navegar/get_norma_json`).
  - `/servicio/9/`: Entrega la estructura jerárquica del árbol de la norma.
  - `/servicio/39/`: Retorna el catálogo XML con todos los `idNorma` disponibles en la base de datos (útil para sincronización masiva / *bulk discovery*).
  - `/servicio/61/`: Búsquedas simples en el sistema.

### 1.4. Datos Abiertos Enlazados (`datos.bcn.cl` / SPARQL)
La BCN mantiene un portal de Web Semántica (`http://datos.bcn.cl`) con datos en formato **RDF**:

- **Endpoint SPARQL:** `http://datos.bcn.cl/sparql`
- **Ontología de normas:** `bcnnorms` (`http://datos.bcn.cl/ontologies/bcn-norms#`), junto con vocabularios estándar como Dublin Core (`dc:identifier`, `dc:title`).
- Permite consultar relaciones entre normas, organismos emisores, tipos de norma y tratados internacionales asociados.

### 1.5. Referencia de `idNorma` de Cuerpos Legales Fundamentales

| Cuerpo Normativo | Origen Formal | `idNorma` BCN | URL Directa |
| :--- | :--- | :---: | :--- |
| **Constitución Política de la República** | Decreto 100 (2005, texto refundido) | `242302` | `https://www.leychile.cl/N?i=242302` |
| **Código Civil** | DFL 1 (2000, Min. Justicia) | `172986` | `https://www.leychile.cl/N?i=172986` |
| **Código Penal** | Promulgado en 1874 | `2066` | `https://www.leychile.cl/N?i=2066` |
| **Código del Trabajo** | DFL 1 (2002, Min. del Trabajo) | `207436` | `https://www.leychile.cl/N?i=207436` |
| **Código Tributario** | DL 830 (1974, Min. Hacienda) | `6374` | `https://www.leychile.cl/N?i=6374` |
| **Código de Procedimiento Civil** | Ley N° 1.552 (1902) | `22740` | `https://www.leychile.cl/N?i=22740` |
| **Código Procesal Penal** | Ley N° 19.696 (2000) | *(Ley 19696)* | `https://bcn.cl/3h2hu` |
| **Código de Comercio** | Decreto de 23-nov-1865 | *(Texto histórico)* | Disponible vía búsqueda BCN |

---

## 2. Jerarquía de las Normas Jurídicas en Chile

El ordenamiento jurídico chileno se rige por el principio de **supremacía constitucional** y una estructura piramidal donde una norma de rango inferior no puede contradecir a una de rango superior:

1. **Constitución Política de la República (CPR):**
   - Cúspide del ordenamiento jurídico. Establece las bases de la institucionalidad, derechos fundamentales, separación de poderes y control de constitucionalidad.
   - Reforma sujeta a quórums agravados (ej. 4/7 o 3/5 de parlamentarios en ejercicio).
2. **Tratados Internacionales sobre Derechos Humanos:**
   - Ratificados por Chile y vigentes (Art. 5° inc. 2° CPR); operan como límite al ejercicio de la soberanía y poseen jerarquía constitucional o supralegal según la doctrina y jurisprudencia constitucional.
3. **Leyes Orgánicas Constitucionales (LOC):**
   - Regulan materias institucionales específicas mandatadas por la Constitución (ej. Bases Generales de la Administración del Estado, Congreso Nacional, Poder Judicial, sistema electoral).
   - Quórum de aprobación/modificación: **4/7** de diputados y senadores en ejercicio + **control preventivo obligatorio** del Tribunal Constitucional (TC).
4. **Leyes de Quórum Calificado (LQC):**
   - Materias específicas señaladas por la Constitución (ej. enajenación de bienes del Estado, régimen de minería, ciertas normas de medios).
   - Quórum: **mayoría absoluta** (mitad más uno) de diputados y senadores en ejercicio.
5. **Leyes Ordinarias y Normas con Fuerza de Ley:**
   - **Leyes Ordinarias:** Regulan todas las materias de dominio legal no reservadas a LOC o LQC. Quórum simple (mayoría de los presentes).
   - **Decretos con Fuerza de Ley (DFL):** Dictados por el Presidente de la República previa **Ley Delegatoria** del Congreso (ej. textos refundidos como el Código Civil o del Trabajo, o reestructuración de servicios). Sujetos a control de legalidad/constitucionalidad de la Contraloría General de la República (CGR).
   - **Decretos Leyes (DL):** Normas con contenido de ley dictadas por gobiernos de facto (principalmente entre 1973 y 1980, ej. DL 830 Código Tributario). Conservan rango legal mientras no sean derogados, modificados o declarados inconstitucionales.
   - *Nota sobre los Códigos:* En Chile, los **Códigos** (Civil, Penal, Trabajo, Comercio, Tributario, CPC, CPP) no constituyen un peldaño jerárquico separado, sino cuerpos sistemáticos que poseen **rango legal** (aprobados originalmente mediante Ley, DFL o DL).
6. **Normas Infralegales (Potestad Reglamentaria):**
   - **Decretos Supremos, Reglamentos, Ordenanzas y Resoluciones:** Emanan del Poder Ejecutivo o autoridades administrativas. Subordinados estrictamente a la ley y a la Constitución.

### Implicancias para el modelado en Lean 4
Para detectar **lagunas**, **contradicciones (*antinomias* / *discordancias*)** y conflictos normativos en Lean 4, es recomendable:
- Definir un tipo inductivo ordenado `JerarquiaNormativa` (desde `Constitucion` hasta `Reglamento` / `Resolucion`) con una relación de precedencia (`lexSuperior`).
- Modelar las reglas clásicas de resolución de antinomias como lemas o clasificadores explícitos:
  1. **Criterio jerárquico (*lex superior derogat inferiori*):** Prevalece la norma de mayor rango.
  2. **Criterio de especialidad (*lex specialis derogat generali*):** En igualdad de rango (ej. entre dos Códigos o leyes ordinarias), la norma especial prima sobre la general.
  3. **Criterio cronológico (*lex posterior derogat priori*):** Entre normas de igual rango y especialidad, prevalece la más reciente (o se detecta derogación tácita).
- Distinguir en la formalización entre **contradicción resoluble** (existe regla de precedencia clara) y **discordancia/laguna real** (conflicto sin resolución inequívoca o remisión vacía).

---

## 3. Dominio Público, Datos Abiertos y Licenciamiento

- **Ausencia de Derecho de Autor (Dominio Público):** En el marco de la **Ley N° 17.336 sobre Propiedad Intelectual**, los textos oficiales de las leyes, decretos, reglamentos, códigos y tratados internacionales promulgados no están protegidos por derechos de autor; pertenecen al **dominio público** y pueden ser reproducidos, analizados y formalizados libremente.
- **Transparencia Activa y Reutilización:** La **Ley N° 20.285 sobre Acceso a la Información Pública** obliga a los órganos del Estado a mantener la normativa disponible en formatos abiertos que faciliten su reutilización, complementada por el portal estatal **`datos.gob.cl`**.
- **Condiciones de uso de la API BCN:** Aunque los textos legales son de dominio público, el consumo automatizado de la infraestructura técnica de la BCN (`bcn.cl/leychile/api/v1`) requiere aceptar sus **Condiciones de Uso** y respetar los límites de tasa asociados a la API Key.
- **Licenciamiento del proyecto Lean:** Al ser los textos base de dominio público, las formalizaciones en Lean 4, scripts de ingesta y pruebas creadas por la comunidad pueden publicarse bajo una licencia permisiva estándar de código abierto (como **MIT** o **Apache-2.0**), citando la fuente oficial de la BCN (`idNorma` y fecha de versión).

---

## 4. Herramientas Open-Source y Parsers Existentes para Ley Chile

Existen proyectos de código abierto en GitHub que ya resuelven partes del ciclo de extracción y versionado desde Ley Chile:

- **`pisanvs/ley-chile` (Python):** Pipeline automatizado que consume catálogos, metadatos y versiones desde los endpoints de la BCN para modelar la evolución de la legislación chilena como un repositorio Git estructurado.
- **`IanGuiloff/leychile-mcp` (Python):** Servidor MCP (*Model Context Protocol*) orientado a extraer y consultar normativa desde Ley Chile para análisis normativo con agentes.
- **`legalize-dev/legalize-cl`:** Convierte la legislación consolidada de Ley Chile en archivos Markdown limpios y versionados mediante *commits* históricos por cada modificación publicada en el Diario Oficial.

### Librerías recomendadas para construir un pipeline de ingesta hacia Lean 4
- **Python:** `lxml` (con soporte XPath para navegar `EstructurasFuncionales` y `EstructuraFuncional`) o `xml.etree.ElementTree` (nativo en la librería estándar).
- **JavaScript / TypeScript:** `fast-xml-parser` para convertir respuestas XML de `obtxml` o `/servicio/7/` a JSON tipado, o consumo directo de `/servicio/7.2/` (JSON nativo de la API v1).
