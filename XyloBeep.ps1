# Execute script with exception: powershell.exe -ExecutionPolicy Bypass -File .\XyloBeep.ps1
Write-Host "Use Q-W-E-R-T-Y-U-I `nPress Esc for quit"

$Notas = @{
    'q' = 261  # Do
    'w' = 293  # Re
    'e' = 329  # Mi
    'r' = 349  # Fa
    't' = 392  # Sol
    'y' = 440  # La
    'u' = 493  # Si
    'i' = 523  # Do alto
}

while ($true) {
    $key = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    $tecla = $key.Character.ToString().ToLower()
    if ($Notas.ContainsKey($tecla)) {
        [Console]::Beep($Notas[$tecla], 300)
        Write-Host "$tecla " -NoNewline
    } elseif ($key.VirtualKeyCode -eq 27) { break } 
}
