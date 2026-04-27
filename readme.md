============================================================
ZERNYX LOG INSPECTOR
============================================================

Desarrollo realizado por Matías Frutos a través de ZERNYX.

------------------------------------------------------------
DESCRIPCIÓN
------------------------------------------------------------

ZERNYX Log Inspector es una herramienta técnica desarrollada en Perl
para analizar archivos de logs y generar reportes automáticos.

El objetivo del proyecto es facilitar la revisión de archivos .log o .txt,
detectando eventos relevantes como errores, advertencias, información
general y direcciones IP.

Esta herramienta está pensada para soporte técnico, mantenimiento IT,
auditoría básica de sistemas, revisión de servicios, cámaras IP, servidores,
equipos de red y diagnósticos operativos.

------------------------------------------------------------
OBJETIVO DEL PROYECTO
------------------------------------------------------------

Reducir el tiempo de análisis manual de logs y transformar información
técnica desordenada en un reporte claro, legible y útil para diagnóstico.

El sistema permite obtener rápidamente:

- Estado general del log analizado.
- Cantidad total de líneas procesadas.
- Cantidad de errores detectados.
- Cantidad de advertencias detectadas.
- Cantidad de eventos informativos.
- Direcciones IP encontradas.
- Líneas relevantes para revisión técnica.
- Reporte final generado automáticamente.

------------------------------------------------------------
TECNOLOGÍA UTILIZADA
------------------------------------------------------------

Lenguaje principal:

- Perl

Sistema operativo recomendado:

- Windows 10 / Windows 11
- También puede ejecutarse en Linux o macOS si Perl está instalado.

Perl recomendado para Windows:

- Strawberry Perl

------------------------------------------------------------
ESTRUCTURA DEL PROYECTO
------------------------------------------------------------

ZERNYX-Log-Inspector/
|
|-- logs/
|   |-- ejemplo.log
|
|-- reports/
|   |-- reporte_ejemplo_YYYYMMDD_HHMMSS.txt
|
|-- log_inspector.pl
|
|-- README.txt

------------------------------------------------------------
DESCRIPCIÓN DE CARPETAS Y ARCHIVOS
------------------------------------------------------------

logs/

Carpeta donde se colocan los archivos .log o .txt que serán analizados.

Ejemplo:

logs/ejemplo.log


reports/

Carpeta donde se generan automáticamente los reportes técnicos.

Ejemplo:

reports/reporte_ejemplo_20260427_125245.txt


log_inspector.pl

Archivo principal del proyecto.
Contiene la lógica de lectura, análisis y generación del reporte.


README.txt

Documentación del proyecto.

------------------------------------------------------------
REQUISITOS
------------------------------------------------------------

Para ejecutar este proyecto se necesita tener Perl instalado.

En Windows se recomienda instalar Strawberry Perl.

Sitio oficial:

https://strawberryperl.com/

Luego de instalar Perl, se puede verificar la instalación ejecutando:

perl -v

Si Windows no reconoce el comando perl, se puede ejecutar usando la ruta
completa del ejecutable:

C:\Strawberry\perl\bin\perl.exe -v

------------------------------------------------------------
INSTALACIÓN EN WINDOWS
------------------------------------------------------------

Opción recomendada usando winget:

winget install StrawberryPerl.StrawberryPerl -e --accept-package-agreements --accept-source-agreements

Luego cerrar y volver a abrir PowerShell o Visual Studio Code.

Verificar instalación:

perl -v

En caso de que no funcione el comando perl, usar:

C:\Strawberry\perl\bin\perl.exe -v

------------------------------------------------------------
EJECUCIÓN DEL PROYECTO
------------------------------------------------------------

Ubicarse en la carpeta raíz del proyecto:

cd C:\Users\matia\Documents\Tool\ZERNYX-Log-Inspector

Ejecutar el análisis:

perl log_inspector.pl logs/ejemplo.log

Si Perl no está agregado al PATH, ejecutar:

C:\Strawberry\perl\bin\perl.exe log_inspector.pl logs/ejemplo.log

------------------------------------------------------------
EJEMPLO DE ARCHIVO LOG
------------------------------------------------------------

Archivo:

logs/ejemplo.log

Contenido de ejemplo:

[2026-04-27 10:00:01] INFO Sistema iniciado correctamente
[2026-04-27 10:01:15] INFO Conexion establecida desde 192.168.1.25
[2026-04-27 10:03:20] WARNING Disco principal al 85%
[2026-04-27 10:05:44] ERROR No se pudo conectar con la camara 192.168.1.80
[2026-04-27 10:06:12] INFO Usuario tecnico conectado desde 10.0.0.15
[2026-04-27 10:08:33] WARN Latencia elevada en red interna
[2026-04-27 10:11:02] ERROR Servicio de backup detenido inesperadamente
[2026-04-27 10:12:55] INFO Proceso finalizado

------------------------------------------------------------
SALIDA ESPERADA EN CONSOLA
------------------------------------------------------------

Al ejecutar el sistema, se mostrará un resumen similar a este:

============================================================
 ZERNYX Log Inspector
============================================================
 Archivo analizado : logs/ejemplo.log
 Estado general    : CRITICO
 Total de lineas   : 8
 Errores           : 2
 Advertencias      : 2
 IPs detectadas    : 3
