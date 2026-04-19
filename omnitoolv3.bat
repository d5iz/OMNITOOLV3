@echo off
color c
title omnitoolv3

:top
cls
set /p input= username:
if %input%==omni goto pass
if not %input%==omni goto wronguser

:pass
set /p input= password:
if %input%==pass goto menu
if not %input%==pass goto wrongpass

:wronguser
echo wrong login
pause
goto top

:wrongpass
echo wrong login
pause
goto top




:menu
cls
chcp 65001
cls                                                                                                       
echo           • ▌ ▄ ·.      ▐ ▄     ▪      ▄▄▄▄▄                        ▄▄▌  
echo ▪         ·██ ▐███▪    •█▌▐█    ██     •██      ▪         ▪         ██•  
echo  ▄█▀▄     ▐█ ▌▐▌▐█·    ▐█▐▐▌    ▐█·     ▐█.▪     ▄█▀▄      ▄█▀▄     ██▪  
echo ▐█▌.▐▌    ██ ██▌▐█▌    ██▐█▌    ▐█▌     ▐█▌·    ▐█▌.▐▌    ▐█▌.▐▌    ▐█▌▐▌
echo  ▀█▄▀▪    ▀▀  █▪▀▀▀    ▀▀ █▪    ▀▀▀     ▀▀▀      ▀█▄▀▪     ▀█▄▀▪    .▀▀▀ 
echo made by @d5iz on cord and github
echo.
echo my nga type 1 for discord tools
echo my nga type 2 for networkin nd shi
echo nd type 3 to go
set /p input= option:
if %input%==1 goto discord_menu
if %input%==2 goto NETMENU
if %input%==3 exit

:discord_menu
cls
echo.
echo  ╔══════════════════════════════════════════╗
echo  ║                DISCORD 		    ║
echo  ╠══════════════════════════════════════════╣
echo  ║  [1] Token Info Lookup                   ║
echo  ║  [2] Webhook Spammer                     ║
echo  ║  [3] Webhook Deleter                     ║
echo  ║  [4] Server Info (via Bot Token)         ║
echo  ║  [5] Invite Info Lookup                  ║
echo  ║  [6] User ID to Info                     ║
echo  ║  [7] Nitro Checker                       ║
echo  ║  [8] Back to Main Menu                   ║
echo  ╚══════════════════════════════════════════╝
echo.
set /p choice=  ^: 

if "%choice%"=="1" goto token_info
if "%choice%"=="2" goto webhook_spam
if "%choice%"=="3" goto webhook_delete
if "%choice%"=="4" goto server_info
if "%choice%"=="5" goto invite_info
if "%choice%"=="6" goto userid_info
if "%choice%"=="7" goto nitro_check
if "%choice%"=="8" goto menu
goto discord_menu

:token_info
cls
echo  [Token Info Lookup]
echo.
set /p token=  ^> Enter Token: 
echo.
curl -s -H "Authorization: %token%" https://discord.com/api/v10/users/@me > %temp%\dcinfo.json
type %temp%\dcinfo.json | findstr /i "username discriminator id email phone mfa_enabled"
del %temp%\dcinfo.json >nul 2>&1
echo.
pause
goto discord_menu

:webhook_spam
cls
echo  [Webhook Spammer]
echo.
set /p webhook=  ^> Webhook URL: 
set /p msg=  ^> Message: 
set /p amt=  ^> Amount: 
echo.
for /l %%i in (1,1,%amt%) do (
    curl -s -X POST -H "Content-Type: application/json" -d "{\"content\":\"%msg%\"}" %webhook% >nul
    echo  [%%i/%amt%] Sent
)
echo.
echo  Done.
pause
goto discord_menu

:webhook_delete
cls
echo  [Webhook Deleter]
echo.
set /p webhook=  ^> Webhook URL: 
curl -s -X DELETE %webhook%
echo.
echo  Webhook deleted (if valid).
pause
goto discord_menu

:server_info
cls
echo  [Server Info]
echo.
set /p bottoken=  ^> Bot Token: 
set /p guildid=  ^> Guild ID: 
echo.
curl -s -H "Authorization: Bot %bottoken%" https://discord.com/api/v10/guilds/%guildid% > %temp%\guild.json
type %temp%\guild.json | findstr /i "name id owner_id member_count"
del %temp%\guild.json >nul 2>&1
echo.
pause
goto discord_menu

