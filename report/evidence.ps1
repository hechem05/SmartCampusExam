# Runs one exam step in this console, saves its output and a capture of this window.
param([string]$Step,[string[]]$Commands,[string]$CommandFile)
$ErrorActionPreference='Continue'
$env:Path=[Environment]::GetEnvironmentVariable('Path','Machine')+';'+[Environment]::GetEnvironmentVariable('Path','User')
[Console]::OutputEncoding=[Text.Encoding]::UTF8
Add-Type -AssemblyName System.Drawing
Add-Type @"
using System;using System.Runtime.InteropServices;
public class Win{
 [StructLayout(LayoutKind.Sequential)]public struct R{public int L,T,Rt,B;}
 [DllImport("kernel32.dll")]public static extern IntPtr GetConsoleWindow();
 [DllImport("user32.dll")]public static extern bool GetWindowRect(IntPtr h,out R r);
 [DllImport("user32.dll")]public static extern bool PrintWindow(IntPtr h,IntPtr dc,uint f);
 [DllImport("user32.dll")]public static extern bool SetProcessDPIAware();
}
"@
[void][Win]::SetProcessDPIAware()
$root=Split-Path $PSScriptRoot; Set-Location $root
$out=Join-Path $PSScriptRoot 'evidence'
$Commands=Get-Content $CommandFile -Encoding UTF8 | Where-Object { $_.Trim() }
$Host.UI.RawUI.WindowTitle="SmartCampus - $Step"
$log=New-Object Collections.ArrayList
function Say($t,$c='Gray'){ Write-Host $t -ForegroundColor $c; [void]$log.Add($t) }
$w=130
# Size the window after the output is known: run first, then print once
$items=foreach($c in $Commands){ $o=@(Invoke-Expression "$c 2>&1" | ForEach-Object { if($_ -is [Management.Automation.ErrorRecord]){$_.Exception.Message}else{$_} } | Out-String -Stream -Width 200 | ForEach-Object { $_.TrimEnd() }); [pscustomobject]@{C=$c;O=@($o | Where-Object { $_ -ne '' })} }
$lines=1; $max=80; foreach($i in $items){ foreach($l in @("PS> $($i.C)")+$i.O){ if($l.Length -gt $max){$max=$l.Length} }; $lines+=$i.O.Count+2 }
$w=[Math]::Min([Math]::Max($max+2,90),[Math]::Min(170,$Host.UI.RawUI.MaxPhysicalWindowSize.Width))
foreach($i in $items){ foreach($l in @("PS> $($i.C)")+$i.O){ $lines+=[Math]::Floor($l.Length/$w) } }
$h=[Math]::Min($lines+1,$Host.UI.RawUI.MaxPhysicalWindowSize.Height)
cmd /c "mode con cols=$w lines=$h"
Clear-Host
foreach($i in $items){ Say "PS> $($i.C)" 'Yellow'; foreach($l in $i.O){ Say $l }; Say '' }
[IO.File]::WriteAllLines("$out\$Step.txt",[string[]]$log)
Start-Sleep -Milliseconds 700
$hw=[Win]::GetConsoleWindow(); $r=New-Object Win+R; [void][Win]::GetWindowRect($hw,[ref]$r)
$b=New-Object Drawing.Bitmap ($r.Rt-$r.L),($r.B-$r.T); $gr=[Drawing.Graphics]::FromImage($b); $dc=$gr.GetHdc()
$ok=[Win]::PrintWindow($hw,$dc,2); $gr.ReleaseHdc($dc); $b.Save("$out\$Step.png"); "$ok $w x $h need $lines" | Out-File "$out\$Step.log"
