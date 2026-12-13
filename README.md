# EF - Programación Avanzada de Base de Datos

## 📌 Nombre del proyecto o evaluación

* **Evaluación:** EF — Evaluación Integral / Evaluación Final
* **Curso:** Programación Avanzada de Base de Datos (Código: `30627`)
* **Institución / Periodo / Corte:** ISIL | Periodo `202620` | Sesión 16 (Ponderación: 40% | Calificación: 20 puntos)
* **Caso trabajado:** Administración de clientes, productos y operaciones en una organización comercial en **Microsoft SQL Server** (**ComercialAndesDB**), con enfoque en seguridad, estrategias de copia de seguridad, modos de recuperación y restauración verificable ante contingencias.



---

## 👥 Integrantes

1. **Percy Astocahuana Buendía** — *Rol / Participación:* [Completar participación en EF / base de datos, diagnóstico de riesgos y evidencias]
2. **Nelson Amado Del Portal Neyra** — *Rol / Participación:* [Completar participación en EF / controles de acceso, seguridad y pruebas]
3. **Luis Ángel Chávez Quispe** — *Rol / Participación:* [Completar participación en EF / estrategia de copias de seguridad y modo de recuperación]
4. **Diego Fernando Martinez del Carpio** — *Rol / Participación:* [Completar participación en EF / simulación de contingencia, restauración y consultas de validación]
5. **Gerson Alberto Pinto Leguia** — *Rol / Participación:* [Completar participación en EF / documentación, repositorio GitHub y video público en YouTube]

---

## 📝 Descripción

Una organización necesita administrar sus clientes, productos y operaciones mediante una base de datos en **Microsoft SQL Server** (`ComercialAndesDB`) y garantizar la continuidad, integridad y recuperación verificable de su información ante incidentes operativos. Factores como fallos de hardware o software, modificaciones incorrectas (`DELETE` o `UPDATE` erróneos), virus o desastres pueden comprometer la disponibilidad o exactitud de los datos, por lo que se requiere un diagnóstico integral, una estrategia de respaldo adecuada, la selección justificada del modo de recuperación y una restauración comprobada mediante evidencias reproducibles.

---

## 🎯 Objetivo

Evidenciar el dominio integral del curso mediante una solución en **Microsoft SQL Server** sobre la base de datos `ComercialAndesDB` que asegure la administración, seguridad, respaldo y recuperación verificable de la información organizacional, priorizando los contenidos de las **Sesiones 14 y 15** e integrando de forma pertinente las **Sesiones 1 a 13** donde aporten al caso:

* **Sesión 14 (Prioridad):** Identificar riesgos operativos y diseñar/implementar una estrategia de copias de seguridad (tipos de respaldo, asistentes o métodos alternativos del sílabo y justificación frente a riesgos).


* **Sesión 15 (Prioridad):** Comparar los modos de recuperación completa (*Full*), de registro masivo (*Bulk-logged*) y sencilla (*Simple*), seleccionar el más pertinente al escenario, ejecutar la restauración y verificar la recuperación de los datos.


* **Integración de Sesiones 1 a 13:** Incorporar únicamente cuando contribuyan al caso el modelo físico, restricciones de integridad, consultas SQL de validación, vistas, índices, planes de ejecución, procedimientos almacenados, transacciones, desencadenantes y controles de acceso.



---

## ⚙️ Desarrollo

1. **Actividad 1 — Diagnóstico integral y riesgos organizacionales:** Se describe la base de datos `ComercialAndesDB` y los objetos previos pertinentes (tablas de clientes, productos y operaciones, además de objetos de apoyo como desencadenantes, vistas, índices o controles de acceso), se identifican los riesgos previstos en el sílabo (hardware/software, `DELETE`/`UPDATE` incorrectos, virus o desastres), se determina la información crítica a proteger y se explica cómo el modelo, las consultas, la automatización y los controles de acceso contribuyen a la solución integral.


2. **Actividad 2 — Diseño de la estrategia de copias de seguridad:** Se define qué se respalda, qué tipos de respaldo se emplean, cuándo se ejecutan y por qué responden a los riesgos identificados, implementando el procedimiento mediante asistentes o métodos alternativos del curso y documentando las evidencias correspondientes.


3. **Actividad 3 — Selección del modo de recuperación:** Se comparan los modos de recuperación completa, de registro masivo y sencilla del sílabo, se justifica la elección del modo adecuado para el caso, se argumentan sus implicancias prácticas y se documenta la configuración o verificación del modo elegido.


4. **Actividad 4 — Contingencia simulada, restauración y verificación:** Se simula de manera controlada un incidente compatible con el caso (por ejemplo, una modificación/eliminación errónea o afectación de la base), se ejecuta la restauración correspondiente y se comprueba la integridad y disponibilidad de los datos mediante consultas de validación, registrando el estado previo a la contingencia, la restauración y el resultado final.


5. **Entrega, documentación y exposición:** Se organiza el repositorio en GitHub con el archivo `README.md` completo en la raíz (sin contraseñas, credenciales ni datos sensibles), se incluye el enlace al video público de YouTube y se expone con participación de todos los integrantes identificables y cámaras encendidas.



