# Formato de documentos y forma de redactar

Todos los documentos (documento general, secciones y bitácoras) siguen las **normas APA,
7.ª edición, versión para trabajos de estudiantes**. Así se ven iguales aunque los escriban
cuatro personas distintas.

Las plantillas ya configuradas están en `docs/plantillas/`:

- `Plantilla_APA7_Documento.docx`: documento general y secciones.
- `Plantilla_APA7_Bitacora.docx`: bitácora final de cada integrante.

**Siempre se parte de la plantilla.** No se copian estilos de otros documentos ni se
inventan colores.

## 1. Formato de página

| Elemento | Norma APA 7 | En la plantilla |
|---|---|---|
| Tamaño | Carta (21,59 × 27,94 cm) | Configurado |
| Márgenes | 2,54 cm en los cuatro lados | Configurado |
| Fuente | Una legible y uniforme en todo el texto: Times New Roman 12, Calibri 11, Arial 11 o Georgia 11 | **Times New Roman 12** |
| Código SQL | Fuente monoespaciada | Consolas 10, estilo `Codigo` |
| Interlineado | Doble en todo el documento, incluidas portada y referencias | Configurado |
| Sangría | Primera línea de cada párrafo a 1,27 cm | Estilo `Normal` |
| Alineación | A la izquierda, sin justificar | Estilo `Normal` |
| Número de página | Arriba a la derecha, desde la portada | Encabezado |
| Color | Texto negro. Sin títulos de colores, sin fondos ni recuadros decorativos | Todo en negro |

## 2. Portada de estudiante

Centrada, con el número de página arriba a la derecha:

1. Título del trabajo en **negrita**, tres o cuatro líneas por debajo del margen superior.
2. Una línea en blanco.
3. Nombres de los autores.
4. Facultad y universidad: Facultad de Ingeniería, Universidad de Especialidades Espíritu Santo.
5. Código y nombre de la asignatura: Base de Datos II.
6. Nombre de la docente.
7. Fecha de entrega (por ejemplo, 5 de enero de 2027).

## 3. Títulos (niveles APA)

| Nivel | Formato | Ejemplo |
|---|---|---|
| 1 | Centrado, negrita | **Diseño dimensional** |
| 2 | A la izquierda, negrita | **Dimensión de tiempo** |
| 3 | A la izquierda, negrita y cursiva | ***Jerarquía de fechas*** |
| 4 | Con sangría, negrita, termina en punto y el texto sigue en la misma línea | **Claves subrogadas.** El texto sigue… |
| 5 | Con sangría, negrita y cursiva, termina en punto | ***Miembro desconocido.*** El texto sigue… |

En español los títulos van en tipo oración (solo la primera letra en mayúscula, salvo
nombres propios). No se numeran los títulos ("1.", "1.1") a menos que la docente lo pida.

## 4. Tablas y figuras (capturas, diagramas, gráficos)

```
Tabla 1                                   ← negrita
Dimensiones del data warehouse            ← cursiva, en la línea siguiente
┌──────────────────────────────────────┐
│ (la tabla, solo con líneas            │
│  horizontales, sin colores de fondo)  │
└──────────────────────────────────────┘
Nota. Elaboración propia.                 ← "Nota." en cursiva
```

- Las figuras siguen el mismo patrón: **Figura 3**, título en cursiva, imagen y nota.
- Toda captura de pantalla es una figura numerada, citada en el texto antes de que aparezca
  ("como se ve en la Figura 3…").
- Capturas limpias: recortadas a lo importante, sin la barra de tareas ni pestañas que no
  vienen al caso.
- Las tablas no llevan líneas verticales ni celdas de colores.
- El código SQL largo va en un anexo o en una figura; en el texto solo el fragmento que se
  explica.

## 5. Citas y referencias

- Cita en el texto: (Kimball y Ross, 2013) o "Kimball y Ross (2013) proponen…".
  En español se usa "y", no "&".
- Lista **Referencias** en página aparte, título centrado y en negrita, orden alfabético,
  sangría francesa de 1,27 cm, interlineado doble.
- Referencias base del curso, ya en formato APA:

> Connolly, T. y Begg, C. (2015). *Database systems: A practical approach to design,
> implementation, and management* (6.ª ed.). Pearson.
>
> Coronel, C. y Morris, S. (2019). *Database systems: Design, implementation, and management*
> (13.ª ed.). Cengage Learning.
>
> Inmon, W. H. (2005). *Building the data warehouse* (4.ª ed.). Wiley.
>
> Kimball, R. y Ross, M. (2013). *The data warehouse toolkit: The definitive guide to
> dimensional modeling* (3.ª ed.). Wiley.
>
> PostgreSQL Global Development Group. (2024). *PostgreSQL 17 documentation*.
> https://www.postgresql.org/docs/17/

Fuentes oficiales del formato (para consultar dudas):

- APA Style. (s. f.). *Paper format*. https://apastyle.apa.org/style-grammar-guidelines/paper-format
- APA Style. (s. f.). *Headings*. https://apastyle.apa.org/style-grammar-guidelines/paper-format/headings
- APA Style. (s. f.). *Tables and figures*. https://apastyle.apa.org/style-grammar-guidelines/tables-figures
- APA Style. (s. f.). *Student title page*. https://apastyle.apa.org/style-grammar-guidelines/paper-format/title-page

## 6. Cómo redactar (lo más importante)

Escribe como explicarías el trabajo a un compañero de clase: claro, directo y con tus
palabras. **Tú redactas; la IA te ayuda.** La IA te da el esquema, te hace preguntas para
que sepas qué poner, revisa ortografía, formato y que lo técnico esté correcto, y te avisa
si algo no se entiende. No escribe los párrafos que vas a entregar. Hay tres razones: los
documentos pasan por un detector de IA, en la exposición te van a preguntar sobre lo que
escribiste, y un texto tuyo se nota distinto.

Sí:

- Frases cortas. Una idea por párrafo.
- Contar qué se hizo, por qué y qué resultó: "Pusimos el índice en `tiempo_key` porque
  casi todas las consultas filtran por fecha. La consulta mensual bajó de 180 ms a 12 ms."
- Datos concretos: nombres de tablas, números, fechas.
- Primera persona: plural en el documento general ("diseñamos"), singular en la bitácora
  ("creé", "me falló", "lo resolví").

No:

- Palabras de relleno: "robusto", "integral", "potente", "cabe destacar", "es importante
  mencionar", "en conclusión", "sin lugar a dudas", "en el vertiginoso mundo de…".
- Listas para todo y negritas en cada línea.
- Emojis, títulos con adornos o textos de colores.
- Párrafos largos que dicen lo mismo de tres maneras.
- Explicar teoría general que no tiene que ver con nuestro proyecto.
