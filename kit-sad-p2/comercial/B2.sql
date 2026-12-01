

# 1. Generar claves PRIVADAS válidas para cada nodo
FW_PRIV=$(wg genkey)
ENO_PRIV=$(wg genkey)
COM_PRIV=$(wg genkey)

# 2. Generar sus respectivas claves PÚBLICAS a partir de las privadas
FW_PUB=$(echo "$FW_PRIV" | wg pubkey)
ENO_PUB=$(echo "$ENO_PRIV" | wg pubkey)
COM_PUB=$(echo "$COM_PRIV" | wg pubkey)

# 3. Reescribir automáticamente los ficheros de configuración con las claves correctas
cat << EOF > fw/wireguard/wg0.conf
[Interface]
PrivateKey = $FW_PRIV
Address = 10.66.0.1/24
ListenPort = 51820

[Peer]
# Enóloga
PublicKey = $ENO_PUB
AllowedIPs = 10.66.0.2/32

[Peer]
# Comercial
PublicKey = $COM_PUB
AllowedIPs = 10.66.0.3/32
EOF

cat << EOF > enologa/wireguard/wg0.conf
[Interface]
PrivateKey = $ENO_PRIV
Address = 10.66.0.2/32

[Peer]
PublicKey = $FW_PUB
Endpoint = 198.51.100.254:51820
AllowedIPs = 10.66.0.0/16, 172.16.10.0/24, 172.16.20.0/24
EOF

cat << EOF > comercial/wireguard/wg0.conf
[Interface]
PrivateKey = $COM_PRIV
Address = 10.66.0.3/32

[Peer]
PublicKey = $FW_PUB
Endpoint = 198.51.100.254:51820
AllowedIPs = 172.16.10.0/24, 172.16.20.0/24, 10.66.0.0/16
EOF