# Instalador dos suplementos do Office de Gino Terentim (Windows).
# Uso: abra o PowerShell como administrador e cole a linha abaixo.
#   irm https://ginoterentimjr.github.io/suplementos/instalar-windows.ps1 | iex
# O Office no Windows so carrega suplementos proprios de uma pasta compartilhada marcada como catalogo confiavel:
# o instalador baixa os manifestos para essa pasta, compartilha a pasta no proprio computador e registra o catalogo.
# Rodar de novo atualiza os suplementos e acrescenta os novos do catalogo.

$ErrorActionPreference = "Stop"
$base = "https://ginoterentimjr.github.io/suplementos"
$pasta = Join-Path $env:USERPROFILE "Suplementos Office"
$compartilhamento = "SuplementosOffice"
$guid = "{7D9B2C1E-5A4F-4B8E-9C3D-2F6A1E0B8C47}"

Write-Host ""
Write-Host "Suplementos do Office - Gino Terentim - Rethinking Learning"
Write-Host "------------------------------------------------------------"

$admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
New-Item -ItemType Directory -Force -Path $pasta | Out-Null

$catalogo = (Invoke-WebRequest "$base/catalogo.txt?$(Get-Random)" -UseBasicParsing).Content
foreach ($linha in ($catalogo -split "`n")) {
  $c = $linha.Trim().Split("|")
  if ($c.Length -lt 4) { continue }
  Invoke-WebRequest "$base/$($c[2])?$(Get-Random)" -OutFile (Join-Path $pasta "$($c[0]).xml") -UseBasicParsing
  Write-Host "  OK  $($c[3])"
}

$share = Get-SmbShare -Name $compartilhamento -ErrorAction SilentlyContinue
if (-not $share) {
  if (-not $admin) {
    Write-Host ""
    Write-Host "Falta um passo: compartilhar a pasta exige o PowerShell aberto como administrador."
    Write-Host "Feche esta janela, abra o PowerShell com 'Executar como administrador' e cole o comando de novo."
    return
  }
  $eu = [Security.Principal.WindowsIdentity]::GetCurrent().Name
  New-SmbShare -Name $compartilhamento -Path $pasta -ReadAccess $eu | Out-Null
}

$unc = "\\$env:COMPUTERNAME\$compartilhamento"
$chave = "HKCU:\Software\Microsoft\Office\16.0\WEF\TrustedCatalogs\$guid"
New-Item -Path $chave -Force | Out-Null
New-ItemProperty -Path $chave -Name "Id" -Value $guid -PropertyType String -Force | Out-Null
New-ItemProperty -Path $chave -Name "Url" -Value $unc -PropertyType String -Force | Out-Null
New-ItemProperty -Path $chave -Name "Flags" -Value 1 -PropertyType DWord -Force | Out-Null

Write-Host ""
Write-Host "Pronto. Feche e abra de novo o PowerPoint."
Write-Host "Os suplementos aparecem em Inserir > Suplementos > Meus Suplementos > Pasta compartilhada."
