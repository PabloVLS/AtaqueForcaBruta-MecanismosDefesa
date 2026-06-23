#!/bin/bash
# =============================================================================
# SCRIPT DE CONFIGURAÇÃO - VM Vítima (Ubuntu Server)
# Execute este script na VM Ubuntu para preparar o ambiente de laboratório.
# Cria um usuário com senha FRACA para demonstrar a vulnerabilidade.
# =============================================================================

echo "=============================================="
echo " SETUP DA VM VÍTIMA - Ubuntu Server"
echo "=============================================="

# Instalar e habilitar SSH
apt update -y && apt install -y openssh-server
systemctl enable ssh
systemctl start ssh

# Garantir que autenticação por senha está habilitada (para o ataque funcionar)
sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config
sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config
systemctl restart ssh

# Criar usuário de lab com senha FRACA (para demonstrar o ataque)
useradd -m -s /bin/bash labuser 2>/dev/null || echo "[*] Usuário já existe"
echo "labuser:senha123" | chpasswd
echo "[+] Usuário 'labuser' criado com senha fraca: senha123"

# Gerar hash da senha para demonstração com John the Ripper
echo ""
echo "[*] Hash da senha no /etc/shadow (para usar com John):"
grep "labuser" /etc/shadow

echo ""
echo "[+] VM Vítima configurada. IP desta máquina:"
ip addr show | grep "inet " | grep -v 127.0.0.1
