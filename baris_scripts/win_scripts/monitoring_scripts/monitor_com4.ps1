param(
    [string]$ComPort = "COM4",
    [int]$BaudRate = 115200,
    [int]$TimeoutSec = 180,
    [string]$LogPath = "",
    [string]$InputFile = "",
    [switch]$SelfTest,
    [switch]$Quiet
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Write-Info {
    param([string]$Message)
    if (-not $Quiet) {
        Write-Host $Message
    }
}

function Test-BootLog {
    param([string]$Text)

    $result = [ordered]@{
        HasUBoot = $false
        HasKernelStart = $false
        HasRootFs = $false
        HasLogin = $false
        HasFatal = $false
        FatalLine = ""
    }

    $lines = $Text -split "`r?`n"
    foreach ($line in $lines) {
        if (-not $result.HasUBoot -and $line -match "U-Boot|Zynq>") {
            $result.HasUBoot = $true
        }
        if (-not $result.HasKernelStart -and $line -match "Booting Linux|Starting kernel|Linux version") {
            $result.HasKernelStart = $true
        }
        if (-not $result.HasRootFs -and $line -match "VFS: Mounted root|Run /sbin/init|Freeing unused kernel memory") {
            $result.HasRootFs = $true
        }
        if (-not $result.HasLogin -and $line -match " login:|buildroot login:|xilinx-zynq login:|root@") {
            $result.HasLogin = $true
        }
        if (-not $result.HasFatal -and $line -match "Kernel panic|VFS: Unable to mount root fs|Synchronous Abort|Unhandled exception|Oops:") {
            $result.HasFatal = $true
            $result.FatalLine = $line
        }
    }

    $bootLooksGood = $result.HasKernelStart -and ($result.HasLogin -or $result.HasRootFs) -and (-not $result.HasFatal)
    return [pscustomobject]@{
        BootLooksGood = $bootLooksGood
        HasUBoot = $result.HasUBoot
        HasKernelStart = $result.HasKernelStart
        HasRootFs = $result.HasRootFs
        HasLogin = $result.HasLogin
        HasFatal = $result.HasFatal
        FatalLine = $result.FatalLine
    }
}

function Write-Summary {
    param([pscustomobject]$Summary)

    Write-Host ""
    Write-Host "================ Boot Summary ================"
    Write-Host ("U-Boot detected      : {0}" -f $Summary.HasUBoot)
    Write-Host ("Kernel start detected: {0}" -f $Summary.HasKernelStart)
    Write-Host ("Rootfs/init detected : {0}" -f $Summary.HasRootFs)
    Write-Host ("Login prompt detected: {0}" -f $Summary.HasLogin)
    Write-Host ("Fatal errors detected: {0}" -f $Summary.HasFatal)
    if ($Summary.HasFatal -and $Summary.FatalLine) {
        Write-Host ("First fatal line     : {0}" -f $Summary.FatalLine)
    }
    Write-Host ("Boot looks good      : {0}" -f $Summary.BootLooksGood)
    Write-Host "=============================================="
}

if ($SelfTest) {
    Write-Info "Running parser self-test..."
    $sample = @"
U-Boot 2025.01
Booting Linux on physical CPU 0x0
Linux version 6.6.0
VFS: Mounted root (ext4 filesystem) readonly on device 179:2.
xilinx-zynq login:
"@

    $summary = Test-BootLog -Text $sample
    Write-Summary -Summary $summary
    if ($summary.BootLooksGood) {
        Write-Host "Self-test passed."
        exit 0
    }

    Write-Host "Self-test failed."
    exit 10
}

if ($InputFile -ne "") {
    if (-not (Test-Path -LiteralPath $InputFile)) {
        Write-Host "ERROR: Input file not found: $InputFile"
        exit 11
    }

    $text = Get-Content -LiteralPath $InputFile -Raw
    $summary = Test-BootLog -Text $text
    Write-Summary -Summary $summary
    if ($summary.BootLooksGood) {
        exit 0
    }

    if ($summary.HasFatal) {
        exit 3
    }

    exit 2
}

if ($LogPath -eq "") {
    $timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
    $LogPath = Join-Path -Path $PSScriptRoot -ChildPath ("uart_{0}_{1}.log" -f $ComPort, $timestamp)
}

Write-Info "Opening $ComPort at $BaudRate 8N1..."
Write-Info "Log file: $LogPath"
Write-Info "Timeout: $TimeoutSec seconds"
Write-Info "Press Ctrl+C to stop early."
Write-Host ""

$port = $null
$sw = [System.Diagnostics.Stopwatch]::StartNew()
$allText = ""

try {
    $port = New-Object System.IO.Ports.SerialPort $ComPort, $BaudRate, ([System.IO.Ports.Parity]::None), 8, ([System.IO.Ports.StopBits]::One)
    $port.Handshake = [System.IO.Ports.Handshake]::None
    $port.ReadTimeout = 250
    $port.WriteTimeout = 250
    $port.DtrEnable = $false
    $port.RtsEnable = $false
    $port.NewLine = "`n"
    $port.Open()

    while ($sw.Elapsed.TotalSeconds -lt $TimeoutSec) {
        $chunk = $port.ReadExisting()
        if ([string]::IsNullOrEmpty($chunk)) {
            Start-Sleep -Milliseconds 100
            continue
        }

        $allText += $chunk
        Add-Content -LiteralPath $LogPath -Value $chunk
        if (-not $Quiet) {
            Write-Host -NoNewline $chunk
        }

        $summary = Test-BootLog -Text $allText
        if ($summary.HasFatal) {
            Write-Summary -Summary $summary
            Write-Host "Boot failed due to fatal kernel/system error."
            exit 3
        }
        if ($summary.BootLooksGood) {
            Write-Summary -Summary $summary
            Write-Host "Linux boot looks successful."
            exit 0
        }
    }

    $final = Test-BootLog -Text $allText
    Write-Summary -Summary $final
    if ($final.BootLooksGood) {
        Write-Host "Linux boot looks successful."
        exit 0
    }

    Write-Host "Timed out before confirming a full Linux boot."
    exit 2
}
catch {
    Write-Host "ERROR: Could not monitor $ComPort"
    Write-Host $_.Exception.Message
    exit 4
}
finally {
    if ($port -and $port.IsOpen) {
        $port.Close()
    }
}
