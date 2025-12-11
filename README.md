# Práctica 08: Implementación de Búsquedas (Search Delegate)

El estudiante continuará con el desarrollo del Proyecto de Clase, la aplicación móvil **Cinemapedia**, incorporando la funcionalidad de realizar búsquedas de cualquier película a través de la **API Pública de TheMovieDB**, implementando buenas prácticas de experiencia de usuario y el motor de búsqueda (**Search Delegate**) incorporado por **Flutter**.

## Actividades:

### 1. Clonar el Proyecto anterior y concentrarlo en un nuevo, o crear el ramal pertinente de la Práctica 08
En esta etapa, se crea una nueva rama a partir del proyecto anterior para continuar con los cambios y mejoras relacionados con la búsqueda de películas. 

![Creación de nueva rama](./readmeImg/CreacionDeNuevaRama.png)

### 2. Implementar el Search Delegate como motor de búsquedas y mecanismos de visualización de resultados
El motor de búsqueda **Search Delegate** fue implementado para permitir la búsqueda eficiente de películas en la aplicación. Esta funcionalidad permite al usuario buscar títulos, ver resultados en tiempo real y optimizar la experiencia de usuario.

![Search Delegate](./readmeImg/SearchDelegate.png)

### 3. Modificar los Datasources para permitir el consumo de búsquedas
Se modificaron los datasources para que pudieran consumir los endpoints de la API de TheMovieDB relacionados con las búsquedas de películas, permitiendo obtener resultados basados en los términos introducidos por el usuario.

![Endpoint de Búsqueda](./readmeImg/EndpointDeBusqueda.png)

### 4. Modificar los Repositorios y Providers para poder vincular los resultados de la búsqueda
Los repositorios y providers fueron modificados para vincular los resultados de las búsquedas a los datos obtenidos de la API, integrando así el flujo de datos con la interfaz de usuario.

![Search Movie Provider](./readmeImg/SearchMovieProvider.png)

### 5. Implementar el endpoint de Búsquedas de acuerdo a la documentación de API de TheMovieDB
Se implementó el endpoint de búsquedas conforme a la documentación oficial de la API de **TheMovieDB**, permitiendo la consulta de películas por nombre o palabra clave.

![Modificar Datasource](./readmeImg/ModificarDatasource.png)

### 6. Implementar el envío de la petición a través de un (Debouncer) tiempo posterior al tipado de la consulta
Para mejorar el rendimiento de la búsqueda, se implementó un **debouncer**, que retrasa la consulta hasta que el usuario haya terminado de escribir, evitando múltiples peticiones innecesarias.

![Debouncer](./readmeImg/Debouncer.png)

### 7. Implementar los Streams para controlar el tipado de la escritura en la caja de búsqueda
Se utilizaron **streams** para controlar la escritura en la caja de búsqueda, gestionando el estado de la interfaz y los resultados en tiempo real.

![Stream](./readmeImg/Stream.png)

### 8. Implementar la estilización de los resultados a través de los Builders
Para mostrar los resultados de la búsqueda de manera eficiente y estéticamente agradable, se utilizó **ListView.builder** para crear y estilizar los elementos dinámicamente.

![Widgets](./readmeImg/widgets.png)

### 9. Implementar buenas prácticas para la reutilización de widgets (DRY)
Se aplicaron buenas prácticas de programación para evitar la duplicación de código (principio **DRY**), reutilizando widgets y estructuras de datos de manera modular.

![Builder](./readmeImg/Builder.png)

### 10. Testear y documentar en el repositorio nuevo o rama del proyecto
Se realizaron pruebas para verificar que la funcionalidad de búsqueda estuviera operativa, revisando tanto el rendimiento como la experiencia de usuario. A continuación se muestran pruebas visuales con los resultados de búsqueda.

#### Prueba Batman
![Prueba Batman](./readmeImg/PruebaBatman.jpg)

#### Prueba Interestelar
![Prueba Interestelar](./readmeImg/PruebaIterestelar.jpg)

---

## Conclusión

En esta práctica se integró una funcionalidad de búsqueda avanzada en la aplicación **Cinemapedia**, mejorando la experiencia del usuario al permitirle buscar películas fácilmente. Se implementaron buenas prácticas con **Flutter**, **Riverpod**, y **Search Delegate** para asegurar un rendimiento eficiente y un diseño modular.
