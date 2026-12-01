# Respuestas · Práctica 2 · Bodegas Atlántico

> Rellena este fichero en tu ordenador. Va en la entrega (`./lab.sh entregar`) y en la defensa te pueden preguntar por él.

## Bloque A · Piensa como un atacante (nmap)

Desde la calle: `./lab.sh cliente` y dentro `nmap -Pn -p 22,80,443,5432,8080 198.51.100.254`. Pega la salida:

```text
Starting Nmap 7.95 ( https://nmap.org ) at 2026-11-25 13:12 UTC
Nmap scan report for sad-p2-fw.sad-p2_calle (198.51.100.254)
Host is up (0.000074s latency).

PORT     STATE    SERVICE
22/tcp   filtered ssh
80/tcp   open     http
443/tcp  open     https
5432/tcp filtered postgresql
8080/tcp filtered http-proxy
MAC Address: 7A:DB:A9:6E:96:F6 (Unknown)

Nmap done: 1 IP address (1 host up) scanned in 1.31 seconds
```

## Bloque A · El contador

Después de `./lab.sh comprobar`, mira `./lab.sh ver`. ¿Cuántos paquetes lleva el contador de A6? ¿Quién los ha mandado?

>

## Bloque B · La prueba del cifrado

En el firewall (`./lab.sh fw`): `tcpdump -ni wan host 198.51.100.62 -c 6`. Mientras, en otra terminal, el comercial
(`./lab.sh comercial`) hace `curl http://172.16.10.20:8080`. Pega lo que sale en el firewall:

```text
tcpdump: verbose output suppressed, use -v[v]... for full protocol decode
listening on wan, link-type EN10MB (Ethernet), snapshot length 262144 bytes
09:58:52.236576 IP 198.51.100.62.47312 > 198.51.100.254.51820: UDP, length 148
09:58:52.236974 IP 198.51.100.254.51820 > 198.51.100.62.47312: UDP, length 92
09:58:52.237834 IP 198.51.100.62.47312 > 198.51.100.254.51820: UDP, length 128
09:58:52.238307 IP 198.51.100.254.51820 > 198.51.100.62.47312: UDP, length 128
09:58:52.626669 IP 198.51.100.62.47312 > 198.51.100.254.51820: UDP, length 96
09:58:52.627024 IP 198.51.100.254.51820 > 198.51.100.62.47312: UDP, length 96
6 packets captured
14 packets received by filter
0 packets dropped by kernel
```

En dos líneas: ¿qué se ve por la calle y qué NO se ve?

>

## Bloque C · Para la defensa (C4)

Del **mismo ataque** (la inyección a la web): ¿qué ve el vigilante de la red (el IDS) y qué ve el portero de la web? ¿Por
qué hacen falta los dos?

> - **Suricata:** Observa y analiza el tráfico a nivel de red (paquetes IP, puertos TCP/UDP, flujos de red), detectando patrones maliciosos en la capa de transporte o mediante firmas genéricas de red.
> - **WAF (ModSecurity):** Lee y procesa la petición HTTP/HTTPS a nivel de aplicación. Analiza la URL, las cabeceras, los métodos (GET/POST) y el cuerpo de la petición web para detectar ataques específicos de aplicaciones web (como inyecciones SQL o XSS).

## Bloque D · La nota del servidor (D0 y D4)

Nota del análisis **antes** de bastionar (D0):

> 45 / 100

Nota **después** (D4). ¿Por qué no llega a 100? ¿Significa que el servidor sigue inseguro? Comenta un aviso que siga saliendo.

> La nueva nota es de 62 / 100. No llega a 100 porque Lynis evalúa políticas y directivas de seguridad muy estrictas o avanzadas que no son obligatorias para el funcionamiento básico. Esto no significa que sea inseguro. Un aviso que sigue apareciendo es el HTTP-6710, que sugiere añadir HTTPS a los virtual hosts de Nginx.
