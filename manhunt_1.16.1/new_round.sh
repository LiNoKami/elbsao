#!/usr/bin/env bash
# Manhunt 1.16.1 - prepare a new round (new world with your seeds)
# Stop the server before running this!
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

read -rp "Server folder [$here]: " dir; dir="${dir:-$here}"
props="$dir/server.properties"
[ -f "$props" ] || { echo "server.properties not found in '$dir'. Start the server once first."; exit 1; }

read -rp "Overworld seed (Enter = random): " ow
read -rp "Nether seed    (Enter = same as overworld): " ne

# Same conversion as Minecraft: numbers are used directly, text -> Java String.hashCode()
java_seed() {
  local s="$1"
  if [[ "$s" =~ ^-?[0-9]{1,18}$ ]]; then
    local sign=""; [[ "$s" == -* ]] && sign="-" && s="${s#-}"
    s="$(echo "$s" | sed 's/^0*//')"; echo "${sign}${s:-0}"; return
  fi
  local h=0 i c
  for ((i=0; i<${#s}; i++)); do printf -v c '%d' "'${s:i:1}"; h=$(( (h*31 + c) & 0xFFFFFFFF )); done
  (( h >= 2147483648 )) && h=$(( h - 4294967296 ))
  echo "$h"
}

lvl="$(grep '^level-name=' "$props" | head -n1 | cut -d= -f2- || true)"; lvl="${lvl:-world}"
world="$dir/$lvl"
if [ -d "$world" ]; then
  read -rp "Delete existing world '$world' and create a new one? (y/N) " ok
  [ "$ok" = "y" ] || { echo "Cancelled."; exit 0; }
  rm -rf "$world"
fi

grep -v '^level-seed=' "$props" > "$props.tmp" || true
echo "level-seed=$ow" >> "$props.tmp"; mv "$props.tmp" "$props"

mkdir -p "$world/datapacks"
cp -r "$here/manhunt" "$world/datapacks/"

dimdir="$world/datapacks/manhunt/data/minecraft/dimension"
if [ -n "$ne" ]; then
  seed="$(java_seed "$ne")"
  mkdir -p "$dimdir"
  cat > "$dimdir/the_nether.json" << JSON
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
JSON
  echo "Nether seed: $seed"
fi
echo "Overworld seed: ${ow:-random}"
echo "Done. Start the server now - the new world is generated with these seeds."
