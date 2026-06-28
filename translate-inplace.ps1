# Translate Android Studio IN-PLACE: overwrite the ORIGINAL .properties bundles with Hebrew.
# Bypasses locale/classloader machinery - the always-loaded default bundle becomes Hebrew.
# RUN AS ADMINISTRATOR, with Android Studio FULLY CLOSED.
# Resilient: skips locked jars and continues; safe to re-run (idempotent). Backs up each jar once to <jar>.hebak.
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

# >>> Edit this if Android Studio is installed elsewhere <<<
$as='C:\Program Files\Android\Android Studio'
# translations live next to this script
$heDir = Join-Path $PSScriptRoot 'localization\he'

if(-not (Test-Path $as)){ Write-Host ">>> Android Studio not found at $as - edit `$as at the top of this script." -ForegroundColor Red; return }
if(-not (Test-Path $heDir)){ Write-Host ">>> translations not found at $heDir" -ForegroundColor Red; return }
$procs = Get-Process studio64,java,jcef_helper -ErrorAction SilentlyContinue
if($procs){ Write-Host (">>> Close Android Studio fully first (running: " + (($procs|Select-Object -Expand ProcessName -Unique) -join ', ') + ")") -ForegroundColor Red; return }

$ours=@{}
Get-ChildItem $heDir -Recurse -File -Filter *.properties | ForEach-Object {
  $rel=$_.FullName.Substring($heDir.Length+1).Replace('\','/'); $ours[$rel]=$_.FullName
}
Write-Host ("Hebrew bundles available: {0}" -f $ours.Count)

$jars=@()
$jars += Get-ChildItem (Join-Path $as 'lib') -Recurse -Filter *.jar -ErrorAction SilentlyContinue
$jars += Get-ChildItem (Join-Path $as 'plugins') -Recurse -Filter *.jar -ErrorAction SilentlyContinue

$jarsTouched=0; $filesReplaced=0; $locked=@()
foreach($jar in $jars){
  $present=@()
  try {
    $zr=[System.IO.Compression.ZipFile]::OpenRead($jar.FullName)
    $eset=@{}; foreach($e in $zr.Entries){ $eset[$e.FullName]=1 }
    foreach($rel in $ours.Keys){ if($eset.ContainsKey($rel)){ $present += $rel } }
    $zr.Dispose()
  } catch { $locked += $jar.Name; continue }
  if($present.Count -eq 0){ continue }

  $bak=$jar.FullName+'.hebak'
  try {
    if(-not (Test-Path $bak)){ Copy-Item $jar.FullName $bak -Force }
    $za=[System.IO.Compression.ZipFile]::Open($jar.FullName,[System.IO.Compression.ZipArchiveMode]::Update)
    try {
      foreach($rel in $present){
        $bytes=[System.IO.File]::ReadAllBytes($ours[$rel])
        $entry=$za.GetEntry($rel); if($entry){ $entry.Delete() }
        $new=$za.CreateEntry($rel,[System.IO.Compression.CompressionLevel]::Optimal)
        $os=$new.Open(); $os.Write($bytes,0,$bytes.Length); $os.Dispose()
        $filesReplaced++
      }
    } finally { $za.Dispose() }
    $jarsTouched++
    Write-Host ("  {0,3} -> {1}" -f $present.Count,$jar.Name)
  } catch { $locked += $jar.Name }
}
Write-Host ("DONE. jars modified: {0}, bundles replaced: {1}." -f $jarsTouched,$filesReplaced) -ForegroundColor Green
if($locked.Count){
  Write-Host ("LOCKED/SKIPPED: " + (($locked|Sort-Object -Unique) -join ', ')) -ForegroundColor Red
  Write-Host "-> Close Android Studio + end stray java/OpenJDK processes, then re-run (idempotent)." -ForegroundColor Yellow
} else { Write-Host "All target jars processed. Reopen Android Studio." -ForegroundColor Green }
