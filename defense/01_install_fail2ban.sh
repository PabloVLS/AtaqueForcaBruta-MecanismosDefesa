#!/bin/bash
# =============================================================================
# SCRIPT DE DEFESA - Instalação e Configuração do Fail2ban
# Disciplina: Segurança da Informação
# Execute na VM Vítima (Ubuntu Server) como root
# Efeito: Bloqueia o IP do atacante após 3 tentativas falhas por 10 minutos
# =============================================================================

echo "=============================================="
echo " DEFESA 1 — CONFIGURAÇÃO DO FAIL2BAN"
echo "=============================================="

# Instalar Fail2ban
apt update -y && apt install -y fail2ban
echo "[+] Fail2ban instalado"

# -------------------------------------------------
# Criar jail customizada para SSH
# -------------------------------------------------
cat > /etc/fail2ban/jail.local << 'JAILEOF'
[DEFAULT]
# Tempo de banimento: 10 minutos (600 segundos)
bantime  = 600
# Janela de observação: 2 minutos
findtime = 120
# Máximo de tentativas antes do ban
maxretry = 3
# Backend de log
backend = systemd

[sshd]
enabled  = true
port     = ssh
filter   = sshd
logpath  = /var/log/auth.log
maxretry = 3
bantime  = 600
findtime = 120

# Notificação no log quando banir
action = %(action_mwl)s
JAILEOF

echo "[+] Arquivo /etc/fail2ban/jail.local criado"

# Habilitar e iniciar o serviço
systemctl enable fail2ban
systemctl restart fail2ban

echo ""
echo "[+] Fail2ban ativo. Status:"
systemctl status fail2ban --no-pager

echo ""
echo "[*] Comandos úteis para monitoramento:"
echo "    fail2ban-client status sshd          → ver IPs banidos"
echo "    fail2ban-client set sshd unbanip IP  → desbanir um IP"
echo "    tail -f /var/log/fail2ban.log         → monitorar em tempo real"
