#!/bin/bash
# =============================================================================
# SCRIPT DE DEFESA - Configuração de 2FA com Google Authenticator (TOTP)
# Disciplina: Segurança da Informação
# Execute na VM Vítima (Ubuntu Server) como root
#
# Após este script, o SSH exigirá: senha + código TOTP (do app Authenticator)
# Isso torna o brute force inviável mesmo que a senha seja descoberta.
# =============================================================================

echo "=============================================="
echo " DEFESA 2 — CONFIGURAÇÃO DE 2FA (TOTP)"
echo "=============================================="

# Instalar o módulo PAM do Google Authenticator
apt update -y && apt install -y libpam-google-authenticator
echo "[+] libpam-google-authenticator instalado"

# -------------------------------------------------
# Configurar PAM para SSH usar o Google Authenticator
# -------------------------------------------------

# Backup do arquivo PAM original
cp /etc/pam.d/sshd /etc/pam.d/sshd.bak
echo "[+] Backup criado em /etc/pam.d/sshd.bak"

# Adicionar o módulo ao topo do PAM do SSH
# "nullok" permite login sem 2FA se o usuário não configurou ainda
sed -i '1s/^/auth required pam_google_authenticator.so nullok\n/' /etc/pam.d/sshd

echo "[+] PAM configurado para exigir 2FA"

# -------------------------------------------------
# Configurar o SSH para usar PAM com dois fatores
# -------------------------------------------------
sed -i 's/^#\?ChallengeResponseAuthentication.*/ChallengeResponseAuthentication yes/' /etc/ssh/sshd_config
sed -i 's/^#\?UsePAM.*/UsePAM yes/' /etc/ssh/sshd_config

# Exigir ambos: senha E código TOTP
# Adicionar ao sshd_config se não existir
grep -q "AuthenticationMethods" /etc/ssh/sshd_config || \
  echo "AuthenticationMethods keyboard-interactive" >> /etc/ssh/sshd_config

systemctl restart sshd
echo "[+] SSH reiniciado com suporte a 2FA"

# -------------------------------------------------
# Instruções para cada usuário configurar o 2FA
# -------------------------------------------------
echo ""
echo "=============================================="
echo " PRÓXIMO PASSO — Configure o 2FA por usuário"
echo "=============================================="
echo ""
echo "  Como o usuário 'labuser', execute:"
echo "    google-authenticator"
echo ""
echo "  Responda as perguntas:"
echo "    → Time-based tokens? YES"
echo "    → Update .google_authenticator file? YES"
echo "    → Disallow reuse of tokens? YES"
echo "    → Permit 30-second window? NO"
echo "    → Enable rate-limiting? YES"
echo ""
echo "  Escaneie o QR code no app Google Authenticator"
echo "  (ou Authy, Microsoft Authenticator, etc.)"
echo ""
echo "[+] Defesa 2FA configurada com sucesso!"
