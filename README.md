
**Proyecto de Clase: Población y finalización de primaria femenina**

  **Pregunta**
  
¿Cómo se relaciona la tasa de finalización de primaria femenina (Banco Mundial, 2022–2023) con el tamaño poblacional de cada país (Wikipedia / ONU, 2022–2023)?

  **Fuentes de datos**

- API del Banco Mundial: indicador `SE.PRM.CMPT.FE.ZS` en JSON.
- Web scraping de Wikipedia: población por país y dependencia (estimaciones ONU).

  **Estructura del repositorio**
  
- "scripts/descargar_datos.R": descarga las fuentes crudas a "data/raw/".
- "data/raw/": archivos crudos descargados de la API y de Wikipedia.
- "informe_proyecto.Rmd": documento con adquisición, tidy data, regex, fechas, join y análisis.
- "informe_proyecto.html": informe compilado.

   **Cómo reproducirlo**
   
1. Abrir "informe_proyecto.Rmd" en RStudio (misma carpeta del proyecto).
2. Presionar **Knit** para regenerar "informe_proyecto.html".

   **Autora**
   
  Giovanna Virgili