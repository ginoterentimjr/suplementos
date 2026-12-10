# Suplementos do Office · Gino Terentim

Página de instalação: https://ginoterentimjr.github.io/suplementos/

- **Mac**: `curl -fsSL https://ginoterentimjr.github.io/suplementos/instalar-mac.sh | bash` (ou o instalador de dois cliques).
- **Windows**: PowerShell como administrador, `irm https://ginoterentimjr.github.io/suplementos/instalar-windows.ps1 | iex`.
- **Office na web**: Inserir > Suplementos > Carregar Meu Suplemento, com o manifesto da pasta `manifestos/`.

## Acrescentar um suplemento

1. Coloque o manifesto em `manifestos/<id>.xml`.
2. Acrescente a entrada em `catalogo.json` (id, nome, descrição, app, manifesto, versão).
3. Rode `python3 gerar.py` para atualizar `catalogo.txt`, lido pelos instaladores.

Os manifestos apontam para o conteúdo hospedado de cada suplemento; as atualizações de conteúdo chegam sozinhas e não exigem reinstalação.
