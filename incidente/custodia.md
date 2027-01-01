# A5 · Cadena de custodia · Autoescuela Faro

**Quién recoge:** vboxuser · **Dónde:** la máquina web (198.18.80.10 / 10.80.1.10) · **Cómo:** `docker compose exec web ...` redirigido a `evidencias-a5/` y cálculo de huellas con `sha256sum evidencias-a5/* > evidencias-a5/hashes-sha256.txt`

| Evidencia | De dónde sale | Hora de la copia (UTC) | SHA-256 | Quién la tiene |
|---|---|---|---|---|
| `evidencias-a5/web-auth.log.txt` | `web:/var/log/auth.log` | 19:07 | `2a1d09b04ff01d1bb12b6be9712206ca8bc85b72b0ba44f881bda20018a78434` | vboxuser |
| `evidencias-a5/web-crontab-profesor.txt` | `web:crontab -l -u profesor` | 19:08 | `ca5c95b8633958750f7ad9ee08bc5eefc6bb29fe9c8874d6d84896f4ffc038f9` | vboxuser |
| `evidencias-a5/web-foto-dni.php.txt` | `web:/var/www/faro/subidas/foto-dni.php` | 19:09 | `7f132cd3059416d61807d2cf4dfdda86ef73d092213eb0f3a3dcb3d1fce9868b` | vboxuser |
| `evidencias-a5/web-persistencia-dir.txt` | `web:/home/profesor/.local/.x` | 19:08 | `2c1b18d94237b404cf004f75f8ba589e5919da71ab5520de2a8d05efbaf2c3d1` | vboxuser |
| `evidencias-a5/web-procesos.txt` | `web:ps aux` | 19:05 | `514aac696d1d0c57782676a4943fa7458f2cb1601ce78ef03a786168cd78af7f` | vboxuser |
| `evidencias-a5/web-sesiones.txt` | `web:w` | 19:05 | `b7c7efcbc5ee206df9a5f3b2dc876442ede73b6fc35b2a915ed55b322c70d3a2` | vboxuser |
| `evidencias-a5/web-sockets.txt` | `web:ss -tulnp` | 19:05 | `e1b79630f40f2d49ea788d1b96b4befd517b682129d30956c6ce1851a404d324` | vboxuser |
| `evidencias-a5/web-subidas.txt` | `web` (`find / -path "*subidas*" -ls`) | 19:08 | `5b1d77230f62c98c3644703f8dbb9395c65ff9d5067e32c0a5a39b637f526fc6` | vboxuser |

Comprobación: `sha256sum -c evidencias-a5/hashes-sha256.txt` -> devuelve `OK` en los 8 archivos.
