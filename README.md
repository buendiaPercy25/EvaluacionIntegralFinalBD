# EI - Programación Avanzada de Base de Datos

## 📌 Nombre del proyecto o evaluación

* **Evaluación:** EF — Evaluación Integral / Evaluación Final
* **Curso:** Programación Avanzada de Base de Datos (Código: `30627`)
* **Institución / Periodo / Corte:** ISIL | Periodo `202620` | Sesión 16 (Ponderación: 40% | Calificación: 20 puntos)
* **Caso trabajado:** Administración de clientes, productos y operaciones en una organización comercial en **Microsoft SQL Server** (**ComercialAndesDB**), con enfoque en seguridad, estrategias de copia de seguridad, modos de recuperación y restauración verificable ante contingencias.



---

## 👥 Integrantes

1. **Percy Astocahuana Buendía** — *Rol / Participación:Creacion de la Base de Datos y el readme 
2. **Nelson Amado Del Portal Neyra** — Actividad 4- Contingencia simulada, restauración y verificación y Exposición de la actividad 4
3. **Luis Ángel Chávez Quispe** — Actividad 3- Selección del modo de recuperación y presentación de la actividad 3:
4. **Diego Fernando Martinez del Carpio** — *Rol / Participación: Diseño e implementación de la estrategia de copias de seguridad (Actividad 2), elaboración del script `02_estrategia_backups.sql`, verificación de integridad de los respaldos y documentación de evidencias en SSMS.
5. **Gerson Alberto Pinto Leguia** — *Rol / Participación: Diagnóstico integral, riesgos y mapa de componentes (Actividad 1)

---
### Matriz de participación

| Integrante | Rol / Actividad | Descripción de la participación |
| :--- | :--- | :--- |
| **Percy Astocahuana Buendía** | Base de Datos y README | Creación de la base de datos y el `README.md`. |
| **Nelson Amado Del Portal Neyra** | Actividad 4 / Exposición | Desarrollo de la Actividad 4 y exposición de la Actividad 3. |
| **Luis Ángel Chávez Quispe** | Actividad 3 | Desarrollo y presentación de la Actividad 3. |
| **Diego Fernando Martinez del Carpio** | Actividad 2 | Diseño e implementación de la estrategia de copias de seguridad (Actividad 2), elaboración del script `02_estrategia_backups.sql`, verificación de integridad de los respaldos y documentación de evidencias en SSMS. |
| **Gerson Alberto Pinto Leguia** | Actividad 1 | Diagnóstico integral, riesgos y mapa de componentes (Actividad 1). |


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


2. **Actividad 2 — Diseño de la estrategia de copias de seguridad:** Se definió una estrategia sobre `ComercialAndinaDB` combinando respaldos **Completo (`FULL`)** semanal, **Diferencial (`DIFFERENTIAL`)** diario y **Solo Copia (`COPY_ONLY`)** preventivo, compatible con cualquiera de los tres modos de recuperación (`SIMPLE`, `BULK_LOGGED` y `FULL`). El script utiliza la carpeta de respaldos por defecto de la instancia para asegurar portabilidad, incluye una inserción de prueba en `AuditoriaOperaciones` para evidenciar la captura diferencial y valida cada archivo `.bak` mediante `CHECKSUM` y `RESTORE VERIFYONLY`.


3. **Actividad 3 — Selección del modo de recuperación:** Se comparan los modos de recuperación completa, de registro masivo y sencilla del sílabo, se justifica la elección del modo adecuado para el caso, se argumentan sus implicancias prácticas y se documenta la configuración o verificación del modo elegido.


4. **Actividad 4 — Contingencia simulada, restauración y verificación:** Se simula de manera controlada un incidente compatible con el caso (por ejemplo, una modificación/eliminación errónea o afectación de la base), se ejecuta la restauración correspondiente y se comprueba la integridad y disponibilidad de los datos mediante consultas de validación, registrando el estado previo a la contingencia, la restauración y el resultado final.


5. Creación Base de Datos :Para una facilidad de diagnostico que nos va pedir en los siguientes actividades.


---

## 💡 Solución propuesta

La solución organiza los scripts, documentación y evidencias correspondientes a la **Evaluación Final (EF)** sobre `ComercialAndesDB`:

* **Base de datos y objetos previos (`ComercialAndesDB.sql`):** Estructura de clientes, productos y operaciones junto con las restricciones, consultas, objetos programables o controles de acceso que aportan a la solución.


* **Actividad 1 — Diagnóstico y mapa de componentes (`01_diagnostico_riesgos.md` / `.sql`):** Análisis de riesgos operativos, clasificación de datos críticos y articulación de los componentes SQL Server utilizados.


- **Actividad 2 — Estrategia e implementación de respaldos (`02_estrategia_backups.sql` / evidencias):** Script T-SQL portable que consulta la ruta por defecto del servidor (`SERVERPROPERTY('InstanceDefaultBackupPath')`), ejecuta respaldos `FULL`, `DIFFERENTIAL` y `COPY_ONLY` con `CHECKSUM`, valida la integridad de los archivos mediante `RESTORE VERIFYONLY` y documenta el historial en `msdb`.


