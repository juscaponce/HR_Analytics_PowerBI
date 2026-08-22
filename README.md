## 📊 DASHBOARD DE ANÁLISIS DE ROTACIÓN Y RETENCIÓN DE TALENTO

📌 Este proyecto analiza la rotación voluntaria de personal (Employee Attrition) utilizando un dataset de más de 1,400 registros de empleados. El análisis combina la extracción y transformación de datos en PostgreSQL / SQL con un panel en Power BI, diseñado para la toma de decisiones estratégicas en Recursos Humanos.

## 📸 Vista Previa
![Preview del Dashboard](docs/dashboard_preview.png)

## 🎯 Preguntas planteadas

    Dimensionamiento: ¿Cuál es la escala global del problema de rotación en la empresa?
    
    Puestos en Riesgo: ¿Qué roles y áreas registran el volumen más alto de renuncia voluntaria?
    
    Sobrecarga de Trabajo: ¿Existe una relación directa entre las horas extra (Overtime) y la fuga de talento?
    
    Impacto Socio-Económico: ¿Cómo influyen el rango de edad, la satisfacción laboral y el nivel de salario en la retención?

## 🔑 Resultados

    Tasa Global de Bajas: Se identificó una tasa de rotación del 16.12% (237 renuncias sobre 1,470 empleados).
    
    Roles Críticos: La mayor concentración de bajas se registra en los puestos de Laboratory Technician, Sales Executive y Research Scientist.
    
    Efecto Horas Extra: Trabajar horas extra duplica el índice de renuncias en comparación con los colaboradores sin jornadas extraordinarias.
    
    Métrica Demográfica: El segmento joven (18 a 29 años) es el grupo con mayor índice de movilidad laboral voluntaria.


## 🛠️ Arquitectura del análisis
1. Base de Datos & SQL (PostgreSQL)
   
      Staging Layer: Creación del esquema stg_hr_data e ingestión masiva vía comando COPY.
    
      Capa de Transformación (vw_hr_analytics_clean): Estandarización de variables categóricas y decodificación de escalas Likert (1-4/5) a etiquetas de texto descriptivas.
      
      Lógica condicional (CASE WHEN) para la agrupación de rangos etarios.
      
      Creación de un indicador binario (attrition_flag) para optimizar el rendimiento de las métricas en Power BI.
  
2. Business Intelligence (Power BI)
   
      Diseño: Aplicación de una paleta de colores corporativa, uso de contenedores para generar una jerarquía visual clara.
      
      Modelo de Datos: Integración con la vista de SQL, formateo numérico de moneda local (S/) y configuración de segmentadores dinámicos por Departamento y Viaje de Negocios.
## Fuente de datos
Los datos utilizados en este proyecto provienen del dataset público de **IBM HR Analytics Employee Attrition & Performance**, alojado en la plataforma **Kaggle**:
https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset

## 🛠️ Herramientas y Tecnologías
<p align="left">
  <img src="https://raw.githubusercontent.com/devicons/devicon/master/icons/postgresql/postgresql-original.svg" alt="PostgreSQL" width="50" height="50"/>
  &nbsp;&nbsp;
  <img src="https://upload.wikimedia.org/wikipedia/commons/c/cf/New_Power_BI_Logo.svg" alt="Power BI" width="50" height="50"/>
  &nbsp;&nbsp;
  <img src="https://img.icons8.com/color/512/microsoft-excel-2019.png" alt="Excel" width="50" height="50"/>
  &nbsp;&nbsp;
  <img src="https://raw.githubusercontent.com/devicons/devicon/master/icons/git/git-original.svg" alt="Git" width="50" height="50"/>
  &nbsp;&nbsp;
  <img src="https://raw.githubusercontent.com/devicons/devicon/master/icons/github/github-original.svg" alt="GitHub" width="50" height="50"/>
</p>
