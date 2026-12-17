# Vyrenderuje model OpenSCADu do STL a PNG nahledu.
# Vychozi model je boticka; dalsi: .\render.ps1 -Model drill_jig
# Parametry lze prepsat: .\render.ps1 -Param 'sirka_nohy=20','vyska_zdvihu=30'
# Jiny nazev vystupu: .\render.ps1 -Model fold_spacer -Param 'mezera=1.4' -Out fold_spacer_1.4
param([string]$Model = 'boticka', [string[]]$Param = @(), [string]$Out = '')
$scad = Join-Path $PSScriptRoot "$Model.scad"
if (-not $Out) { $Out = $Model }
$exe  = Join-Path $env:ProgramFiles 'OpenSCAD\openscad.com'
$def  = @(); foreach ($p in $Param) { $def += @('-D', $p) }
# verze knihovny OpenscadPrintLib, ze ktere vystupy vznikly; porovnani:
# git -C ..\OpenscadPrintLib log <commit>..HEAD -- holes
if (Select-String -Path $scad -Pattern 'OpenscadPrintLib/' -Quiet) {
    $lib = Join-Path $PSScriptRoot "..\OpenscadPrintLib"
    $libCommit = git -C $lib rev-parse HEAD
    $libDirty = if (git -C $lib status --porcelain -- holes) { " (uncommitted changes)" } else { "" }
    Set-Content (Join-Path $PSScriptRoot "$Out.library_version.txt") "OpenscadPrintLib $libCommit$libDirty"
}
& $exe -o (Join-Path $PSScriptRoot "$Out.stl") @def $scad
& $exe -o (Join-Path $PSScriptRoot "$Out.png") --imgsize=800,600 --viewall --autocenter --colorscheme=Tomorrow --render @def $scad
