# Makes one button of the LG remote send another button's code, on a rooted webOS TV, over SSH. Undo: Undo.bat
# Interactive:       .\remap-remote.ps1
# Button codes:      .\remap-remote.ps1 -Tv 192.168.1.50 -Learn
# Preview only:      .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1086=ok -Simulate
# Alexa sends OK:    .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1086=ok
# Any other pair:    .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1044=773
# What is set:       .\remap-remote.ps1 -Tv 192.168.1.50 -Status
# Undo:              .\remap-remote.ps1 -Tv 192.168.1.50 -Undo
param([string]$Tv, [string]$Key, [string]$Map, [switch]$Learn, [switch]$Simulate, [switch]$Status, [switch]$Undo)
$ErrorActionPreference = 'Stop'
$hook = '/var/lib/webosbrew/init.d/70-remap-lg-remote'

function Stop-Pack($m) { Write-Host "`n$m" -ForegroundColor Red; exit 1 }
function Read-Map($s) {
  $pairs = [ordered]@{}
  foreach ($p in @($s -split '[,\s]+' | Where-Object { $_ })) {
    if ($p -notmatch '^(\d{1,4})=(ok|\d{1,4})$') { Stop-Pack "Not a valid pair: $p. Example: 1086=ok" }
    $from = [string][int]$Matches[1]; $to = if ($Matches[2] -eq 'ok') { '28' } else { [string][int]$Matches[2] }
    if ($from -in '28', '272') { Stop-Pack 'OK itself cannot be remapped: you would not be able to select anything.' }
    if ($from -eq $to) { Stop-Pack "Button $from already sends $to." }
    $pairs[$from] = $to
  }
  return $pairs
}
$want = Read-Map $Map

if (-not (Get-Command ssh -ErrorAction SilentlyContinue)) { Stop-Pack 'ssh is missing. In Windows: Settings > System > Optional features > OpenSSH Client.' }
if (-not $Tv) { $Tv = Read-Host 'IP address of the TV (TV Settings > Network)' }
if ($Tv -notmatch '^[A-Za-z0-9][A-Za-z0-9.-]*$') { Stop-Pack 'That is not an IP address or a host name.' }
$ErrorActionPreference = 'Continue'   # ssh writes normal messages to stderr
$sshArgs = @('-n', '-o', 'ConnectTimeout=10', '-o', 'StrictHostKeyChecking=accept-new', '-o', 'LogLevel=ERROR')
if ($Key) { $sshArgs += '-i', $Key }

