# Preparación administrativa del MSI oficial, sin registrar ni instalar en Windows.
$ErrorActionPreference = "Stop"
$base = Join-Path $PSScriptRoot "..\.lake\publicable"
New-Item -ItemType Directory -Path $base -Force | Out-Null
$base = (Resolve-Path $base).Path
$paquete = Join-Path $base "catala-1.3.2.msi"
$destino = Join-Path $base "catala"
$binario = Join-Path $destino "CommApp\Catala\toolchain\bin\catala.exe"
if (!(Test-Path -LiteralPath $paquete)) {
    Invoke-WebRequest -Uri "https://github.com/CatalaLang/installers/releases/download/1.3.2/catala-1.3.2-windows-x86_64.msi" -OutFile $paquete
}
if ((Get-FileHash -LiteralPath $paquete -Algorithm SHA256).Hash -ne "8f41710876b4d6537564b638c47a5871ef61e0033dff06bf39523f48f569af9e") {
    throw "SHA-256 del instalador incorrecto"
}
$firma = Get-AuthenticodeSignature -LiteralPath $paquete
if ($firma.Status -ne "Valid" -or $firma.SignerCertificate.Subject -notmatch "^CN=INRIA,") {
    throw "Firma del instalador incorrecta"
}
if (!(Test-Path -LiteralPath $binario)) {
    $argumentos = "/a `"$paquete`" /qn /norestart TARGETDIR=`"$destino`""
    $proceso = Start-Process -FilePath "msiexec.exe" -ArgumentList $argumentos -WindowStyle Hidden -Wait -PassThru
    if ($proceso.ExitCode -ne 0) { throw "Error al extraer el instalador" }
}
if ((& $binario --version) -ne "1.3.2") { throw "Version de Catala incorrecta" }
Write-Output $binario
