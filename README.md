# Carlos Armando Aranda Hernandez - 220526
## Practica 07: Implementación de Actores que participan en las Películas (Movie Actors)

(10 Firmas)

El estudiante continuará con el desarrollo del Proyecto de Clase, la aplicación móvil de **Cinemapedia**, incorporando la funcionalidad de mostrar los detalles de una película elegida de la página principal que contiene los listados de películas por criterio, creando una vista que incluya el poster, título, calificación, descripción y la lista de los actores participantes.

## Actividades:

### 1. Clonar el Proyecto anterior y concentrarlo en un nuevo, o crear el ramal pertinente de la Práctica 07
En este paso, en lugar de crear un nuevo repositorio, se optó por trabajar dentro del mismo repositorio, creando una nueva rama para continuar con la implementación de esta práctica.

![Nueva Rama](./readmeImg/NuevaRama(Practica_07).png)

### 2. Crear la Entidad y Modelo de Actores
Se crea el modelo de la entidad `Actor`, el cual contiene los campos necesarios como id, nombre, ruta del perfil y el personaje que interpretan. Este modelo es esencial para almacenar la información de los actores en la aplicación.

![Entidad Actor](./readmeImg/entidadActor.png)

### 3. Implementar los cambios en los Datasource para poder consumir los endpoints relacionados a Actores
Se realizaron los cambios correspondientes en los datasources para integrar los endpoints que proporcionan la información de los actores a partir de la API externa. El código implementa las solicitudes adecuadas para obtener esta información.

![ActorDatasource](./readmeImg/ActorDatasource.png)

### 4. Implementar los cambios en los Mappers para poder deserializar los campos del modelo Actor
El `ActorMapper` se encargará de convertir los datos obtenidos desde la API en objetos `Actor`, permitiendo que la aplicación pueda mostrar la información de manera correcta.

![ActorMapper](./readmeImg/ActorMaper.png)

### 5. Implementar los cambios en los Providers utilizando Riverpod en su v.3
Se implementa el estado de la aplicación usando Riverpod, versión 3, para gestionar los datos relacionados con los actores de las películas y permitir su acceso en los diferentes widgets de la app.

![Riverpod3](./readmeImg/Riverpod3.png)

### 6. Implementar los cambios en el GoRouter, para poder desplegar las vistas consecuentes
Se actualizaron las rutas en el `GoRouter` para que cuando un usuario seleccione una película, se le muestre una pantalla con los detalles, incluyendo los actores que participaron en la misma.

![GoRouter](./readmeImg/goRouter.png)

### 7. Implementar los elementos visuales para presentar los datos detalles de la película
El diseño de la interfaz se ajusta para mostrar correctamente los detalles de la película, incluyendo su poster, título, calificación, descripción, y la lista de géneros asociados a la misma.

![Detalles Zootopia](./readmeImg/detallesZotopia.jpg)

### 8. Implementar los elementos visual para presentar los datos de los actores
Además de los detalles de la película, se presenta una lista de los actores participantes, mostrando sus imágenes, nombres y personajes.

![Actores de Voz Zootopia](./readmeImg/Actores(Voz)Zootopia.jpg)

### 9. Testear la aplicación obtenida
Se realizaron pruebas para verificar que los datos de la película y los actores se mostraran correctamente en la pantalla de detalles. El proceso incluyó la validación de la correcta integración de la API y la presentación visual de la información.

![Home Screen](./readmeImg/home_screen.jpg)
![Detalles Zootopia](./readmeImg/detallesZotopia.jpg)
![Actores de Voz Zootopia](./readmeImg/Actores(Voz)Zootopia.jpg)
![Home Screen Series](./readmeImg/HomeSeries.jpg)
![Detalles Series](./readmeImg/DetallesSeries.jpg)
![Actores Series](./readmeImg/ActoresSeries.jpg)

### Conclusión
Con esta práctica se integró una nueva funcionalidad al proyecto **Cinemapedia**, mostrando detalles completos de las películas y sus actores. Se utilizó Riverpod para la gestión del estado y GoRouter para la navegación entre pantallas.

