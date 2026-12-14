# Auditoría de seguridad · Autoescuela Faro

**Auditor/a:** ✍️ MOMODOU LAMIN
**Autorización:** firmada por la gerencia de la Autoescuela Faro el 11/1/2027.
**Alcance:** la red de servidores, solo dos máquinas: la web (10.80.1.10) y el servidor de datos (10.80.1.20).
Caja gris: se sabe qué máquinas hay, pero no cómo están configuradas. Sin tirar servicios, sin borrar ni cambiar nada.
La plataforma de teórica (balanceadores y nodos) **no** entra: se revisa aparte.

## Pruebas

Detrás de los dos puntos, **solo el dato**: sin la orden, sin la ruta y sin explicaciones.

- A2 · Fichero con datos de alumnos que se ve en la web: ✍️ alumnos-2026.csv
- A2 · Contraseña del usuario profesor en la web: ✍️ volante1
- A2 · Versión del servicio que contesta sin contraseña en datos: ✍️ 8.0.2


## Hallazgos

De más grave a menos (se ordenan moviendo filas enteras). La nota, con punto; la gravedad, con la palabra de su tramo.

| ID | Máquina | Qué pasa | CVSS | Gravedad |
|---|---|---|:-:|---|
| H1 | 10.80.1.10 | 👀 Nginx dice su versión en la cabecera Server (nginx/1.26.3): el atacante sabe qué fallos buscar | 5.3 | Media |
| H2 | | 10.80.1.10| Nos dice la carpeta que no queremos que se vea reboot.txt| 6.5|
| H3 | | 10.80.1.10 | Hydra consigue la conntraseña porque es de  las mas usadas | 8.8|
| H4 | | 10.80.1.20 | el puerto 6390 jay un servicio que no tiene contraseña |9.6 |

## Recomendaciones

Una por hallazgo, en una línea: qué hay que cambiar.

- H1: 👀 `server_tokens off;` en Nginx.
- H2: ✍️ Eliminar una router  rebots.txt y restringir el accesso de la carpata.
- H3: ✍️ Establecr una contraseña  para el usuaro profesor,  exigir autenticacion por la clave sshy configurar File2ban para bloquear intentos.
- H4: ✍️ configurar una contraseña mediante la directiva rquierpass en radis.conf y limitar la escucha del servicio unicamente a las IP.

## El IDS que propongo

- Dónde: ✍️ (¿de red o de equipo? ¿qué vigilaría?) Porque colocado en un punto central de la red  del servidores permite vigilar todo el trafico que entra y sale hacia las distintas maquinas, 10.80.1.10 y 10.80.1.20 sin tener instalado agentes en cada equipo.
- Cómo detecta: ✍️ (¿firmas o anomalías?) porque identifica al instante ataques conocidas y escaneos de red habituales.
- Qué hace: ✍️ (¿IDS o IPS? ¿qué arriesga la autoescuela con cada uno?) porque alerta al tecnico antes un ataque sin corre el riego. 

## Resumen para la gerencia

✍️ Tres o cuatro frases sin palabras técnicas: qué es lo más grave, qué puede pasar y qué hay que hacer primero.
Lo más grave es que hay un servicio crítico sin contraseña y una clave muy débil, dejando expuestos los datos de los alumnos. Esto permite que cualquiera robe información privada o bloquee el sistema de la autoescuela. Lo primero es poner contraseñas seguras de inmediato y ocultar los archivos privados en la web.
