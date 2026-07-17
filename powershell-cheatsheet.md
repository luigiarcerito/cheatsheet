# powershell-cheatsheet

- [powershell-cheatsheet](#powershell-cheatsheet)
  - [MANAGING FILE](#managing-file)
    - [grep a file](#grep-a-file)
    - [read content of file](#read-content-of-file)
    - [monitor file in real time](#monitor-file-in-real-time)
    - [search for files](#search-for-files)
    - [remove files](#remove-files)
    - [combine files into one](#combine-files-into-one)
    - [order files by date desc](#order-files-by-date-desc)
    - [order files by space desc](#order-files-by-space-desc)
  - [SERVICES](#services)
    - [display status of services](#display-status-of-services)
    - [start-stop-restart service](#start-stop-restart-service)
    - [kill service that hang on](#kill-service-that-hang-on)
  - [SYSTEM RESOURCES](#system-resources)
    - [get disk type](#get-disk-type)
    - [get disk space](#get-disk-space)
    - [list TCP connections and listening ports](#list-tcp-connections-and-listening-ports)
    - [detailed OS info](#detailed-os-info)
  - [MISCELLANEOUS](#miscellaneous)
    - [leave a command in running](#leave-a-command-in-running)
    - [leave a script in running](#leave-a-script-in-running)
    - [start PowerShell in specific directory](#start-powershell-in-specific-directory)
    - [store password with `cmdkey`](#store-password-with-cmdkey)
    - [PowerShell code executed at PowerShell starts](#powershell-code-executed-at-powershell-starts)
    - [download files from other instances](#download-files-from-other-instances)
  - [PUBLIC FIXED IP](#public-fixed-ip)
    - [get IP public address](#get-ip-public-address)
    - [domain name and public IP](#domain-name-and-public-ip)

## MANAGING FILE

### grep a file

```powershell
get-content C:\path\to\file\filename.log | Select-String "boo"
```

### read content of file

```powershell
get-content C:\path\to\file\filename.log

# read content of file screen by screen
get-content C:\path\to\file\filename.log | more
```

### monitor file in real time

```powershell
get-content C:\path\to\file\filename.log -wait

get-content C:\path\to\file\filename.log -wait -Tail 1 | Where-Object {$_ -match "boo"}
```

### search for files

```powershell
# search specific file name with wildcards, defining a path
Get-ChildItem -Path C:\path\to\file\ -Filter *240503* -Recurse -ErrorAction SilentlyContinue

# display file from 3 days before current date
$start = 20250101; $end = (Get-Date).AddDays(-3).ToString('yyyyMMdd'); $start..$end | ForEach-Object { Get-ChildItem -Path "C:\path\to\files\*" -Recurse -Filter "*$_*" }

# display file from 5 days before current date
$start = 20250101; $end = (Get-Date).AddDays(-5).ToString('yyyyMMdd'); $start..$end | ForEach-Object { Get-ChildItem -Path "C:\path\to\files\*" -Recurse -Filter "*$_*" }
```

### remove files

```powershell
Remove-Item -Path "C:\path\to\file\*240503*"

# remove file from 3 days before current date --> wed-thu-fri
$start = 20260101; $end = (Get-Date).AddDays(-3).ToString('yyyyMMdd'); $start..$end | ForEach-Object { Get-ChildItem -Path "C:\path\to\files\*" -Recurse -Filter "*$_*" | Remove-Item -Confirm:$false }

# remove file from 5 days before current date --> mon-tue
$start = 20260101; $end = (Get-Date).AddDays(-5).ToString('yyyyMMdd'); $start..$end | ForEach-Object { Get-ChildItem -Path "C:\path\to\files\*" -Recurse -Filter "*$_*" | Remove-Item -Confirm:$false }
```

### combine files into one

```powershell
Get-Content *.txt | Set-Content joinedFile.txt
```

### order files by date desc

```powershell
ls | Sort-Object LastWriteTime -Descending
```

### order files by space desc

```powershell
# specific directory
Get-ChildItem -Path "C:\path\to\directory" -Recurse | Where-Object {!$_.PSIsContainer} | ForEach-Object { New-Object PSObject -Property @{ Name = $_.FullName; Size = $_.Length } } | Sort-Object Size -Descending | Format-Table -AutoSize

# directory where you are
Get-ChildItem -Recurse | Where-Object {!$_.PSIsContainer} | ForEach-Object { New-Object PSObject -Property @{ Name = $_.FullName; Size = $_.Length } } | Sort-Object Size -Descending | Format-Table -AutoSize
```

## SERVICES

### display status of services

```powershell
get-service | where-object {($_.name -like "$SERVICE_NAME*") -or ($_.name like "$SERVICE_NAME*")}

get-service | where-object {($_.name -like "$SERVICE_NAME*") -and ($_.status -eq "Stopped")}
```

### start-stop-restart service

```powershell
start-service -name "$SERVICE_NAME"
stop-service -name "$SERVICE_NAME"
restart-service -name "$SERVICE_NAME"
```

### kill service that hang on

```powershell
# using PID
sc queryex $SERVICE_NAME # to find service's PID
taskkill /PID 9168 /F

# using service's name
taskkill /F /FI "SERVICES eq $SERVICE_NAME"
```

## SYSTEM RESOURCES

### get disk type

```powershell
Get-PhysicalDisk | Select-Object DeviceID, MediaType, @{Name="Size(GB)";Expression={[math]::round($_.Size / 1GB, 2)}}, OperationalStatus
```

### get disk space

```powershell
Get-PSDrive -PSProvider 'FileSystem'

# loop
while($true) {clear-host; Get-PsDrive -PSProvider 'FileSystem'; start-sleep -seconds 5}
```

### list TCP connections and listening ports

```powershell
Get-NetTCPConnection | ForEach-Object { $process = Get-Process -Id $_.OwningProcess -ErrorAction SilentlyContinue; [PSCustomObject]@{ Protocol = $_.Protocol; LocalAddress = $_.LocalAddress; LocalPort = $_.LocalPort; State = $_.State; ProcessName = $process.Name; ProcessId = $process.Id } } | Format-Table -AutoSize

# more details about listening ports
Get-NetTCPConnection -State Listen | ForEach-Object { $process = Get-Process -Id $_.OwningProcess -ErrorAction SilentlyContinue; [PSCustomObject]@{ Protocol = $_.Protocol; LocalAddress = $_.LocalAddress; LocalPort = $_.LocalPort; State = $_.State; ProcessName = $process.Name; ProcessId = $process.Id } } | Format-Table -AutoSize
```

### detailed OS info

```powershell
Get-WmiObject -Class Win32_OperatingSystem | Select-Object PSComputerName, Caption, OSArchitecture, Version, BuildNumber
```

## MISCELLANEOUS

### leave a command in running

```powershell
while($true) {clear-host; get-service | $INSERT_COMMAND; start-sleep -seconds 5}
```

### leave a script in running

```powershell
while($true) {clear-host; C:\path\to\script\scriptName.ps1; start-sleeps -seconds 10}
```

### start PowerShell in specific directory

```powershell
# check if exist powershell profile
Test-Path $PROFILE

# create powershell profile
New-Item $PROFILE -ItempType File -Force

#open profile file and set powershell to start in a specific directory
Set-Location -Path "C:\path\to\directory"
```

### store password with `cmdkey`

```powershell
# verify saved credentials
cmdkey /list

# store a credential
cmdkey /generic:TERMSRV/$SERVER_ADDRESS /user:$USERNAME /pass:$PASSWORD

# delete stored credential
cmdkey /delete:TERMSRV/$SERVER_ADDRESS
```

### PowerShell code executed at PowerShell starts

1. search for your user's profile location -> `echo $profile` (`C:\Users\userName\Documents\WindowsPowershell`)
2. create in that directory a `profile.ps1` file and write the code you want to be executed each time PowerShell starts
3. open PowerShell and run:
   1. `cd C:\path\to\profileFile` (`cd C:\Users\userName\Documents\WindowsPowerShell`)
   2. `$PsHome`
4. remember to execute Step 3 every time you edit the `profile.ps1` file
5. restart PowerShell

### download files from other instances

```powershell
pscp -i 'C:\\path\\to\\encryptedKey\\encryptedKey.ppk' $USER@$HOSTNAME$:/path/to/file/fileName.txt 'C:\\path\\to\\destinationFolder\'
```

## PUBLIC FIXED IP

### get IP public address

- unix
  
```sh
curl https://checkip.amazonaws.com/
curl ifconfig.io/forwarded
```

- windows

```powershell
(Invoke-WebRequest -Uri "https://checkip.amazonaws.com/" -UseBasicParsing).Content.Trim()

# retrieve also proxy/vpn IP address
(Invoke-WebRequest -Uri "ifconfig.io/forwarded" -UseBasicParsing).Content.Trim()
```

### domain name and public IP

```sh
# query DNS server to obtain domain name and public IP
nslookup myip.opendns.com resolver1.opendns.com
```
