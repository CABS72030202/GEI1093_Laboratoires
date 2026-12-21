# capture_fenetre.ps1 - Enregistre une image PNG de la fenêtre de l'interface (même si elle est masquée)
param([string]$Sortie = "$PSScriptRoot\..\rapport\fig\python-carte-echelons.png")
Add-Type -AssemblyName System.Drawing
Add-Type @"
using System; using System.Runtime.InteropServices;
public class W {
  [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
  [DllImport("user32.dll")] public static extern IntPtr FindWindow(string c, string t);
  [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
  [DllImport("user32.dll")] public static extern bool PrintWindow(IntPtr h, IntPtr hdc, uint f);
  public struct RECT { public int L, T, R, B; }
}
"@
[W]::SetProcessDPIAware() | Out-Null
$p = Get-Process python -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowTitle -like "GEI1093*" } | Select-Object -First 1
if (-not $p) { "Fenêtre introuvable"; exit 1 }
$h = $p.MainWindowHandle; $r = New-Object W+RECT; [W]::GetWindowRect($h, [ref]$r) | Out-Null
$b = New-Object System.Drawing.Bitmap ($r.R - $r.L), ($r.B - $r.T)
$g = [System.Drawing.Graphics]::FromImage($b); $hdc = $g.GetHdc()
[W]::PrintWindow($h, $hdc, 2) | Out-Null; $g.ReleaseHdc($hdc); $g.Dispose()
$b.Save([System.IO.Path]::GetFullPath($Sortie), [System.Drawing.Imaging.ImageFormat]::Png); $b.Dispose()
"Image enregistrée : $Sortie ($($r.R - $r.L) x $($r.B - $r.T))"
