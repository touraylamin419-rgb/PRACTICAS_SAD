# A6 · Línea temporal del incidente · horas en UTC

| Hora (UTC) | Qué pasa | De dónde sale |
|---|---|---|
| `2027-01-01 19:02:15` | Primer intento fallido por SSH contra `root` desde `198.18.80.66` (puerto `45318`) | `/var/log/auth.log` (`Failed password for root`, `198.18.80.66`) |
| `2027-01-01 19:02:25` | Comienza la fuerza bruta por SSH contra `profesor` desde `198.18.80.66` | `/var/log/auth.log` (`Failed password for profesor`, `198.18.80.66`) |
| `2027-01-01 19:02:32` | Primera entrada correcta como `profesor` desde `198.18.80.66` (puerto `40156`) | `/var/log/auth.log` (`Accepted password for profesor`, `198.18.80.66`) |
| `2027-01-01 19:02` | Creación de la webshell `foto-dni.php` en `/var/www/faro/subidas/` | `evidencias-a5/web-subidas.txt` y copia en `evidencias-a5/` |
| Sin hora exacta en `auth.log` | Primer uso de la webshell mediante parámetro `cmd=` | `access.log` / `evidencias-a5/web-foto-dni.php.txt` |
| `2027-01-01 19:05:01` | Sesión `CRON` abierta para `profesor` asociada a la persistencia de `kworkerd` (`198.18.80.66:4444`) | `/var/log/auth.log` (`CRON`) y `web-crontab-profesor.txt` |

Lo que no lleva hora (y por qué): `crontab` no registra cuándo se modificó la tarea, `ss` indica conexiones abiertas en el momento de consultar pero no desde cuándo existen, y los comandos ejecutados dentro de la sesión o mediante `cmd=` no quedan todos con marca temporal exacta en `auth.log`.
