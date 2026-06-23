#!/bin/bash
# =============================================================================
# SCRIPT DE VERIFICAÇÃO - Checar se as defesas estão ativas
# Execute na VM Vítima para confirmar que tudo está funcionando
# =============================================================================

echo "=============================================="
echo " VERIFICAÇÃO DAS DEFESAS"
echo "=============================================="

echo ""
echo "[1] Status do Fail2ban:"
systemctl is-active fail2ban && echo "    ✓ Fail2ban está ATIVO" || echo "    ✗ Fail2ban está INATIVO"
fail2ban-client status sshd 2>/dev/null || echo "    [!] Jail SSH não encontrada"

echo ""
echo "[2] IPs atualmente banidos:"
fail2ban-client status sshd 2>/dev/null | grep "Banned IP"

echo ""
echo "[3] Configuração de 2FA no PAM:"
grep -q "pam_google_authenticator" /etc/pam.d/sshd && \
  echo "    ✓ Google Authenticator está no PAM" || \
  echo "    ✗ 2FA NÃO configurado no PAM"

echo ""
echo "[4] SSH com ChallengeResponse:"
grep "ChallengeResponseAuthentication yes" /etc/ssh/sshd_config && \
  echo "    ✓ ChallengeResponse ATIVO" || \
  echo "    ✗ ChallengeResponse INATIVO"

echo ""
echo "[5] Últimas tentativas de login no auth.log:"
tail -20 /var/log/auth.log | grep -E "sshd|fail2ban" 2>/dev/null

echo ""
echo "[+] Verificação concluída em $(date)"