# base64: quotes and line endings reach the TV exactly as written here
function Invoke-Tv([string]$script) {
  $b = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes(($script -replace "`r", '')))
  $out = @(& ssh @sshArgs "root@$Tv" "echo $b | base64 -d | sh")
  if ($LASTEXITCODE -eq 255) { Stop-Pack "Cannot connect to $Tv. Is the TV on, and SSH Server on in Homebrew Channel > Settings?" }
  return $out
}
# runs the TV script from a temporary copy, without installing it
function Invoke-Script([string]$mode, $pairs) {
  $body = [IO.File]::ReadAllText("$PSScriptRoot\tv\70-remap-lg-remote") -replace "`r", ''
  $list = @($pairs.Keys | ForEach-Object { "${_}:$($pairs[$_])" }) -join ' '
  $b = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes(($body -replace '(?m)^MAP=.*$', "MAP=`"$list`"")))
  if ($mode -eq 'install') {
    return Invoke-Tv @"
n=/var/lib/webosbrew/remap-lg-remote.new
mkdir -p /var/lib/webosbrew/init.d
echo $b | base64 -d > `$n && sh -n `$n || exit
[ -f $hook ] && sh $hook drop
chmod 755 `$n && mv `$n $hook && sh $hook && sleep 6 && echo INSTALLED
"@
  }
  return Invoke-Tv "t=`$(mktemp); echo $b | base64 -d > `$t; sh `$t $mode; rm -f `$t"
}

if ($Undo) { Invoke-Tv "[ -f $hook ] && sh $hook undo || echo 'Nothing to undo on this TV.'" | ForEach-Object { Write-Host $_ }; exit 0 }

$read = @'
[ "$(id -u)" = 0 ] && [ -d /var/lib/webosbrew ] || { echo NOROOT; exit; }
[ -x /media/developer/cleanyourtv/inputhook/ezinject ] && [ -f /media/developer/cleanyourtv/inputhook/libinputhookpp.so ] && echo '@hook 1'
p=$(pidof lginput2 | cut -d' ' -f1); [ -n "$p" ] && echo '@service 1'
grep -qs libinputhookpp /proc/$p/maps && echo '@attached 1'
grep '^MAP=' HOOK 2>/dev/null | sed 's/^MAP=/@map /; s/"//g'
l=$(cat /tmp/remap-lg-remote.pid 2>/dev/null); [ -n "$l" ] && grep -qs remap-lg-remote /proc/$l/cmdline && echo '@active 1'
exit 0
'@.Replace('HOOK', $hook)
function Read-Tv {
  $t = @{}
  foreach ($l in (Invoke-Tv $read)) {
    if ($l -eq 'NOROOT') { Stop-Pack 'This TV is not rooted, or Homebrew Channel is missing. See README.md, Prerequisites.' }
    if ($l -match '^@(\w+) ?(.*)$') { $t[$Matches[1]] = $Matches[2].Trim() }
  }
  return $t
}
$t = Read-Tv
$old = Read-Map ($t.map -replace ':', '=')
function Show($pairs) { foreach ($k in $pairs.Keys) { Write-Host "  button $k sends $($pairs[$k])$(if ($pairs[$k] -eq '28') { ' (OK)' })" } }

if ($Status) {
  Write-Host "Script on the TV: $(if ($t.active) { 'running' } elseif ($t.ContainsKey('map')) { 'installed, not running' } else { 'not installed' })"
  Write-Host "Key hook: $(if ($t.attached) { 'attached' } else { 'not attached' })"
  Show $old
  exit 0
}
if (-not $t.hook) { Stop-Pack 'The key hook was not found. Install CleanYourTV on the TV first. See README.md, Prerequisites.' }
if (-not $t.service) { Stop-Pack 'This TV does not have the input service this tool works with (lginput2). Nothing was changed.' }

function Get-Codes($which = 'the button') {
  Write-Host "`nPress $which on the remote NOW, two or three times. Listening for 15 seconds..." -ForegroundColor Cyan
  $r = Invoke-Script 'learn 15' ([ordered]@{})
  if ($r -contains 'NOHOOK') { Stop-Pack 'The key hook could not attach to the input service. Restart the TV and try again.' }
  return @($r | Where-Object { $_ -match '^CODE \d+$' } | ForEach-Object { $_.Substring(5) })
}
if ($Learn) {
  $codes = @(Get-Codes)
  if (-not $codes.Count) { Stop-Pack 'No button was heard.' }
  $codes | ForEach-Object { Write-Host "  $_$(if ($_ -eq '28') { ' (OK)' } elseif ($_ -eq '272') { ' (OK with the pointer on screen)' })" }
  exit 0
}
if (-not $want.Count) {
  if ($Simulate) { Stop-Pack 'Add the pair to preview, for example -Map 1086=ok' }
  Write-Host 'Which button do you want to change? The button keeps working as usual while the tool listens.'
  $codes = @(Get-Codes 'the button you want to CHANGE' | Where-Object { $_ -notin '28', '272' })
  if ($codes.Count -ne 1) { Stop-Pack "Expected one button, heard $($codes.Count). Nothing was remapped. Try again and press only that button." }
  Write-Host "Heard button $($codes[0]). What should it do from now on?"
  Write-Host "  Enter      the same as OK`n  P          the same as another button: you press that one next`n  a number   send that code"
  $to = (Read-Host 'Your choice').Trim()
  if (-not $to) { $to = 'ok' }
  if ($to -eq 'p') {
    # OK has two codes, with the arrows and with the pointer: both mean OK here
    $like = @(Get-Codes 'the button it should work LIKE' | ForEach-Object { if ($_ -in '28', '272') { 'ok' } else { $_ } } | Select-Object -Unique)
    if ($like.Count -ne 1) { Stop-Pack "Expected one button, heard $($like.Count). Nothing was remapped. Try again and press only that button." }
    $to = $like[0]
  }
  $want = Read-Map "$($codes[0])=$to"
}

$taken = @(Invoke-Script 'check' $(if ($old.Count) { $w = [ordered]@{}; $want.Keys | Where-Object { -not $old.Contains($_) } | ForEach-Object { $w[$_] = $want[$_] }; $w } else { $want }) | Where-Object { $_ -match '^TAKEN' })
if ($taken.Count) { Stop-Pack "Button $($taken[0].Substring(6)) already has another rule in keybinds.json, for example from CleanYourTV. Remove it there first. Nothing was changed." }
if ($Simulate) { Write-Host "`nSIMULATION: nothing is changed. This would be set:"; Show $want; exit 0 }

$all = [ordered]@{}; foreach ($k in $old.Keys) { $all[$k] = $old[$k] }; foreach ($k in $want.Keys) { $all[$k] = $want[$k] }
if ((Invoke-Script 'install' $all) -notcontains 'INSTALLED') { Stop-Pack 'Could not put the script on the TV.' }
$t = Read-Tv
if (-not ($t.active -and $t.attached)) { Stop-Pack 'The script is on the TV, but the key hook is not attached. Run Undo.bat, restart the TV and try again.' }
Show $all
Write-Host "`nDone. Try the button now. Undo.bat gives it back its old function." -ForegroundColor Green
