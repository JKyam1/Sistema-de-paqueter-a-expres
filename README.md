# paqueteexpress  es un Sistema de Entregas
Una app móvil para gestionar entregas de paquetes con evidencia fotográfica y GPS.

## Las características principales son
- Login con usuario y contraseña ya predeterminados en la base de datos.
- Lista de paquetes por entregar solo 3, en total eran 5 pero se entrego uno ya el que tenia ID 2 y 3.
- Captura de foto para evidencia, en esta parte directamente ma abre lo que es mi adm. de archivos para seleccionar lo que es la imagen, mismo que hice ne la practica 9 de la app de GPS.
- GPS para ubicación de entrega
- Backend con API REST
- Base de datos MySQL

## Tecnologías usadas
**Backend:**
- FastAPI (Python)
- MySQL
- Bcrypt para contraseñas
**App móvil:**
- Flutter
- Dart
- Plugins para cámara y GPS

## Qué se necesitó tener instalado para la ejecucción del proyecto de la unidad 3:
- Python 3.8 o más nuevo, en mi caso tengo el pyhton 3.13.5, el cual me causo problemitas con algunas importaciones.
- Flutter 3.0 o superior
- MySQL en este utilizamos lo que es el shell para la creción de la base de datos.
- Un navegador chrome o edge para probar en web, en mi caso yo utilizo edge.

## Cómo hacer para que  el proyecto se ejecute:
### 1. Base de datos
Primero  pues crear la base de datos, abriendo MySQL y en el shell ir creando las tablas y los usuarios.
### 2. Backend  de la API
```bash
cd backend
# creando el entorno virtual
python -m venv venv
# activar entorno Windows
venv\Scripts\activate
# instalando lo necesario
pip install -r requirements.txt
```
Editando `database.py` y pon tu contraseña de MySQL donde dice `'password': ''` en mi caso vacía porque no tengo ocntraseña.
Iniciando ahora el servidor:
```terminal 
python main.py
```
El servidor quedará en `http://localhost:8000` porque estamos en mi lap.
### 3. App móvil
```bash
cd mobile
flutter pub get
```
Para correr en web:
```bash
flutter run -d edge
```
Para celular:
```bash
flutter run 
```
## Cómo se usa la app:

**Usuario de prueba:**
- Email: maria@paquexpress.com
- Contraseña: admin123

**Pasos para su uso:**
1. Abrimos la app e iniciamos sesión
2. Se observa lo que es la lista de paquetes asignados
3. Si damos click a "Entregar" en algún paquete
4. Se puede Tomar una foto
5. Captura tu ubicación GPS
6. Puedemos agregar notas si quieremos 
7. Click en "PAQUETE ENTREGADO"
8. Y listo, la entrega queda registrada en la base de datos.

## Estructura del proyecto
```
se creo la carpeta
paquexpress
dentro de ella se encuantran
 backend
 mobile
 README.md
Dentro de el backend:
 main.py            # API principal
 database.py        # Conexión a base de datos
 requirements.txt   # Librerías de Python
 schema.sql         # Script de la BD
Dentro de mobile esta lib y dentro de lib:
 main.dart
 screens  estan las pantallas:
  entregar_screend.dart
  login_screen.dart
  paquetes_screen.dart
 services  esta lo de servicios de la API:
  api_service.dart
 models esta lo de los modelos de datos:
  paquete.dart
  usuario.dart
 pubspec.yaml se cargan las dependencias a utilizar de flutter
```

## Seguridad
- Las contraseñas se guardan encriptadas con bcrypt
- La sesión se guarda localmente en el dispositivo
- Solo se puede ver los paquetes que se te  asignaron, no más jiji

## Base de datos
Tiene 3 tablas principales:
**usuarios** - info de los repartidores  
**paquetes** - paquetes por entregar  
**entregas** - registro de entregas con foto y GPS

Las entregas quedan vinculadas con el paquete y el usuario que la hizo :3

## Endpoints de la API
- `POST de login` - para iniciar sesión
- `GET de paquetes con usuario_id` - para ver paquetes asignados
- `POST de entregar` - para registrar una entrega
para  ver todos los endpoints en: `http://localhost:8000/docs` 

## Sensores utilizados
**Cámara:**  
Se usa para tomar foto de evidencia cuando se entrega el paquete, la foto se convierte a base64 y se guarda en la base de datos.
**GPS:**  
Captura la ubicación exacta con latitud y longitud de donde se entregó el paquete, esto ayuda a verificar que la entrega fue en el lugar correcto.