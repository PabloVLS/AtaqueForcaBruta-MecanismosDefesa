# Segurança de Credenciais e Autenticação
### Atividade Prática — Simulação de Ataque e Defesa em Ambiente Controlado

**Aluno:** Pablo Super Delicia  
**Disciplina:** Segurança da Informação  
**Data:** 22 de junho de 2026  

---

## Descrição

Esta atividade demonstra um ciclo completo de ataque e defesa focado em autenticação SSH:

1. **Fase de Ataque**: Brute force com Hydra e quebra de hash com John the Ripper
2. **Fase de Defesa**: Bloqueio automático via Fail2ban + 2FA com Google Authenticator (TOTP)

> ⚠️ **Aviso Ético**: Todos os testes foram realizados exclusivamente em ambiente isolado (VirtualBox, rede Host-only). O uso dessas técnicas em sistemas sem autorização explícita é crime (Lei 12.737/2012 — Lei Carolina Dieckmann).

---

## Estrutura do Repositório

```
📁 attack/
│   ├── 01_hydra_ssh_brute.sh       # Script de ataque brute force SSH com Hydra
│   ├── 02_john_hash_crack.sh       # Script de quebra de hash com John the Ripper
│   ├── 03_setup_victim_vm.sh       # Setup da VM vítima (cria usuário com senha fraca)
│   └── wordlists/
│       └── weak_passwords.txt      # Wordlist de senhas fracas para demonstração
│
📁 defense/
│   ├── 01_install_fail2ban.sh      # Instalação e configuração do Fail2ban
│   ├── 02_setup_2fa_google_auth.sh # Configuração do 2FA TOTP com Google Authenticator
│   └── 03_verify_defenses.sh       # Script de verificação das defesas ativas
│
📁 logs_simulados/
│   ├── auth_log_ataque.txt         # /var/log/auth.log durante o ataque (sem defesas)
│   ├── hydra_output_ataque.txt     # Saída do Hydra (ataque bem-sucedido)
│   ├── auth_log_com_fail2ban.txt   # auth.log com Fail2ban bloqueando o ataque
│   └── fail2ban_log.txt            # /var/log/fail2ban.log durante o ataque
│
📄 Relatorio_Tecnico_Seguranca.docx # Relatório técnico completo (Word)
📄 README.md                        # Este arquivo
```

---

## Ambiente de Laboratório

| VM | Sistema | IP | Papel |
|----|---------|-----|-------|
| VM-1 | Kali Linux 2024.1 | 192.168.56.100 | Atacante |
| VM-2 | Ubuntu Server 22.04 | 192.168.56.101 | Vítima (SSH :22) |

**Rede:** VirtualBox Host-only (isolada, sem acesso à internet)

---

## Como Reproduzir

### Pré-requisitos
- VirtualBox instalado
- VM Kali Linux (VM-1) — ferramenta Hydra já inclusa
- VM Ubuntu Server 22.04 (VM-2)
- Ambas na mesma rede Host-only do VirtualBox

### Passo a Passo

#### 1. Configurar a VM Vítima
```bash
# Na VM Ubuntu (VM-2), executar como root:
bash attack/03_setup_victim_vm.sh
```

#### 2. Executar o Ataque (ANTES das defesas)
```bash
# Na VM Kali (VM-1):
bash attack/01_hydra_ssh_brute.sh
# Observe: ataque bem-sucedido em segundos com senha fraca
```

#### 3. Ativar as Defesas
```bash
# Na VM Ubuntu (VM-2), como root:
bash defense/01_install_fail2ban.sh
bash defense/02_setup_2fa_google_auth.sh
# Como usuário labuser:
google-authenticator   # configure o app no celular
```

#### 4. Tentar o Ataque com Defesas Ativas
```bash
# Na VM Kali (VM-1):
bash attack/01_hydra_ssh_brute.sh
# Observe: IP banido após 3 tentativas — ataque fracassa
```

#### 5. Verificar o Status das Defesas
```bash
# Na VM Ubuntu (VM-2):
bash defense/03_verify_defenses.sh
```

---

## Resultados

| Cenário | Resultado |
|---------|-----------|
| Senha fraca (senha123) sem defesas | ✅ Comprometida em 8 segundos |
| Senha fraca com Fail2ban | ❌ IP banido após 3 tentativas |
| Senha forte + Fail2ban + 2FA | ❌ Ataque completamente inviável |

---

## Vídeo de Demonstração

📹 [Link do YouTube — não listado](https://youtu.be/SEU_LINK_AQUI)

O vídeo demonstra:
1. Ataque bem-sucedido com Hydra antes das defesas
2. Ativação do Fail2ban e confirmação do bloqueio
3. Configuração do 2FA e tentativa de ataque com segundo fator exigido

---

## Referências

- [Hydra — THC](https://github.com/vanhauser-thc/thc-hydra)
- [John the Ripper](https://www.openwall.com/john/)
- [Fail2ban Documentation](https://www.fail2ban.org/wiki/index.php/Main_Page)
- [Google Authenticator PAM](https://github.com/google/google-authenticator-libpam)
- [NIST SP 800-63B — Digital Identity Guidelines](https://pages.nist.gov/800-63-3/sp800-63b.html)
- [OWASP Authentication Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Authentication_Cheat_Sheet.html)
- [Lei 12.737/2012 — Lei Carolina Dieckmann](http://www.planalto.gov.br/ccivil_03/_ato2011-2014/2012/lei/l12737.htm)