* **Actividad 3 — Modo de recuperación (`03_modo_recuperacion.sql` / cuadro comparativo):** Comparativa entre recuperación completa, de registro masivo y sencilla, justificación técnica y evidencia de configuración/verificación en la base de datos.


* **Actividad 4 — Contingencia simulada y restauración (`04_contingencia_restauracion.sql` / consultas de validación):** Procedimiento de simulación controlada, pasos de restauración y consultas SQL que evidencian el estado inicial, la contingencia y la recuperación final.



---

## ▶️ Cómo ejecutar o revisar el proyecto

1. **Requisitos previos:** Contar con una instancia de **Microsoft SQL Server** y **SQL Server Management Studio (SSMS)** con permisos administrativos para las pruebas de administración, respaldo y restauración, sin incluir contraseñas, credenciales ni datos sensibles en el repositorio.


2. **Preparar el entorno y la base de datos:** Abrir SSMS y ejecutar el script base de `ComercialAndesDB` para crear la base de datos, sus tablas y los registros iniciales de clientes, productos y operaciones.


3. **Ejecutar y revisar las actividades en orden:**
4. Revisar el diagnóstico de la **Actividad 1** y verificar los objetos previos y riesgos identificados.


5. Configurar el modo de recuperación de la **Actividad 3** y verificar su estado en SQL Server.


6. Ejecutar `02_estrategia_backups.sql` (**Actividad 2**) sin necesidad de crear carpetas manuales —los archivos `.bak` se generan en la ruta por defecto de la instancia— y revisar tanto los mensajes de `RESTORE VERIFYONLY` como la consulta final sobre `msdb`.


7. Ejecutar el escenario de **Actividad 4**: registrar el estado inicial con consultas de validación, simular el incidente controlado, restaurar la base de datos y ejecutar nuevamente las consultas de validación para confirmar la recuperación.


8. **Revisar evidencias:** Contrastar las salidas de SSMS, capturas, diagramas y scripts en el repositorio con lo descrito en este `README.md`.



---

## 📷 Evidencias

> Reemplazar o complementar cada bloque con las capturas, diagramas y salidas reales de SSMS obtenidas por el equipo en la `EF`.
> 
> 

### 1. Diagnóstico integral, riesgos y mapa de componentes (Actividad 1)
El análisis detallado se encuentra en [`01_diagnostico_riesgos.md`](./01_diagnostico_riesgos.md) y su verificación en [`01_diagnostico_objetos.sql`](./01_diagnostico_objetos.sql).

**Alcance del diagnóstico:** Base de datos `ComercialAndinaDB` con 6 tablas base (`Clientes`, `Categorias`, `Productos`, `Operaciones`, `DetalleOperaciones` y `AuditoriaOperaciones`).

#### Información crítica a proteger

| Nivel de criticidad | Tablas involucradas | Justificación |
| :--- | :--- | :--- |
| **Alta (Crítica)** | `Operaciones`, `DetalleOperaciones` | Resguardan la facturación (`F001-*`, `B001-*`), montos (`Subtotal`, `IGV`, `Total`) y el histórico de ventas. |
| **Alta (Maestra)** | `Clientes`, `Productos` | Son la base operativa para emitir ventas y controlar inventario (`StockActual` y `StockMinimo`). |
| **Media (Control)** | `Categorias`, `AuditoriaOperaciones` | Sostienen la clasificación del catálogo y la trazabilidad de cambios (`UsuarioSQL`, `FechaEvento`). |

#### Riesgos identificados y componentes SQL Server articulados

| Riesgo identificado (Sesión 14) | Impacto principal | Componentes SQL Server que mitigan el riesgo |
| :--- | :--- | :--- |
| **Fallos de hardware o software** | Corrupción de archivos o interrupción total del servicio. | Estrategia de backups `FULL` + `DIFFERENTIAL` con `CHECKSUM` y restauración verificable. |
| **`DELETE` o `UPDATE` incorrectos** | Pérdida de detalles de factura o inconsistencia de stock/montos. | Restricciones `FK`, `CHECK`, `UNIQUE`, columna calculada `ImporteLinea`, controles de acceso y respaldo `COPY_ONLY`. |
| **Virus o ransomware** | Cifrado o alteración de datos y respaldos locales. | Aislamiento de copias `.bak` en ubicación externa y mínimo privilegio de usuarios SQL. |
| **Desastres físicos** | Pérdida total del servidor en sitio. | Copia externa del respaldo semanal `FULL` para continuidad operativa en otro equipo. |

<img width="1610" height="879" alt="image" src="https://github.com/user-attachments/assets/15141fec-9c31-4ff3-8453-5c8c02fc0889" />

### 2. Estrategia e implementación de copias de seguridad (Actividad 2)

**Alcance del respaldo:** Base de datos completa `ComercialAndinaDB`, protegiendo las tablas maestras (`Clientes`, `Categorias`, `Productos`) y las tablas transaccionales y de auditoría (`Operaciones`, `DetalleOperaciones`, `AuditoriaOperaciones`).

#### Planificación de copias de seguridad

