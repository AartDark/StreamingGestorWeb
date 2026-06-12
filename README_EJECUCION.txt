GA7-220501096-AA2-EV02 - Módulos de software codificados y probados
Aprendiz: Carlos Eliecer Ramirez Romero
Proyecto: StreamingGestor - Sistema de Gestión de Cuentas de Servicios de Streaming

CONTENIDO DE LA ENTREGA
1. Carpeta del proyecto NetBeans/Maven: StreamingGestorWeb
2. Script de base de datos: StreamingGestorWeb/database/streaminggestor.sql
3. Archivo de enlace de repositorio: ENLACE_REPOSITORIO.txt

REQUISITOS
- NetBeans con soporte Maven.
- Apache Tomcat 9 o servidor compatible con Java Servlet 4.
- MySQL Server.
- Java JDK 8 o superior.

PASOS PARA EJECUTAR
1. Crear la base de datos ejecutando database/streaminggestor.sql en MySQL.
2. Revisar usuario y contraseña de la base de datos en:
   src/main/java/com/streaminggestor/config/ConexionBD.java
   Por defecto se usa usuario root y contraseña vacía.
3. Abrir la carpeta StreamingGestorWeb en NetBeans.
4. Limpiar y construir el proyecto.
5. Ejecutar en Tomcat.

USUARIO DE PRUEBA
Correo: admin@streaminggestor.com
Contraseña: admin123

FUNCIONALIDADES IMPLEMENTADAS
- Página principal diseñada con Materialize.
- Acceso con usuario y contraseña validando credenciales en MySQL.
- Registro de usuario validando duplicidad por correo.
- Recuperación de contraseña simulada.
- Registro de clientes validando duplicidad por cédula y correo.
- Consulta/listado de clientes y servicios.
- Registro del proceso principal del proyecto: suscripciones de streaming.
- Uso de métodos GET y POST.
- Uso de JSP y servlets.
