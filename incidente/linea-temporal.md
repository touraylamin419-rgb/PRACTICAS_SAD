# A6 · Línea temporal del incidente · horas en UTC (las de los registros de la web)

| Hora (UTC) | Qué pasa | De dónde sale |
|---|---|---|
| `19:02:30` | Primeros intentos fallidos / fuerza bruta por SSH contra `profesor` desde `198.18.80.66` (`2027-01-01`) | `evidencias-a5/web-auth.log.txt` |
| `19:02:32` | Primera entrada correcta como `profesor` desde `198.18.80.66` (puerto `40156`), seguida de otra sesión aceptada a `19:02:36` (puerto `57526`) | `evidencias-a5/web-auth.log.txt` |
| `19:02` | Se crea la webshell `/var/www/faro/subidas/foto-dni.php` | `evidencias-a5/web-subidas.txt` |
| Sin hora exacta en `auth.log` (tras `19:02`) | Primera orden ejecutada a través de la webshell (`?cmd=`) | `evidencias-a5/web-foto-dni.php.txt` y alertas del SIEM |
| `19:05:01` | Se abre sesión de `CRON` para `profesor` | `evidencias-a5/web-auth.log.txt` y `web-crontab-profesor.txt` |
| `19:05` – `19:09` | Recogida de evidencias volátiles, persistencia, webshell y hashes SHA-256 | `evidencias-a5/` (`ls -lh` y `hashes-sha256.txt`) |

Lo que no lleva hora (y por qué): no consta con marca de tiempo detallada en `web-auth.log.txt` el instante exacto de la primera orden enviada por `?cmd=` a la webshell ni cada comando ejecutado tras abrir sesión, y en `web-subidas.txt` el archivo `foto-dni.php` figura solo a nivel de minuto (`19:02`).
