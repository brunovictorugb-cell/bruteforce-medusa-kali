# Configuração do laboratório (VirtualBox)

Ambiente isolado para os testes. **Nunca** aponte estes ataques para fora da rede do lab.

## 1. Baixar as imagens
- Kali Linux (VM pronta para VirtualBox): https://www.kali.org/get-kali/#kali-virtual-machines
- Metasploitable 2: https://sourceforge.net/projects/metasploitable/ (arquivo .zip com um .vmdk)

## 2. Importar no VirtualBox
- Kali: *Arquivo → Importar Appliance* (ou abrir o .vbox).
- Metasploitable: *Novo → Linux / Ubuntu 64* → usar disco existente → apontar o `.vmdk`.

## 3. Rede isolada (host-only / interna)
Nas DUAS VMs: *Configurações → Rede → Conectado a: Rede Interna*, mesmo nome (ex.: `labnet`).
Assim as VMs se enxergam entre si, mas não acessam a internet.

## 4. Descobrir os IPs
- Metasploitable: login `msfadmin` / `msfadmin` → `ifconfig` (ex.: 192.168.56.104).
- Kali: `ip a` e teste `ping -c2 <ip_do_metasploitable>`.

## 5. Conferir serviços do alvo
```bash
nmap -sV 192.168.56.104
```
Esperado: FTP (21), SSH (22), HTTP (80, com o DVWA), SMB (139/445), entre outros.
