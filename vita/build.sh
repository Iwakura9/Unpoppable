#!/usr/bin/env bash
# Gera build/Unpoppable.vpk em Linux x86_64, sem Wine e sem VitaSDK.
# Usa o Godot oficial 4.8-dev7 e o exportador/runtime não oficial de
# https://github.com/WolffsRoom/godot4-psvita (v0.3). O projeto é exportado a
# partir de uma cópia, então os arquivos do jogo continuam no Godot 4.7.
# Requer: bash, curl, unzip, git, sha256sum.
set -euo pipefail

raiz="$(cd "$(dirname "$0")/.." && pwd)"
cache="${XDG_CACHE_HOME:-$HOME/.cache}/unpoppable-vita"
saida="$raiz/build/Unpoppable.vpk"
mkdir -p "$cache" "$raiz/build"

baixa() { # url sha256 arquivo
	if ! echo "$2  $cache/$3" | sha256sum -c --status 2>/dev/null; then
		curl -fL --retry 3 -o "$cache/$3" "$1"
		echo "$2  $cache/$3" | sha256sum -c
	fi
}
baixa https://github.com/godotengine/godot-builds/releases/download/4.8-dev7/Godot_v4.8-dev7_linux.x86_64.zip \
	d7e694472969d49a61076df34a7cc89c0e4348629bc06c7db8d094952ceba778 godot.zip
baixa https://github.com/WolffsRoom/godot4-psvita/releases/download/v0.3/Godot4Vita-v0.3-Windows-x64.zip \
	0e27403355fbfeaa365686ae2707f5375cb82f567a67756facddc6ffb8b64247 godot4vita.zip

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
unzip -q "$cache/godot.zip" -d "$tmp/godot"
unzip -q "$cache/godot4vita.zip" '*/vita/*' -d "$tmp/port"

# Copia só o que o git conhece (inclui arquivos novos ainda sem commit)
mkdir "$tmp/projeto"
cd "$raiz"
git ls-files -z --cached --others --exclude-standard | while IFS= read -r -d '' f; do
	if [[ -e $f ]]; then cp --parents -- "$f" "$tmp/projeto"; fi
done
cd "$tmp/projeto"
cp vita/export_presets.cfg export_presets.cfg

# O exportador procura template e imagens em "vita/" ao lado do executável;
# no editor oficial ele entra como um plugin mínimo.
cp -r "$tmp"/port/*/vita "$tmp/godot/vita"
mkdir -p addons/psvita
cp "$tmp"/godot/vita/{platform,trophy_tools}.gd addons/psvita/
cat > addons/psvita/plugin.cfg <<'FIM'
[plugin]
name="PS Vita Export"
description=""
author=""
version="1"
script="plugin.gd"
FIM
cat > addons/psvita/plugin.gd <<'FIM'
@tool
extends EditorPlugin

var platform = preload("platform.gd").new()

func _enter_tree() -> void:
	add_export_platform(platform)

func _exit_tree() -> void:
	remove_export_platform(platform)
FIM
printf '\n[editor_plugins]\n\nenabled=PackedStringArray("res://addons/psvita/plugin.cfg")\n' >> project.godot

# HOME isolado para não misturar com as configurações do Godot do usuário
export HOME="$tmp/home" XDG_CONFIG_HOME="$tmp/home/.config" XDG_DATA_HOME="$tmp/home/.local/share" XDG_CACHE_HOME="$tmp/home/.cache"
mkdir -p "$HOME"
godot="$tmp/godot/Godot_v4.8-dev7_linux.x86_64"
"$godot" --headless --path . --import
"$godot" --headless --path . --export-release "PS Vita" "$tmp/Unpoppable.vpk"
unzip -tq "$tmp/Unpoppable.vpk"
mv "$tmp/Unpoppable.vpk" "$saida"
echo "Pronto: $saida"
