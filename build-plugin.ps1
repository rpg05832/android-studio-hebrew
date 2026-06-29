# Rebuild the installable language-pack jar from localization/he + plugin/META-INF/plugin.xml.
# Produces hebrew-language-pack-253.jar with:
# - root bundle paths, e.g. messages/ActionsBundle.properties, required for language-pack plugins
# - localization/he and localization/iw paths for bundled-translation compatibility
# - _he/_iw suffix copies for older lookup paths
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$root=$PSScriptRoot
$heDir=Join-Path $root 'localization\he'
$pluginXml=Join-Path $root 'plugin\META-INF\plugin.xml'
$jar=Join-Path $root 'hebrew-language-pack-253.jar'
$pluginZip=Join-Path $root 'hebrew-language-pack-253-plugin.zip'
if(-not (Test-Path $heDir)){ Write-Host "missing localization/he"; return }
if([System.IO.File]::Exists($jar)){ [System.IO.File]::Delete($jar) }
if([System.IO.File]::Exists($pluginZip)){ [System.IO.File]::Delete($pluginZip) }
$fs=[System.IO.File]::Open($jar,[System.IO.FileMode]::Create)
$arch=New-Object System.IO.Compression.ZipArchive($fs,[System.IO.Compression.ZipArchiveMode]::Create)
function AddBytes($arch,$name,$bytes){ $e=$arch.CreateEntry($name,[System.IO.Compression.CompressionLevel]::Optimal); $s=$e.Open(); $s.Write($bytes,0,$bytes.Length); $s.Dispose() }
# plugin.xml
AddBytes $arch 'META-INF/plugin.xml' ([System.IO.File]::ReadAllBytes($pluginXml))
# folder he + iw, and suffix _he + _iw
$hl=$heDir.Length+1
foreach($f in Get-ChildItem $heDir -Recurse -File -Filter *.properties){
  $rel=$f.FullName.Substring($hl).Replace('\','/')          # messages/Foo.properties
  $bytes=[System.IO.File]::ReadAllBytes($f.FullName)
  AddBytes $arch $rel $bytes
  AddBytes $arch ('localization/he/'+$rel) $bytes
  AddBytes $arch ('localization/iw/'+$rel) $bytes
  $base=$rel.Substring(0,$rel.Length-'.properties'.Length)
  AddBytes $arch ($base+'_he.properties') $bytes
  AddBytes $arch ($base+'_iw.properties') $bytes
}
$arch.Dispose(); $fs.Dispose()
Write-Host ("Built {0} ({1} MB)" -f $jar, [math]::Round((Get-Item $jar).Length/1MB,2)) -ForegroundColor Green

$zipFs=[System.IO.File]::Open($pluginZip,[System.IO.FileMode]::Create)
$zip=New-Object System.IO.Compression.ZipArchive($zipFs,[System.IO.Compression.ZipArchiveMode]::Create)
$entry=$zip.CreateEntry('hebrew-language-pack-253/lib/hebrew-language-pack-253.jar',[System.IO.Compression.CompressionLevel]::Optimal)
$entryStream=$entry.Open()
$jarBytes=[System.IO.File]::ReadAllBytes($jar)
$entryStream.Write($jarBytes,0,$jarBytes.Length)
$entryStream.Dispose()
$zip.Dispose()
$zipFs.Dispose()
Write-Host ("Built {0} ({1} MB)" -f $pluginZip, [math]::Round((Get-Item $pluginZip).Length/1MB,2)) -ForegroundColor Green
