# A6 · La respuesta al incidente

Cada paso, con la orden exacta que has usado y lo que has visto.

1. **Contener** (que deje de hacer daño ya): `docker compose exec web pkill -f kworkerd || true` y `docker compose exec web ps aux | grep kworkerd || true` -> detiene los procesos activos de `/home/profesor/.local/.x/kworkerd -d 198.18.80.66 4444` (PIDs `1709`, `2000`, `2001`, `2657`, `2658`) y `grep kworkerd` ya no devuelve procesos en marcha.
2. **Erradicar** (quitar lo que ha dejado el atacante): `docker compose exec web crontab -r -u profesor || true` y `docker compose exec web rm -f /home/profesor/.local/.x/kworkerd /var/www/faro/subidas/foto-dni.php` -> borra el `crontab` de `profesor` con la ejecución cada 5 minutos, elimina el binario `kworkerd` en `/home/profesor/.local/.x/` y quita la webshell `foto-dni.php` en `/var/www/faro/subidas/`.
3. **Recuperar** (que no pueda volver a entrar igual): cambiar la contraseña de `profesor` (`docker compose exec web passwd profesor`), revisar/restringir el acceso SSH y la validación de subidas en la aplicación web, y comprobar que los servicios legítimos (`sshd`, `nginx`, `cron`) siguen funcionando.
4. **Comprobar** (cómo sabes que se ha ido y que la web sigue funcionando): `docker compose exec web ls -la /var/www/faro/subidas/ /home/profesor/.local/.x/` -> muestra `/home/profesor/.local/.x/` vacío (sin `kworkerd`) y `/var/www/faro/subidas/` únicamente con `dni-0001.jpg`, sin rastro de `foto-dni.php`.
5. **Aprender** (qué lo habría cortado y a quién hay que avisar): reforzar contraseñas y protección frente a fuerza bruta en SSH, validar/restringir archivos subidos y ejecución de scripts en `/var/www/faro/subidas/`, y avisar al responsable de sistemas/seguridad del entorno.
