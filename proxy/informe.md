# A8 · Una mañana en la secretaría (el informe de GoAccess: proxy/informe.html)

Los números cambian cada vez que se lanza `trafico`: escribe los tuyos.

- Peticiones en total: 82 en el informe de GoAccess (84 en `access.log` contando las dos comprobaciones finales).
- Quién ha navegado más: `ana` (34 peticiones frente a 17 de `luis`, visto en el panel **Remote User** de GoAccess).
- Cuántas peticiones ha prohibido el proxy (403) y a qué sitios: 25 peticiones bloqueadas (10 a `http://apuestas.test/`, 7 a `http://www.redsocial.test/`, 6 a `http://cursos.test/rotondas.mp4`, 1 a `http://cursos.test/adelantar.MKV` y 1 a `http://cursos.test/`).
- La web más pedida: `http://dgt.test/` (22 peticiones).
- Lo que le dirías a la gerencia (tres frases; piensa también en que el registro dice quién navega): El proxy está funcionando correctamente, ya que la mayoría del tráfico se dirige a webs de trabajo como la DGT y se han bloqueado 25 intentos de acceso a sitios prohibidos o vídeos. Además, el aula de teórica queda limitada automáticamente a las páginas educativas permitidas mediante el modo transparente, sin necesidad de configurar cada ordenador. Por último, como el registro identifica qué usuario visita cada web y eso es un dato personal según el RGPD, se debe informar al personal de que la navegación se registra y no conservar estos logs más tiempo del necesario.
