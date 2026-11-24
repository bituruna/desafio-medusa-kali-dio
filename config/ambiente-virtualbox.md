# 🧱 Guia de Configuração do Ambiente (VirtualBox)

Passo a passo detalhado para montar o laboratório isolado com Kali Linux (atacante) e Metasploitable 2 (alvo).

## 1. Downloads

| Item | Link |
|---|---|
| VirtualBox | https://www.virtualbox.org/wiki/Downloads |
| Kali Linux (VM pronta) | https://www.kali.org/get-kali/#kali-virtual-machines |
| Metasploitable 2 | https://sourceforge.net/projects/metasploitable/ |

## 2. Importar / adicionar as VMs

- **Kali**: a imagem oficial `.ova` / `.vbox` abre direto no VirtualBox (*Arquivo → Importar Appliance*).
- **Metasploitable 2**: descompacte o `.zip` e adicione a VM apontando para o arquivo `.vmdk` ao criar uma nova VM Linux 2.6/3.x (64 bits não necessário — é 32 bits).

## 3. Rede isolada (o ponto mais importante)

> **Nunca** deixe o Metasploitable 2 em modo *Bridge* ou com acesso à internet — ele é propositalmente vulnerável e seria comprometido em minutos se exposto.

Para **cada VM**: *Configurações → Rede → Adaptador 1*:

- **Conectado a:** `Rede Interna` (Internal Network) — ou `Host-Only Adapter`
- **Nome:** `labsec` (idêntico nas duas VMs)

Se usar *Host-Only*, crie primeiro o adaptador em *Arquivo → Ferramentas → Gerenciador de Rede do Host → Criar*.

## 4. IPs e conectividade

```bash
# Kali
ip a                      # anote o IP (ex.: 192.168.56.10)

# Metasploitable 2  (login: msfadmin / msfadmin)
ifconfig                  # anote o IP (ex.: 192.168.56.20)
```

Caso o Metasploitable não pegue IP automaticamente na rede interna, configure manualmente:

```bash
sudo ifconfig eth0 192.168.56.20 netmask 255.255.255.0 up
```

Teste a partir da Kali:

```bash
ping -c 3 192.168.56.20
```

## 5. Ligar o DVWA

O DVWA já vem no Metasploitable 2:

- Acesse `http://192.168.56.20/dvwa` pelo navegador da Kali.
- Login inicial: `admin` / `password`.
- Em *Setup* clique em **Create / Reset Database** se pedir.
- Em *DVWA Security*, ajuste o nível para **Low**.

## 6. Verificar as ferramentas na Kali

```bash
medusa -h        # ajuda do Medusa (confirma instalação)
nmap --version
enum4linux -h
```

Se faltar algo:

```bash
sudo apt update && sudo apt install -y medusa nmap enum4linux smbclient hydra
```

## 7. Snapshots (recomendado)

Antes de começar, tire um *Snapshot* de cada VM (*Máquina → Tirar Instantâneo*). Assim você volta ao estado limpo a qualquer momento.