------------------------------------------------------------
 Reporte generado:
 reports/reporte_ejemplo_20260427_125245.txt
============================================================

------------------------------------------------------------
REPORTE GENERADO
------------------------------------------------------------

El sistema genera un archivo .txt dentro de la carpeta reports.

Ejemplo:

reports/reporte_ejemplo_20260427_125245.txt

El reporte incluye:

- Archivo analizado.
- Fecha de análisis.
- Estado general.
- Resumen ejecutivo.
- IPs detectadas.
- Errores encontrados.
- Advertencias encontradas.
- Líneas relevantes.

------------------------------------------------------------
ESTADOS DEL ANÁLISIS
------------------------------------------------------------

El sistema clasifica el estado general del log de la siguiente manera:

OK

No se detectaron errores ni advertencias.


REVISAR

Se detectaron advertencias, pero no errores críticos.


CRITICO

Se detectó al menos un error dentro del archivo analizado.

------------------------------------------------------------
FUNCIONALIDADES PRINCIPALES
------------------------------------------------------------

- Lectura de archivos .log o .txt.
- Conteo total de líneas.
- Detección de errores mediante la palabra ERROR.
- Detección de advertencias mediante WARNING, WARN o ADVERTENCIA.
- Detección de eventos INFO.
- Detección de direcciones IP.
- Validación básica de direcciones IP.
- Eliminación de IPs duplicadas en el reporte.
- Generación automática de reportes técnicos.
- Clasificación del estado general.
- Salida por consola.
- Reporte persistente en carpeta reports.

------------------------------------------------------------
CASOS DE USO
------------------------------------------------------------

Este proyecto puede utilizarse para:

- Soporte técnico.
- Diagnóstico de sistemas.
- Revisión de logs de servidores.
- Revisión de logs de cámaras IP.
- Revisión de logs de NVR/DVR.
- Auditoría básica de eventos.
- Mantenimiento preventivo.
- Control de servicios.
- Revisión de errores recurrentes.
- Generación de evidencia técnica para informes.

------------------------------------------------------------
EJEMPLOS DE USO REAL
------------------------------------------------------------

Caso 1: Cámara IP sin conexión

El log contiene:

ERROR No se pudo conectar con la camara 192.168.1.80

El sistema detecta:

- Evento crítico.
- Dirección IP involucrada.
- Línea exacta del problema.
- Estado general CRITICO.


Caso 2: Disco con poco espacio

El log contiene:

WARNING Disco principal al 85%

El sistema detecta:

- Advertencia.
- Necesidad de revisión preventiva.
- Estado general REVISAR si no existen errores.


Caso 3: Sistema funcionando correctamente

El log contiene solamente eventos INFO.

El sistema detecta:

- Sin errores.
- Sin advertencias.
- Estado general OK.

------------------------------------------------------------
COMANDOS ÚTILES
------------------------------------------------------------

Verificar versión de Perl:

perl -v

Ejecutar proyecto:

perl log_inspector.pl logs/ejemplo.log

Ejecutar proyecto con ruta completa de Perl:

C:\Strawberry\perl\bin\perl.exe log_inspector.pl logs/ejemplo.log

Ver contenido del log desde PowerShell:

Get-Content logs/ejemplo.log

Listar reportes generados:

Get-ChildItem reports

Abrir carpeta de reportes:

explorer reports

------------------------------------------------------------
PROBLEMAS FRECUENTES
------------------------------------------------------------

Error:

perl : El término 'perl' no se reconoce como nombre de un cmdlet...

Causa:

Perl no está instalado o no está agregado al PATH de Windows.

Solución:

Usar la ruta completa:

C:\Strawberry\perl\bin\perl.exe log_inspector.pl logs/ejemplo.log


Error:

Can't open perl script "log_inspector.pl": No such file or directory

Causa:

La terminal está ubicada en una carpeta incorrecta, por ejemplo dentro de reports.

Solución:

Volver a la raíz del proyecto:

cd ..

Y ejecutar nuevamente:

perl log_inspector.pl logs/ejemplo.log


Resultado con 0 líneas procesadas:

Causa:

El archivo logs/ejemplo.log está vacío o mal guardado.

Solución:

Verificar contenido:

Get-Content logs/ejemplo.log

------------------------------------------------------------
MEJORAS FUTURAS
------------------------------------------------------------

Posibles mejoras para una versión PRO:

- Generación de reporte HTML.
- Interfaz visual con JavaScript.
- Dashboard de resultados.
- Gráficos de errores y advertencias.
- Análisis de múltiples archivos al mismo tiempo.
- Exportación a PDF.
- Configuración de palabras clave personalizadas.
- Detección de fechas y horarios.
- Filtro por rango de fechas.
- Historial de reportes.
- Logo y branding ZERNYX.
- Modo oscuro.
- Empaquetado como ejecutable.
- Instalador para Windows.

------------------------------------------------------------
VERSIÓN
------------------------------------------------------------

Versión inicial:

1.0.0

Estado:

Funcional / Base técnica inicial

------------------------------------------------------------
AUTOR
------------------------------------------------------------

Creado por:

Matías Frutos

Proyecto:

ZERNYX

------------------------------------------------------------
LICENCIA
------------------------------------------------------------

Uso libre para fines educativos, técnicos y de desarrollo interno.

------------------------------------------------------------
FIN DEL README
------------------------------------------------------------