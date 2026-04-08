#!/bin/bash
export DEBIAN_FRONTEND=noninteractive

# Pre-responder el prompt de docker.io
echo "docker.io docker.io/restart boolean true" | debconf-set-selections

# Reparar dpkg si quedó interrumpido
dpkg --configure -a --force-confdef

echo "Actualizando sistema..."
apt-get update -y

echo "Instalando dependencias..."
apt-get install -y ca-certificates curl gnupg

echo "Agregando repo oficial de Docker..."
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
chmod a+r /etc/apt/keyrings/docker.gpg

echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null

apt-get update -y

echo "Instalando Docker..."
apt-get install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

systemctl enable docker
systemctl start docker

echo "Instalando HAProxy..."
apt-get install -y haproxy

systemctl enable haproxy
systemctl start haproxy

echo "Preparando proyecto..."
mkdir -p /home/vagrant/app
cp -r /home/vagrant/Miniproyecto1 /home/vagrant/app/
cd /home/vagrant/app/Miniproyecto1

echo "Levantando microservicios..."
docker compose up -d

echo "Configurando HAProxy..."
cp /home/vagrant/haproxy.cfg /etc/haproxy/haproxy.cfg
systemctl restart haproxy

echo "Maquina completamente aprovisionada"