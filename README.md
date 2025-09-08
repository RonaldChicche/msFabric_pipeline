# msFabric ETL pipeline
Pipeline de datos end to end con orquestacion en arquitectura Medallion (Bronze, Silver, Gold) y modelado en esquema estrella dentro de Microsoft Fabric



## 1. Objetivo

Implementar un flujo completo que permita:

- Ingerir datos desde Azure SQL Database hacia la zona Bronze en OneLake.  
- Transformar y limpiar los datos en la zona Silver con Spark Notebooks.  
- Modelar en esquema estrella en la capa Gold (dimensiones + fact table).  
- Almacenar las tablas en un Data Warehouse con esquema `gold`.  
- Crear un modelo semántico y dashboard en Power BI.  


![Diagrama de arquitectura](/docs/diagramas/arquitectura.png)

---

## 2. Arquitectura del Proyecto

El flujo sigue la arquitectura **Medallion**:  

- **Bronze**: ingesta de datos en bruto (parquet).  
- **Silver**: transformación, limpieza y normalización.  
- **Gold**: modelado en estrella para analítica.  

![Recursos Creados](/docs/img/00_creacion_recursos.png)

El pipeline completo está definido en [`pipelines/pl_ventas.json`](/pipelines/pl_ventas/pl_ventas.json).  

---

## 3. Ingesta a Zona Bronze

- Creacion de `Lakehouse`

![Creación Lakehouse](/docs/img/01_crear_lakehouse.png)  

- Fuente: **Azure SQL Database** (tabla `VentasProyecto`).  
- Actividad: **Copy Data** en Data Pipeline.  
- Resultado: archivo parquet almacenado en Lakehouse.  

![Creación pipeline](/docs/img/02_crear_pipeline_ingesta.png)  
![Resumen de Origen de datos](/docs/img/03_config_resumen.png)

---

## 4. Transformación en Silver

Notebook: [`notebooks/TransformacionSilver.ipynb`](/notebooks/TransformacionSilver.ipynb).  

Acciones principales:  
- Eliminación de nulos en campos clave.  
- Normalización de texto (upper/lower).  
- Cálculo de campos derivados:  
  - `importe_venta = precio * cantidad`  
  - `costo_total = costo * cantidad`  
  - `rentabilidad = importe_venta - costo_total`  

Resultado: tabla Delta `ventas_silver` en Lakehouse.  

---

## 5. Modelado en Gold

Notebook: [`notebooks/ModelamientoGold.ipynb`](/notebooks/ModelamientoGold.ipynb).  

Se construyeron:  
- **Dimensiones**: cliente, producto, sucursal, calendario.  
- **Tabla de hechos**: `fact_ventas`.  

![Modelo estrella](/docs/img/09_modelo_semantico.png)  

---

## 6. Carga al Data Warehouse

- Se creó el esquema `gold`.  
- Se definieron las tablas con [`data_warehouse/tables.sql`](/data_warehouse/tables.sql).  
- Se usó **Dataflow Gen2** para copiar desde Lakehouse → Warehouse.  
- Configuración en modo *Reemplazar*, apuntando a tablas existentes en el esquema `gold`.  
- Se configura para cada una de las tablas objetivo

![Asignación DWH](/docs/img/07_asignacion_dwh.png)  
![Asignación Res](/docs/img/07_resultado_asignacion.png)  

---


## 7. Automatizacion de Proceso

- Se agregaron los notebooks y el dataflow que lleva la data al `DataWarehouse`
- Se programa para que se ejecute una vez al mes


![Pipeline Fabric](/docs/img/08_ejecucion_pl.png)  
![Programacion](/docs/img/08_programacion.png)
---

## 8. Visualización en Power BI

- Se creó un modelo semántico en estrella alrededor de `fact_ventas`.  
- Visualizaciones en Power BI:  
  - Evolución de ventas en el tiempo.  
  - Ventas por categoría de producto.  
  - Ventas por sucursal.  
  - KPIs: total ventas, costo, margen, cantidad.  

Archivo: [`power_bi/Visualizacion_BI.pptx`](/power_bi/Visualizacion_BI.pptx).  

![Dashboard Power BI](/docs/img/07_resultado_asignacion.png)  

---

## 9. Conclusiones

- Se implementó un **pipeline ETL completo** en Microsoft Fabric.  
- Rentabilidad global: **32.8%** (≈ 5.57M de margen sobre 16.99M en ventas).  
- Alta concentración de ventas en pocas categorías y sucursales (top 2 ≈ 40–45%).  
- Picos estacionales evidencian oportunidades de optimizar campañas de venta.  

---

## 10. Anexos

- **Pipeline**: [`pipelines/pl_ventas.json`](/pipelines/pl_ventas.json)  
- **Queries DWH**: [`data_warehouse/tables.sql`](/data_warehouse/tables.sql)  
- **Notebooks Silver y Gold**:  
  - [`TransformacionSilver.ipynb`](/notebooks/TransformacionSilver.ipynb)  
  - [`ModelamientoGold.ipynb`](/notebooks/ModelamientoGold.ipynb)  
- **Capturas de proceso**: ver carpeta [`docs/img`](/docs/img)  