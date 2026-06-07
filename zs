Add-Type -AssemblyName System.Windows.Forms

$ErrorActionPreference = "Stop"
$env:__COMPAT_LAYER = "RunAsInvoker"

# === LOG ===
$LogFile = "$env:USERPROFILE\launcher.log"

function Log {
    param([string]$msg)
    $time = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Add-Content -Path $LogFile -Value "[$time] $msg"
}

# === DEFAULT PATH ===
$Path = "$env:USERPROFILE\Desktop\Filip Šturm.exe"

# === FILE PICKER IF NOT EXISTS ===
if (-not (Test-Path -LiteralPath $Path)) {

    $dialog = New-Object System.Windows.Forms.OpenFileDialog
    $dialog.Filter = "Program (*.exe)|*.exe|All files (*.*)|*.*"
    $dialog.Title = "Vyber soubor ke spuštění"

    if ($dialog.ShowDialog() -eq "OK") {
        $Path = $dialog.FileName
    }
    else {
        Write-Host "Zrušeno."
        exit
    }
}

try {
    Log "START: $Path"

    $process = Start-Process -FilePath $Path -PassThru

    Log "PID: $($process.Id)"
    Log "SUCCESS"

    Write-Host "Spuštěno úspěšně (PID: $($process.Id))"
}
catch {
    Log "ERROR: $($_.Exception.Message)"
    Write-Host "Chyba: $($_.Exception.Message)"
}
finally {
    Log "END"
}
