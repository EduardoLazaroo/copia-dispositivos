$ErrorActionPreference = 'Stop'

Write-Host 'Verificando Node.js e npm...'
$nodePath = 'C:\Program Files\nodejs'
if (-not (Test-Path $nodePath)) {
  Write-Error 'Node.js nao encontrado em C:\Program Files\nodejs. Instale Node.js LTS e tente novamente.'
}

$env:Path = "$nodePath;$env:Path"

# Executa a partir da pasta projeto_mobile, independente de onde o repositório foi clonado
Set-Location (Join-Path $PSScriptRoot "..")

Write-Host 'Instalando dependencias...'
& "C:\Program Files\nodejs\npm.cmd" install

Write-Host 'Validando build web...'
& "C:\Program Files\nodejs\npm.cmd" run build

Write-Host 'Bootstrap concluido com sucesso.'
