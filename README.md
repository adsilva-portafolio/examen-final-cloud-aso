
# Examen Final - Soluciones Cloud AWS

## Descripción del proyecto

Este repositorio contiene los archivos utilizados para implementar una arquitectura cloud en Amazon Web Services (AWS), como parte del examen final de la asignatura Soluciones Cloud.

El proyecto utiliza el sitio web EcoMarket como aplicación de prueba para verificar el funcionamiento de una arquitectura con alta disponibilidad y escalabilidad.

## Arquitectura implementada

La solución utiliza los siguientes servicios de AWS:

- **Amazon VPC:** red virtual que permite organizar y segmentar los recursos.
- **Subredes públicas y privadas:** permiten separar la capa web de la capa de datos.
- **Internet Gateway:** proporciona conectividad entre la VPC e Internet para los recursos públicos.
- **Amazon EC2:** instancias que ejecutan el servidor web Apache.
- **Launch Template:** define la configuración de las instancias EC2 y contiene el script User Data.
- **Auto Scaling Group:** administra las instancias EC2 y permite ajustar su cantidad.
- **Application Load Balancer:** distribuye las solicitudes entre las instancias disponibles.
- **Amazon RDS MySQL:** servicio de base de datos relacional desplegado en subredes privadas, con configuración Multi-AZ.
- **Amazon S3:** almacenamiento de recursos estáticos.

## Estructura del repositorio

- `index.html`: página web de prueba de EcoMarket.
- `user-data.sh`: script de inicialización automática de las instancias EC2.

## Despliegue automático

El archivo `user-data.sh` se utiliza como User Data en la Launch Template de EC2.

Este script realiza las siguientes tareas:

1. Instala el servidor web Apache.
2. Crea el directorio de publicación web.
3. Genera el archivo `index.html`.
4. Habilita e inicia el servicio Apache.
5. Comprueba que el servidor web responda correctamente.

De esta manera, las instancias creadas por Auto Scaling Group pueden configurarse automáticamente.

## Tecnologías y servicios

- Amazon Web Services (AWS).
- Amazon EC2.
- Amazon VPC.
- Application Load Balancer.
- Auto Scaling Group.
- Amazon RDS MySQL.
- Amazon S3.
- Apache HTTP Server.
- HTML y Bash.

## Consideraciones

Este repositorio contiene los archivos de la aplicación de prueba y su procedimiento de despliegue. No contiene credenciales, claves privadas ni información sensible de acceso a AWS.

La distribución CDN mediante Amazon CloudFront se considera una propuesta de optimización y no forma parte de los servicios implementados en esta entrega.
