#!/bin/bash
# Instalador dos suplementos do Office de Gino Terentim (Mac).
# Uso no Terminal:  curl -fsSL https://ginoterentimjr.github.io/suplementos/instalar-mac.sh | bash
# Rodar de novo atualiza os suplementos e acrescenta os novos do catálogo.
set -e
BASE="https://ginoterentimjr.github.io/suplementos"
echo ""
echo "Suplementos do Office · Gino Terentim · Rethinking Learning"
echo "------------------------------------------------------------"
CATALOGO=$(curl -fsSL "$BASE/catalogo.txt?$(date +%s)") || { echo "Sem conexão com o catálogo. Confira a internet e tente de novo."; exit 1; }
instalados=0
while IFS='|' read -r id app arquivo nome; do
  [ -z "$id" ] && continue
  case "$app" in
    powerpoint) bundle="com.microsoft.Powerpoint"; programa="PowerPoint" ;;
    word)       bundle="com.microsoft.Word";       programa="Word" ;;
    excel)      bundle="com.microsoft.Excel";      programa="Excel" ;;
    *) echo "  - $nome: aplicativo $app não reconhecido"; continue ;;
  esac
  conteiner="$HOME/Library/Containers/$bundle"
  if [ ! -d "$conteiner" ]; then
    echo "  - $nome: o $programa ainda não foi aberto neste Mac. Abra o $programa uma vez, feche e rode o instalador de novo."
    continue
  fi
  pasta="$conteiner/Data/Documents/wef"
  mkdir -p "$pasta"
  curl -fsSL "$BASE/$arquivo?$(date +%s)" -o "$pasta/$id.xml"
  echo "  ✓ $nome instalado no $programa"
  instalados=$((instalados + 1))
done <<< "$CATALOGO"
echo ""
if [ "$instalados" -gt 0 ]; then
  echo "Pronto. Feche e abra de novo o PowerPoint (ou o aplicativo do suplemento)."
  echo "Os suplementos aparecem em Inserir > Suplementos > Meus Suplementos."
fi
