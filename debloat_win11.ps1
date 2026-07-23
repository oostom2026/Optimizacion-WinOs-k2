# ============================================================================
# debloat_win11.ps1
# ----------------------------------------------------------------------------
# Elimina apps/paquetes AppX propios de Windows 11 25H2, dejando solo:
# Calculadora, Bloc de notas, Fotos, Edge, Reproductor multimedia.
#
# CON ADMINIMAGENOFFLINE / DISM offline:
#   Corre esto contra el WIM montado (dism /Mount-Image ... /MountDir:X),
#   ajustando $rutaImagen a esa ruta. Si tu herramienta ya trae su propia
#   lista de apps para tildar/destildar, puedes usar esta lista como
#   referencia de qué marcar.
# ============================================================================

$rutaImagen = "C:\ISO\montada"   # EDITA-AQUI

$mantener = @(
    "Microsoft.WindowsCalculator",
    "Microsoft.WindowsNotepad",
    "Microsoft.Windows.Photos",
    "Microsoft.MicrosoftEdge",
    "Microsoft.MicrosoftEdge.Stable",
    "Microsoft.ZuneMusic",
    "Microsoft.WindowsStore",
    "Microsoft.DesktopAppInstaller"
)

$paquetes = Get-AppxProvisionedPackage -Path $rutaImagen

foreach ($p in $paquetes) {
    $conservar = $false
    foreach ($m in $mantener) {
        if ($p.DisplayName -like "*$m*") { $conservar = $true }
    }
    if (-not $conservar) {
        Write-Host "Eliminando: $($p.DisplayName)"
        Remove-AppxProvisionedPackage -Path $rutaImagen -PackageName $p.PackageName -ErrorAction SilentlyContinue
    }
}

# --- Apps exclusivas/propias de Windows 11 que no existian igual en Win10 ---
# (Widgets, Chat/Teams, Clipchamp, To Do, Family, Xbox completo, etc.)
$paquetesWin11 = @(
    "MicrosoftWindows.Client.WebExperience",   # Widgets
    "MicrosoftTeams",                          # Chat/Teams integrado
    "Clipchamp.Clipchamp",                     # Editor de video
    "Microsoft.Todos",                         # Microsoft To Do
    "MicrosoftCorporationII.MicrosoftFamily",  # Family Safety
    "Microsoft.YourPhone",                     # Enlace a Windows / Phone Link
    "Microsoft.GamingApp",                     # Xbox app
    "Microsoft.XboxGamingOverlay",
    "Microsoft.XboxIdentityProvider",
    "Microsoft.XboxSpeechToTextOverlay",
    "Microsoft.549981C3F5F10",                 # Cortana (si aun aparece)
    "Microsoft.BingNews",
    "Microsoft.BingWeather",
    "Microsoft.MicrosoftOfficeHub",
    "Microsoft.People",
    "Microsoft.WindowsMaps",
    "Microsoft.GetHelp",
    "Microsoft.Getstarted",
    "Microsoft.MicrosoftSolitaireCollection",
    "Microsoft.MixedReality.Portal",
    "Microsoft.WindowsFeedbackHub",
    "Microsoft.WindowsSoundRecorder",
    "Microsoft.Paint3D",
    "Microsoft.OutlookForWindows"              # "Nuevo Outlook" integrado en Win11
)
foreach ($nombre in $paquetesWin11) {
    $paq = $paquetes | Where-Object { $_.DisplayName -like "*$nombre*" }
    if ($paq) {
        Write-Host "Eliminando (Win11): $($paq.DisplayName)"
        Remove-AppxProvisionedPackage -Path $rutaImagen -PackageName $paq.PackageName -ErrorAction SilentlyContinue
    }
}

Write-Host "Debloat de Windows 11 completado."