---

## 💡 Solución propuesta

La solución organiza los scripts, documentación y evidencias correspondientes a la **Evaluación Final (EF)** sobre `ComercialAndesDB`:

* **Base de datos y objetos previos (`ComercialAndesDB.sql`):** Estructura de clientes, productos y operaciones junto con las restricciones, consultas, objetos programables o controles de acceso que aportan a la solución.


* **Actividad 1 — Diagnóstico y mapa de componentes (`01_diagnostico_riesgos.md` / `.sql`):** Análisis de riesgos operativos, clasificación de datos críticos y articulación de los componentes SQL Server utilizados.


* **Actividad 2 — Estrategia e implementación de respaldos (`02_estrategia_backups.sql` / evidencias):** Definición de periodicidad y tipos de respaldo, ejecución mediante asistente o script T-SQL del sílabo y comprobación de archivos de respaldo.


* **Actividad 3 — Modo de recuperación (`03_modo_recuperacion.sql` / cuadro comparativo):** Comparativa entre recuperación completa, de registro masivo y sencilla, justificación técnica y evidencia de configuración/verificación en la base de datos.


* **Actividad 4 — Contingencia simulada y restauración (`04_contingencia_restauracion.sql` / consultas de validación):** Procedimiento de simulación controlada, pasos de restauración y consultas SQL que evidencian el estado inicial, la contingencia y la recuperación final.



---

## ▶️ Cómo ejecutar o revisar el proyecto

1. **Requisitos previos:** Contar con una instancia de **Microsoft SQL Server** y **SQL Server Management Studio (SSMS)** con permisos administrativos para las pruebas de administración, respaldo y restauración, sin incluir contraseñas, credenciales ni datos sensibles en el repositorio.


2. **Preparar el entorno y la base de datos:** Abrir SSMS y ejecutar el script base de `ComercialAndesDB` para crear la base de datos, sus tablas y los registros iniciales de clientes, productos y operaciones.


3. **Ejecutar y revisar las actividades en orden:**
4. Revisar el diagnóstico de la **Actividad 1** y verificar los objetos previos y riesgos identificados.


5. Configurar el modo de recuperación de la **Actividad 3** y verificar su estado en SQL Server.


6. Ejecutar la estrategia de copias de seguridad de la **Actividad 2** (mediante asistente o script) y verificar la generación de los respaldos.


7. Ejecutar el escenario de **Actividad 4**: registrar el estado inicial con consultas de validación, simular el incidente controlado, restaurar la base de datos y ejecutar nuevamente las consultas de validación para confirmar la recuperación.


8. **Revisar evidencias:** Contrastar las salidas de SSMS, capturas, diagramas y scripts en el repositorio con lo descrito en este `README.md`.



---

## 📷 Evidencias

> Reemplazar o complementar cada bloque con las capturas, diagramas y salidas reales de SSMS obtenidas por el equipo en la `EF`.
> 
> 

### 1. Diagnóstico integral, riesgos y mapa de componentes (Actividad 1)

* [Insertar captura/diagrama de la base de datos `ComercialAndesDB`, tablas y objetos previos utilizados]


* [Insertar tabla o resumen de riesgos identificados: hardware/software, `DELETE`/`UPDATE` incorrectos, virus o desastres, y cómo contribuyen modelo, consultas, automatización y controles de acceso]



### 2. Estrategia e implementación de copias de seguridad (Actividad 2)

* [Insertar captura/script del respaldo realizado mediante asistente o método alternativo del curso y evidencia de los archivos de copia de seguridad]



### 3. Modo de recuperación y evidencia de configuración (Actividad 3)

* [Insertar cuadro comparativo entre recuperación completa, de registro masivo y sencilla, y captura de la configuración/verificación del modo seleccionado]



### 4. Contingencia simulada, restauración y consultas de validación (Actividad 4)

* [Insertar capturas y resultados de las consultas de validación: estado antes del incidente, simulación controlada del incidente, proceso de restauración y estado final recuperado]



---

## 📚 Conclusiones

* **Prevención y diagnóstico oportuno:** Identificar los riesgos sobre clientes, productos y operaciones y articular solo los componentes necesarios del modelo y del servidor permite enfocar la protección en los datos críticos del negocio.


* **Respaldos alineados al riesgo:** Diseñar una estrategia de copias de seguridad clara y reproducible —definiendo qué respaldar, cuándo hacerlo y con qué tipo de copia— es esencial para responder de forma efectiva ante fallos o modificaciones indebidas.


* **Elección coherente del modo de recuperación:** Comparar los modos completa, de registro masivo y sencilla y validar su configuración garantiza que las opciones de respaldo y restauración sean compatibles con las necesidades operativas del caso.


* **Restauración comprobada y trabajo en equipo:** La simulación controlada de contingencias y su verificación mediante consultas demuestran la continuidad real de la información, consolidando el criterio técnico del equipo para la sustentación.



---

## 🎥 Video de exposición

Video público de YouTube: [PEGAR AQUÍ EL ENLACE]