| Tipo de copia | Frecuencia / Cuándo se ejecuta | Retención sugerida | Propósito técnico |
| :--- | :--- | :--- | :--- |
| **Completa (`FULL`)** | Semanal (domingos, 02:00 a. m.) | 4 semanas | Captura toda la base de datos y sirve como punto base para restauraciones y diferenciales. |
| **Diferencial (`DIFFERENTIAL`)** | Diaria (lunes a sábado, 11:00 p. m.) | 7 días | Guarda solo las páginas modificadas desde el último `FULL`, reduciendo tiempo y espacio en disco. |
| **Solo Copia (`COPY_ONLY`)** | A demanda (antes de mantenimientos o cargas masivas) | 15 días | Genera un respaldo independiente sin alterar ni reiniciar la cadena diferencial. |

#### Relación con los riesgos identificados

| Riesgo identificado | Cómo responde la estrategia |
| :--- | :--- |
| **Fallos de hardware o software** | La copia `FULL` más la última `DIFFERENTIAL` permiten recuperar la base en otro equipo con pérdida acotada al último cierre diario. |
| **`DELETE` o `UPDATE` incorrectos** | El respaldo `COPY_ONLY` previo a cambios masivos y las copias diferenciales permiten regresar a un estado íntegro anterior al error. |
| **Virus o ransomware** | Almacenar y replicar los archivos `.bak` en una ubicación separada o desconectada evita el cifrado simultáneo de datos y respaldos. |
| **Desastres físicos** | Mantener una copia externa del respaldo semanal `FULL` asegura la continuidad operativa si el servidor principal queda inutilizable. |

#### Detalles técnicos implementados en `02_estrategia_backups.sql`

- **Portabilidad:** Se usa solo el nombre del archivo `.bak` (sin ruta fija en `C:\`), consultando previamente la ubicación con `SERVERPROPERTY('InstanceDefaultBackupPath')` para evitar errores de permisos al revisar en otro equipo.
- **Integridad comprobada:** Se aplica `CHECKSUM` al generar cada respaldo y `RESTORE VERIFYONLY WITH CHECKSUM` para confirmar que los tres archivos son legibles y válidos.
- **Compatibilidad:** La combinación `FULL` + `DIFFERENTIAL` + `COPY_ONLY` funciona en los modos de recuperación `SIMPLE`, `BULK_LOGGED` y `FULL`, integrándose sin conflictos con la decisión de la **Actividad 3**.

#### Capturas de evidencia

1. **Ejecución y verificación en SSMS (pestaña *Mensajes*):**
   *(Pegar aquí la captura del progreso al 100% y los mensajes de `RESTORE VERIFYONLY` confirmando que los 3 respaldos son válidos)*

2. **Ruta por defecto e historial en `msdb` (pestaña *Resultados*):**
   *(Pegar aquí la captura con las 3 filas limpias: `FULL`, `DIFFERENTIAL` y `FULL (COPY_ONLY)`, ensanchando `RutaArchivo` para que se lea completa)*

3. **Archivos `.bak` generados en disco (Explorador de Windows):**
   *(Pegar aquí la captura de la carpeta `Backup` de tu SQL Server mostrando `ComercialAndinaDB_FULL.bak`, `ComercialAndinaDB_DIFF.bak` y `ComercialAndinaDB_COPYONLY.bak`)*





### 3. Modo de recuperación y evidencia de configuración (Actividad 3)

* [Insertar cuadro comparativo entre recuperación completa, de registro masivo y sencilla, y captura de la configuración/verificación del modo seleccionado]



### 4. Contingencia simulada, restauración y consultas de validación (Actividad 4)

* [Insertar capturas y resultados de las consultas de validación: estado antes del incidente, simulación controlada del incidente, proceso de restauración y estado final recuperado]


### 5. Creacion de la base de datos.
<img width="1481" height="835" alt="image" src="https://github.com/user-attachments/assets/9a56a5b0-8f23-49a7-90d6-5985bafed8da" /><br>

<img width="1446" height="797" alt="image" src="https://github.com/user-attachments/assets/08e5fed9-adb3-4a7b-9d37-0746f6fd3254" />

---

## 📚 Conclusiones

* **Prevención y diagnóstico oportuno:** Identificar los riesgos sobre clientes, productos y operaciones y articular solo los componentes necesarios del modelo y del servidor permite enfocar la protección en los datos críticos del negocio.


* **Respaldos alineados al riesgo:** Diseñar una estrategia de copias de seguridad clara y reproducible —definiendo qué respaldar, cuándo hacerlo y con qué tipo de copia— es esencial para responder de forma efectiva ante fallos o modificaciones indebidas.


* **Elección coherente del modo de recuperación:** Comparar los modos completa, de registro masivo y sencilla y validar su configuración garantiza que las opciones de respaldo y restauración sean compatibles con las necesidades operativas del caso.


* **Restauración comprobada y trabajo en equipo:** La simulación controlada de contingencias y su verificación mediante consultas demuestran la continuidad real de la información, consolidando el criterio técnico del equipo para la sustentación.



---

## 🎥 Video de exposición

Video público de YouTube: https://www.youtube.com/watch?v=Fv5fI8JZHUE
