# Failover y alta disponibilidad con Keepalived (A10)

## 1. Estado normal
- `lb1` (prioridad 150) actúa como `MASTER` y tiene la IP virtual `198.18.80.100` en la interfaz `internet`.
- `lb2` (prioridad 100) actúa como `BACKUP` con `advert_int 1`.

## 2. Pruebas de failover
- **Fallo de HAProxy en `lb1` (`pkill haproxy`):** `vrrp_script chk_haproxy` falla, aplica `weight -60` (prioridad efectiva 90 < 100) y `lb2` pasa a `MASTER` tomando `198.18.80.100`.
- **Parada y arranque de `lb1` (`docker compose stop lb1` / `start lb1`):** al detener `lb1`, `lb2` asume el rol `MASTER`; al arrancar `lb1` de nuevo, recupera `198.18.80.100/24`.

## 3. Tiempo de failover y fórmula
- **Cálculo teórico:** `3 × 1 + (256 − 100) / 256 × 1 = 3,61 s`.
- **Medición con cronómetro:** resta entre la hora del primer `200` tras el corte y la del último `200` antes del corte.

## 4. Cómo ver quién es MASTER
- Revisando la IP virtual con `ip -br -4 addr show internet` (quien tenga `198.18.80.100/24` en `internet`).
- Revisando los registros de Keepalived (`Entering MASTER STATE` / `Entering BACKUP STATE`).
