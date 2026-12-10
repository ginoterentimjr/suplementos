# Gera catalogo.txt (lido pelos instaladores) a partir de catalogo.json.
import json, pathlib
R = pathlib.Path(__file__).parent
cat = json.loads((R / "catalogo.json").read_text())
(R / "catalogo.txt").write_text("".join(f"{c['id']}|{c['app']}|{c['manifesto']}|{c['nome']}\n" for c in cat))
print("ok", len(cat))