:invite_info
cls
echo  [Invite Info Lookup]
echo.
set /p invite=  ^> Invite Code: 
echo.
curl -s https://discord.com/api/v10/invites/%invite%?with_counts=true > %temp%\invite.json
type %temp%\invite.json
del %temp%\invite.json >nul 2>&1
echo.
pause
goto discord_menu

:userid_info
cls
echo  [User ID Lookup]
echo.
set /p bottoken=  ^> Bot Token: 
set /p uid=  ^> User ID: 
echo.
curl -s -H "Authorization: Bot %bottoken%" https://discord.com/api/v10/users/%uid% > %temp%\user.json
type %temp%\user.json | findstr /i "username discriminator id avatar banner"
del %temp%\user.json >nul 2>&1
echo.
pause
goto discord_menu

:nitro_check
cls
echo  [Nitro Checker]
echo.
set /p giftfile=  ^> File with gift codes (one per line): 
echo.
for /f "tokens=*" %%a in (%giftfile%) do (
    curl -s -o nul -w "%%{http_code}" https://discord.com/api/v10/entitlements/gift-codes/%%a > %temp%\ncode.txt
    set /p code=<%temp%\ncode.txt
    if "!code!"=="200" (
        echo  [VALID] %%a
    ) else (
        echo  [INVALID] %%a
    )
)
del %temp%\ncode.txt >nul 2>&1
echo.
pause
goto discord_menu




:NETMENU
cls
echo.
echo  ╔═══════════════════════════════════════════════════╗
echo  ║        	       NETWORKING          	     ║
echo  ╠═══════════════════════════════════════════════════╣
echo  ║                                                   ║
echo  ║  [1]  Ip Lookup           [9]  Route Table        ║
echo  ║  [2]  Port Scanner        [10] Flush DNS          ║
echo  ║  [3]  Traceroute          [11] Subnet Calculator  ║
echo  ║  [4]  DNS Lookup          [12] MAC Lookup         ║
echo  ║  [5]  WHOIS Query         [13] Bandwidth Test     ║
echo  ║  [6]  IP Configuration    [14] Packet Capture     ║
echo  ║  [7]  ARP Table           [15] WiFi Scanner       ║
echo  ║  [8]  Netstat Monitor     [0]  Back to Main Menu  ║
echo  ║                                                   ║
echo  ╚═══════════════════════════════════════════════════╝
echo.
set /p choice=: 

if "%choice%"=="1" goto iplookup
if "%choice%"=="2" goto PORTSCAN
if "%choice%"=="3" goto TRACEROUTE
if "%choice%"=="4" goto DNSLOOKUP
if "%choice%"=="5" goto WHOIS
if "%choice%"=="6" goto IPCONFIG
if "%choice%"=="7" goto ARPTABLE
if "%choice%"=="8" goto NETSTAT
if "%choice%"=="9" goto ROUTETABLE
if "%choice%"=="10" goto FLUSHDNS
if "%choice%"=="11" goto SUBNETCALC
if "%choice%"=="12" goto MACLOOKUP
if "%choice%"=="13" goto BANDWIDTH
if "%choice%"=="14" goto PACKETCAP
if "%choice%"=="15" goto WIFISCAN
if "%choice%"=="0" goto menu
goto NETMENU

:iplookup
cls                                                                            
echo === IP Lookup ===
echo.
set /p "ip=Enter IP address (or 'me' for your own): "

if /i "%ip%"=="me" (
    echo.
    echo [*] Fetching your public IP info...
    curl -s http://ip-api.com/line/?fields=query,country,regionName,city,zip,isp,org,as,timezone,lat,lon
) else (
    echo.
    echo [*] Looking up %ip%...
    curl -s "http://ip-api.com/line/%ip%?fields=query,country,regionName,city,zip,isp,org,as,timezone,lat,lon"
)


echo.
echo ========================================
set /p "again=Look up another? (y/n): "
if /i "%again%"=="y" goto iptool
if /i "%again%"=="n" goto omnitool

:PORTSCAN
cls
echo === Port Scanner ===
set /p target=Enter target IP/hostname: 
set /p ports=Enter ports (comma-separated, e.g. 21,22,80,443,3389,8080): 
for %%p in (%ports%) do (
    powershell -command "try { $t = New-Object Net.Sockets.TcpClient; $c = $t.BeginConnect('%target%', %%p, $null, $null); $w = $c.AsyncWaitHandle.WaitOne(500, $false); if($w -and !$t.Client.Connected){ Write-Host '[CLOSED] Port %%p' } elseif($w){ Write-Host '[OPEN]   Port %%p'; $t.EndConnect($c) } else { Write-Host '[FILTERED] Port %%p' }; $t.Close() } catch { Write-Host '[CLOSED] Port %%p' }"
)
pause
goto NETMENU

