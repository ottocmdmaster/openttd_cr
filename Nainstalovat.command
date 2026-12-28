#!/bin/bash
# Zkopiruje pluginy a mapu do OpenTTD (Mac)
kde="$(cd "$(dirname "$0")" && pwd)"; cil="$HOME/Documents/OpenTTD"
if [ ! -f "$kde/newgrf/CZTR_Tram_set-2.2.0/CZTR_Tram_set.grf" ] && [ ! -f "$cil/newgrf/CZTR_Tram_set-2.2.0/CZTR_Tram_set.grf" ]; then
  osascript -e 'display dialog "Chybí CZTR Tram Set. Stáhni si OpenTTD_CR.zip z Releases, tam je všechno." buttons {"OK"} default button 1 with icon stop with title "OpenTTD Česko"' >/dev/null; exit 1
fi
if mkdir -p "$cil/newgrf" "$cil/save" && cp -R "$kde/newgrf/." "$cil/newgrf/" && cp "$kde/mapa/cesko.sav" "$kde/mapa/cesko-linky.sav" "$cil/save/"; then
  osascript -e 'display dialog "Hotovo! Zapni OpenTTD, dej Nahrát hru a vyber cesko (bez vozidel) nebo cesko-linky (s pražskými tramvajemi)." buttons {"OK"} default button 1 with title "OpenTTD Česko"' >/dev/null
else
  osascript -e 'display dialog "Instalace se nepovedla." buttons {"OK"} default button 1 with icon stop with title "OpenTTD Česko"' >/dev/null
fi
