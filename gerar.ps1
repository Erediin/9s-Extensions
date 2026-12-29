#Requires -Version 7.0
$ErrorActionPreference = 'Stop'
$base = 'https://raw.githubusercontent.com/Erediin/mihon-extensions/main'
$packages = @{}
$ids = @{}
$entries = @(foreach ($file in (Get-ChildItem "$PSScriptRoot/extensions/*/metadata.json" | Sort-Object FullName)) {
    $entry = Get-Content $file -Raw | ConvertFrom-Json
    $dir = $file.Directory.Name
    if ($packages.ContainsKey($entry.packageName)) { throw "Pacote repetido em $dir" }
    $packages[$entry.packageName] = $true
    foreach ($source in $entry.sources) {
        if ($ids.ContainsKey($source.id)) { throw "ID repetido em $dir" }
        $ids[$source.id] = $true
    }
    $apk = "$dir-$($entry.versionName).apk"
    if (!(Test-Path "$($file.Directory)/$apk") -or !(Test-Path "$($file.Directory)/icon.png")) { throw "Arquivos ausentes em $dir" }
    $entry | Add-Member resources @{apkUrl="$base/extensions/$dir/$apk"; iconUrl="$base/extensions/$dir/icon.png"}
    $entry
})
[ordered]@{
    name='Meninin Extensions'
    badgeLabel='MEN'
    signingKey='db242098a854e519860ae537dff967a5984b740c744ebf6f5ae632014e8338cb'
    contact=@{website='https://github.com/Erediin/mihon-extensions'; discord=$null}
    iconUrl=$null
    extensionList=@{extensions=$entries}
    extensionListUrl=$null
} | ConvertTo-Json -Depth 10 | Set-Content "$PSScriptRoot/index.json" -Encoding utf8NoBOM