:TRACEROUTE
cls
echo === Traceroute ===
set /p target=Enter target IP/hostname: 
tracert %target%
pause
goto NETMENU

:DNSLOOKUP
cls
echo === DNS Lookup ===
set /p domain=Enter domain: 
echo.
echo --- A Records ---
nslookup %domain%
echo.
echo --- MX Records ---
nslookup -type=MX %domain%
echo.
echo --- NS Records ---
nslookup -type=NS %domain%
echo.
echo --- TXT Records ---
nslookup -type=TXT %domain%
pause
goto NETMENU

:WHOIS
cls
echo === WHOIS Query ===
set /p domain=Enter domain: 
powershell -command "try { (Invoke-WebRequest -Uri ('https://whois.arin.net/rest/nets;q=' + '%domain%') -Headers @{Accept='text/plain'} -UseBasicParsing).Content } catch { Write-Host 'WHOIS lookup failed. Try: https://who.is/whois/%domain%' }"
pause
goto NETMENU

:IPCONFIG
cls
echo === IP Configuration ===
ipconfig /all
pause
goto NETMENU

:ARPTABLE
cls
echo === ARP Table ===
arp -a
pause
goto NETMENU

:NETSTAT
cls
echo === Netstat Monitor ===
echo [1] All connections  [2] Listening ports  [3] With PIDs
set /p ns=Select: 
if "%ns%"=="1" netstat -an
if "%ns%"=="2" netstat -an | findstr "LISTENING"
if "%ns%"=="3" netstat -ano
pause
goto NETMENU

:ROUTETABLE
cls
echo === Route Table ===
route print
pause
goto NETMENU

:FLUSHDNS
cls
echo === Flush DNS ===
ipconfig /flushdns
echo DNS cache cleared.
pause
goto NETMENU

:SUBNETCALC
cls
echo === Subnet Calculator ===
set /p cidr=Enter CIDR (e.g. 24): 
powershell -command "$bits=$env:cidr; $mask=''; for($i=0;$i -lt 4;$i++){if($bits -ge 8){$mask+='255';$bits-=8}elseif($bits -gt 0){$mask+=[string](256-[math]::Pow(2,8-$bits));$bits=0}else{$mask+='0'};if($i -lt 3){$mask+='.'}}; $hosts=[math]::Pow(2,32-%cidr%)-2; Write-Host 'Subnet Mask: '$mask; Write-Host 'Usable Hosts: '$hosts"
pause
goto NETMENU

:MACLOOKUP
cls
echo === MAC Address Lookup ===
set /p mac=Enter MAC address (e.g. AA:BB:CC): 
powershell -command "try { $r = Invoke-RestMethod -Uri ('https://api.macvendors.com/' + '%mac%'); Write-Host 'Vendor: ' $r } catch { Write-Host 'Lookup failed or MAC not found.' }"
pause
goto NETMENU

:BANDWIDTH
cls
echo === Bandwidth Test ===
echo Testing download speed...
powershell -command "$url='http://speedtest.tele2.net/1MB.zip'; $sw=[System.Diagnostics.Stopwatch]::StartNew(); try { Invoke-WebRequest $url -OutFile $env:TEMP\speedtest.tmp -UseBasicParsing; $sw.Stop(); $mbps=[math]::Round((1*8)/$sw.Elapsed.TotalSeconds,2); Write-Host ('Download: ~' + $mbps + ' Mbps'); Remove-Item $env:TEMP\speedtest.tmp -ErrorAction SilentlyContinue } catch { Write-Host 'Speed test failed.' }"
pause
goto NETMENU

:PACKETCAP
cls
echo === Packet Capture ===
echo Starting capture for 30 seconds...
set /p iface=Enter interface name (or press Enter for default): 
if "%iface%"=="" (
    netsh trace start capture=yes maxsize=50 tracefile=%TEMP%\capture.etl
) else (
    netsh trace start capture=yes maxsize=50 tracefile=%TEMP%\capture.etl overwrite=yes
)
timeout /t 30
netsh trace stop
echo Capture saved to %TEMP%\capture.etl
pause
goto NETMENU

:WIFISCAN
cls
echo === WiFi Scanner ===
netsh wlan show networks mode=bssid
pause
goto NETMENU
