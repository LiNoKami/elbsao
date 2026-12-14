# Manhunt 1.16.1 - prepare a new round (new world with your seeds)
# Stop the server before running this!
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot

$dir = Read-Host "Server folder (Enter = $here)"
if ([string]::IsNullOrWhiteSpace($dir)) { $dir = $here }
$props = Join-Path $dir 'server.properties'
if (-not (Test-Path $props)) { throw "server.properties not found in '$dir'. Start the server once first." }

$ow = Read-Host "Overworld seed (Enter = random)"
$ne = Read-Host "Nether seed    (Enter = same as overworld)"

# Same conversion as Minecraft: numbers are used directly, text -> Java String.hashCode()
function Get-JavaSeed([string]$s) {
    $n = 0L
    if ([long]::TryParse($s, [ref]$n)) { return $n }
    $h = 0L
    foreach ($c in $s.ToCharArray()) { $h = ($h * 31 + [int]$c) -band 0xFFFFFFFFL }
    if ($h -ge 0x80000000L) { $h -= 0x100000000L }
    return $h
}

$lines = [System.IO.File]::ReadAllLines($props)
$lvl = ($lines | Where-Object { $_ -like 'level-name=*' } | Select-Object -First 1)
$lvl = if ($lvl) { $lvl.Substring(11) } else { 'world' }
if ([string]::IsNullOrWhiteSpace($lvl)) { $lvl = 'world' }
$world = Join-Path $dir $lvl

if (Test-Path $world) {
    $ok = Read-Host "Delete existing world '$world' and create a new one? (y/N)"
    if ($ok -ne 'y') { Write-Host "Cancelled."; exit }
    Remove-Item -Recurse -Force $world
}

# server.properties: level-seed
$lines = @($lines | Where-Object { $_ -notlike 'level-seed=*' }) + "level-seed=$ow"
[System.IO.File]::WriteAllLines($props, $lines)

# copy data pack into the new world
$dp = Join-Path $world 'datapacks'
New-Item -ItemType Directory -Force -Path $dp | Out-Null
Copy-Item -Recurse -Force (Join-Path $here 'manhunt') $dp

# nether seed -> dimension override inside the data pack
$dimDir = Join-Path $dp 'manhunt\data\minecraft\dimension'
if (-not [string]::IsNullOrWhiteSpace($ne)) {
    $seed = Get-JavaSeed $ne
    New-Item -ItemType Directory -Force -Path $dimDir | Out-Null
    $json = @"
{
  "type": "minecraft:the_nether",
  "generator": {
    "type": "minecraft:noise",
    "seed": $seed,
    "settings": "minecraft:nether",
    "biome_source": {
      "type": "minecraft:multi_noise",
      "seed": $seed,
      "preset": "minecraft:nether"
    }
  }
}
"@
    [System.IO.File]::WriteAllText((Join-Path $dimDir 'the_nether.json'), $json)
    Write-Host "Nether seed: $seed"
} elseif (Test-Path $dimDir) { Remove-Item -Recurse -Force $dimDir }

Write-Host "Overworld seed: $(if ($ow) { $ow } else { 'random' })"
Write-Host "Done. Start the server now - the new world is generated with these seeds."
