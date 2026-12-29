@echo off
fltmc >nul 2>&1
if errorlevel 1 (
    echo Este script precisa de permissao de administrador.
    echo Clique com o botao direito no arquivo e escolha "Executar como administrador".
    pause
    exit /b 1
)
echo on

cd \windows\system32
sc config dnscache start= auto

sc start dnscache

sc config PNRPAutoReg start= auto 
sc start PNRPAutoReg


sc config upnphost start= auto 
sc start upnphost

sc config fdPHost start= auto 
sc start fdPHost


sc config SSDPSRV start= auto 
sc start SSDPSRV

sc config PNRPsvc start= auto 
sc start PNRPsvc

sc config FDResPub start= auto 
sc start FDResPub

netsh winsock reset

netsh int ip reset "%TEMP%\cip.txt"

nbstat -RR

ipconfig /release

ipconfig /renew

ipconfig /flushdns

ipconfig /registerdns
