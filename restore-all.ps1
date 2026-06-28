# Undo ALL changes: restore every backed-up jar (lib + plugins) from its .hebak.
# RUN AS ADMINISTRATOR, with Android Studio FULLY CLOSED.
$as='C:\Program Files\Android\Android Studio'   # edit if installed elsewhere
if(Get-Process studio64 -ErrorAction SilentlyContinue){ Write-Host '>>> Close Android Studio first.' -ForegroundColor Red; return }
$baks=@()
$baks += Get-ChildItem (Join-Path $as 'lib') -Recurse -Filter '*.jar.hebak' -ErrorAction SilentlyContinue
$baks += Get-ChildItem (Join-Path $as 'plugins') -Recurse -Filter '*.jar.hebak' -ErrorAction SilentlyContinue
if(-not $baks){ Write-Host 'No .hebak backups found - nothing to restore.'; return }
$n=0
foreach($b in $baks){
  $orig=$b.FullName -replace '\.hebak$',''
  Copy-Item $b.FullName $orig -Force
  $n++; Write-Host ("restored {0}" -f (Split-Path $orig -Leaf))
}
Write-Host ("DONE. restored {0} jars. Reopen Android Studio." -f $n) -ForegroundColor Green
