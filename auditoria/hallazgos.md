# Auditoría de seguridad · Autoescuela Faro

**Auditor/a:** MOMODOU LAMIN
**Autorización:** firmada por la gerencia de la Autoescuela Faro el 11/1/2027.
**Alcance:** la red de servidores, solo dos máquinas: la web (10.80.1.10) y el servidor de datos (10.80.1.20).
Caja gris: se sabe qué máquinas hay, pero no cómo están configuradas. Sin tirar servicios, sin borrar ni cambiar nada.
La plataforma de teórica (balanceadores y nodos) **no** entra: se revisa aparte.

## Pruebas

Detrás de los dos puntos, **solo el dato**: sin la orden, sin la ruta y sin explicaciones.

- A2 · Fichero con datos de alumnos que se ve en la web: alumnos-2026.csv
- A2 · Contraseña del usuario profesor en la web: volante1
- A2 · Versión del servicio que contesta sin contraseña en datos: 8.0.2

## Hallazgos

De más grave a menos (se ordenan moviendo filas enteras). La nota, con punto; la gravedad, con la palabra de su tramo.

| ID | Máquina | Qué pasa | CVSS | Gravedad |
|---|---|---|:-:|---|
| H1 | 10.80.1.20 | El servicio Redis en el puerto 6390 responde sin contraseña y permite consultar o alterar datos | 9.6 | Crítica |
| H2 | 10.80.1.10 | El usuario profesor tiene una contraseña débil (volante1) en SSH | 8.8 | Alta |
| H3 | 10.80.1.10 | La carpeta /copias/ permite listar y descargar el fichero alumnos-2026.csv sin autenticación | 6.5 | Media |
| H4 | 10.80.1.10 | Nginx expone su versión en la cabecera Server (nginx/1.26.3), facilitando buscar fallos conocidos | 5.3 | Media |

## Recomendaciones

Una por hallazgo, en una línea: qué hay que cambiar.

- H1: Configurar requirepass en redis.conf y restringir bind a la interfaz o red interna autorizada.
- H2: Cambiar la contraseña del usuario profesor por una robusta, usar clave SSH y activar Fail2ban.
- H3: Desactivar el listado de directorios (autoindex off) y mover o proteger con control de acceso la carpeta /copias/.
- H4: Configurar server_tokens off; en Nginx para ocultar la versión en las cabeceras HTTP.

## El IDS que propongo

- Dónde: De red, situado en un punto central de los servidores para vigilar el tráfico entrante y saliente de 10.80.1.10 y 10.80.1.20 sin instalar agentes en cada máquina.
- Cómo detecta: Por firmas para identificar ataques conocidos y escaneos habituales, apoyado en reglas o umbrales ante comportamientos anómalos.
- Qué hace: Empezar en modo IDS para alertar al técnico sin arriesgar cortes de servicio por falsos bloqueos, y pasar a IPS en reglas muy concretas cuando estén bien probadas.

## Resumen para la gerencia

Lo más grave es que el servidor de datos funciona sin contraseña y existe una clave débil en el acceso remoto, lo que expone información sensible de los alumnos. Un atacante podría leer o manipular datos internos o comprometer los servidores de la autoescuela. Lo primero es poner contraseñas seguras de inmediato y retirar de la web pública los ficheros de copias.