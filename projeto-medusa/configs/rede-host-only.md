# Configuração da Rede Isolada (Host-Only) no VirtualBox

O laboratório **nunca** deve ter acesso à internet ou à sua rede doméstica.
Use uma rede **Host-Only** (somente hospedeiro), que conecta apenas as VMs
entre si e com o host.

## 1. Criar a rede Host-Only

**VirtualBox → Arquivo → Ferramentas → Gerenciador de Rede → Host-Only Networks → Criar**

Configuração sugerida:

| Parâmetro            | Valor             |
|----------------------|-------------------|
| Nome                 | `vboxnet0`        |
| IPv4 do adaptador    | `192.168.56.1`    |
| Máscara              | `255.255.255.0`   |
| Servidor DHCP        | Desabilitado      |

> Deixar o DHCP desabilitado e usar IPs fixos evita surpresas e deixa os
> comandos reproduzíveis.

## 2. Configurar cada VM

Para **Kali Linux** e **Metasploitable 2**:

**VM → Configurações → Rede → Adaptador 1**
- Habilitar Adaptador de Rede: ✔
- Conectado a: **Rede Somente Hospedeiro (Host-Only)**
- Nome: `vboxnet0`

> Garanta que **nenhuma** VM tenha um segundo adaptador em modo NAT/Bridge
> ligado. O isolamento é o que torna o exercício seguro e legal.

## 3. IPs fixos sugeridos

| Máquina           | IP               | Observação                         |
|-------------------|------------------|------------------------------------|
| Host (seu PC)     | `192.168.56.1`   | Gateway da rede host-only          |
| Kali Linux        | `192.168.56.101` | Máquina atacante                   |
| Metasploitable 2  | `192.168.56.102` | Alvo (vulnerável de propósito)     |

No Metasploitable 2 (login padrão `msfadmin` / `msfadmin`):

```bash
sudo ifconfig eth0 192.168.56.102 netmask 255.255.255.0 up
```

No Kali:

```bash
sudo ip addr add 192.168.56.101/24 dev eth0
sudo ip link set eth0 up
```

## 4. Validar a conectividade

A partir do Kali:

```bash
ping -c 3 192.168.56.102          # responde?
nmap -sV 192.168.56.102           # quais serviços/portas estão abertos?
```

Serviços típicos do Metasploitable 2 relevantes para este projeto:

| Porta | Serviço       | Cenário            |
|-------|---------------|--------------------|
| 21    | vsftpd 2.3.4  | Força bruta FTP    |
| 22    | OpenSSH       | Força bruta SSH    |
| 80    | Apache + DVWA | Formulário web     |
| 139/445 | Samba 3.x   | Password spraying  |
