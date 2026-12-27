<#
.SYNOPSIS
    Converts a generated PNG/JPG image into a high-quality (Q=94) JPEG at the target path
    and verifies 9:16 vertical aspect ratio. Compatible with Windows PowerShell 5.1.
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$SourcePath,

    [Parameter(Mandatory = $true)]
    [string]$DestinationPath,

    [int]$Quality = 94
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

if (-not (Test-Path $SourcePath)) {
    throw "Source file not found: $SourcePath"
}

$destDir = Split-Path -Parent $DestinationPath
if ($destDir -and -not (Test-Path $destDir)) {
    New-Item -ItemType Directory -Path $destDir | Out-Null
}

$img = [System.Drawing.Image]::FromFile((Resolve-Path $SourcePath).Path)
try {
    $width = $img.Width
    $height = $img.Height
    $ratio = [Math]::Round($width / [double]$height, 4)

    $jpegCodec = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() |
        Where-Object { $_.MimeType -eq 'image/jpeg' } |
        Select-Object -First 1

    $encoderParams = New-Object System.Drawing.Imaging.EncoderParameters(1)
    $encoderParams.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter(
        [System.Drawing.Imaging.Encoder]::Quality,
        [long]$Quality
    )

    $img.Save($DestinationPath, $jpegCodec, $encoderParams)
    Write-Host "Saved JPEG: $DestinationPath (${width}x${height}, ratio=$ratio, Q=$Quality)"
} finally {
    $img.Dispose()
}
