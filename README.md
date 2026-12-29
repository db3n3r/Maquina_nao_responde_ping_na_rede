# Maquina_nao_responde_ping_na_rede

Correção para máquinas Windows que não respondem ping conectadas na mesma rede.

## Como usar

1. Salve os arquivos abertos. A rede cai por alguns instantes durante a execução e o computador precisa ser reiniciado no final.
2. Clique com o botão direito em `recovery_ping.bat` e escolha **Executar como administrador**.
3. Quando o script terminar, **reinicie o computador**. O `netsh winsock reset` e o `netsh int ip reset` só fazem efeito depois do reinício.

## O que o script faz

1. Verifica se foi aberto como administrador. Se não foi, avisa e para.
2. Configura para início automático e inicia os serviços de DNS e de descoberta de rede: `dnscache`, `PNRPAutoReg`, `upnphost`, `fdPHost`, `SSDPSRV`, `PNRPsvc` e `FDResPub`.
3. Restaura o Winsock (`netsh winsock reset`).
4. Restaura as configurações de TCP/IP (`netsh int ip reset`) e grava o log em `%TEMP%\cip.txt`.
5. Libera e renova o endereço IP (`ipconfig /release` e `ipconfig /renew`).
6. Limpa o cache de DNS e registra o nome da máquina de novo (`ipconfig /flushdns` e `ipconfig /registerdns`).

> **Atenção:** se a máquina usa IP fixo, anote as configurações de rede antes. O `netsh int ip reset` pode apagá-las.
