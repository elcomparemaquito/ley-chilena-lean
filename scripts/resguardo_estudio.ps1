# Copia privada de recuperación para Windows PowerShell 7. Solo la cuenta local actual.
# Los lotes ciegos y las hipótesis nunca se incluyen en las ediciones descargables.
[CmdletBinding()]
param([switch]$Verificar)
$ErrorActionPreference = "Stop"
if (-not $IsWindows) { throw "Requiere Windows y DPAPI" }
$raiz = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$registro = Get-Content -LiteralPath (Join-Path $raiz "docs/investigacion/v1/registro.json") -Raw | ConvertFrom-Json
$destino = Join-Path ([Environment]::GetFolderPath("LocalApplicationData")) "LeyChilenaLean/estudio-fc3dbd9"
$archivos = [ordered]@{
    "coordinacion/codificacion.json" = $registro.huellas_privadas."codificacion.json"
    "coordinacion/hipotesis.json" = $registro.huellas_privadas."hipotesis.json"
    "revisores/laboral.zip" = $registro.lotes.laboral.sha256
    "revisores/administrativo.zip" = $registro.lotes.administrativo.sha256
}
$scope = [System.Security.Cryptography.DataProtectionScope]::CurrentUser
if (!$Verificar) { New-Item -ItemType Directory -Force -Path $destino | Out-Null }
foreach ($item in $archivos.GetEnumerator()) {
    $origen = Join-Path $raiz ("output/" + $item.Key)
    $nombre = [IO.Path]::GetFileName($item.Key)
    $salida = Join-Path $destino ($nombre + ".dpapi")
    if (!$Verificar -and !(Test-Path -LiteralPath $salida)) {
        $datos = [IO.File]::ReadAllBytes($origen)
        try {
            $sha = [Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($datos))
            if ($sha -ne $item.Value) { throw "El original no coincide con el registro de v1" }
            $cifrado = [Security.Cryptography.ProtectedData]::Protect($datos,$null,$scope)
            $nuevo = [IO.File]::Open($salida,[IO.FileMode]::CreateNew)
            try { $nuevo.Write($cifrado,0,$cifrado.Length) } finally { $nuevo.Dispose() }
        } finally { [Array]::Clear($datos,0,$datos.Length) }
    }
    $recuperado = [Security.Cryptography.ProtectedData]::Unprotect([IO.File]::ReadAllBytes($salida),$null,$scope)
    try {
        $sha = [Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($recuperado))
        if ($sha -ne $item.Value) { throw "Error de integridad al recuperar la copia de v1" }
    } finally { [Array]::Clear($recuperado,0,$recuperado.Length) }
}
Write-Output "4 de 4 archivos protegidos recuperados en memoria y contrastados con el registro de v1."
