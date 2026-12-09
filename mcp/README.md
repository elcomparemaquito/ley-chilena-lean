# `ley-chilena-mcp`

Zero-dependency stdio **Model Context Protocol (MCP)** server exposing deterministic Chilean legal verification tools backed by `ley-chilena-lean` (`lake exe leychilena`) and the verified BCN corpus (`data/bcn_hashes.json`, `data/corpus_chile_law/`, `data/vigencias_historicas.json`).

## Tools Exposed

1. **`calcular_plazo`** — Computes legal deadlines via `leychilena plazo --desde ... --regimen ... --dias ... --notificacion ... --region ... --json`.
2. **`simular_igc`** — Simulates Impuesto Global Complementario (DL 824 Art. 52) via `leychilena igc --uta ... --socios ... --json`.
3. **`auditar_prescripcion`** — Audits legal prescription via `leychilena prescripcion --materia ... --meses ... --json`.
4. **`verificar_vigencia`** — Checks point-in-time historical validity via `leychilena vigencia --regla ... --fecha-hecho ... --json`.
5. **`consultar_norma_bcn`** — Retrieves exact article text, canonical BCN URL (`https://www.bcn.cl/leychile/navegar?idNorma=<id>`), and SHA-256 hash from `data/bcn_hashes.json` and `data/corpus_chile_law/`.

## Running the Server

From the repository root:

```bash
PYTHONPATH=mcp python -m ley_chilena_mcp.server
```

Or install in editable mode (no external dependencies required):

```bash
pip install -e ./mcp
ley-chilena-mcp
```

### Example MCP Client Configuration (JSON)

```json
{
  "mcpServers": {
    "ley-chilena": {
      "command": "python",
      "args": ["-m", "ley_chilena_mcp.server", "--repo-root", "/path/to/ley-chilena-lean"],
      "env": {
        "PYTHONPATH": "/path/to/ley-chilena-lean/mcp"
      }
    }
  }
}
```

## Running Tests

```bash
python -m unittest discover -s mcp/tests
```
