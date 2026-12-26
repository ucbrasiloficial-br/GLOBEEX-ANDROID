#!/usr/bin/env python3
"""Importa horários públicos da ANTT para o catálogo GLOBEEX.

Os dados são informativos: não representam tarifa, assento disponível ou reserva.
"""
import csv
import io
import json
import re
import urllib.request
from datetime import datetime, timezone
from pathlib import Path

PACKAGE_URL = "https://dados.antt.gov.br/api/3/action/package_show?id=gerenciamento-de-autorizacoes"
OUT = Path("backend/cloudflare-worker/public/antt-horarios.json")
MONTHS = {
    "jan": 1, "fev": 2, "mar": 3, "abr": 4, "mai": 5, "jun": 6,
    "jul": 7, "ago": 8, "set": 9, "out": 10, "nov": 11, "dez": 12,
    "january": 1, "february": 2, "march": 3, "april": 4, "may": 5,
    "june": 6, "july": 7, "august": 8, "september": 9, "october": 10,
    "november": 11, "december": 12,
}

def get_json(url):
    req = urllib.request.Request(url, headers={"User-Agent": "GLOBEEX-public-data-sync/1.0"})
    with urllib.request.urlopen(req, timeout=60) as response:
        return json.loads(response.read().decode("utf-8-sig"))

def resource_period(resource):
    label = (resource.get("name") or "") + " " + (resource.get("description") or "")
    match = re.search(r"(jan|fev|mar|abr|mai|jun|jul|ago|set|out|nov|dez)[a-z]*[\s_-]*(20\d{2})", label, re.I)
    if not match:
        match = re.search(r"(20\d{2})[\s_-]*(0?[1-9]|1[0-2])", label)
        if match:
            return int(match.group(1)), int(match.group(2))
        return (0, 0)
    return int(match.group(2)), MONTHS.get(match.group(1).lower()[:3], 0)

def main():
    package = get_json(PACKAGE_URL)
    if not package.get("success"):
        raise RuntimeError("Não foi possível consultar o catálogo CKAN da ANTT.")
    resources = package["result"].get("resources", [])
    candidates = [
        r for r in resources
        if (r.get("format") or "").lower() in ("csv", "text/csv")
        and "hor" in ((r.get("name") or "") + " " + (r.get("description") or "")).lower()
        and r.get("url")
    ]
    if not candidates:
        raise RuntimeError("O catálogo da ANTT não retornou um CSV de horários.")
    resource = max(candidates, key=resource_period)
    req = urllib.request.Request(resource["url"], headers={"User-Agent": "GLOBEEX-public-data-sync/1.0"})
    with urllib.request.urlopen(req, timeout=120) as response:
        raw = response.read()
    text = raw.decode("utf-8-sig", errors="replace")
    sample = text[:8192]
    try:
        dialect = csv.Sniffer().sniff(sample, delimiters=";,|\t")
    except csv.Error:
        dialect = csv.excel
        dialect.delimiter = ";"
    reader = csv.DictReader(io.StringIO(text), dialect=dialect)
    rows = []
    for row in reader:
        row = {str(k or "").strip().lower(): (v or "").strip() for k, v in row.items()}
        route = row.get("descricao_linha", "")
        company = row.get("razao_social", "")
        if not route or not company:
            continue
        rows.append({
            "company": company,
            "cnpj": row.get("cnpj", ""),
            "prefix": row.get("prefixo", ""),
            "route": route,
            "vehicle": row.get("tipo_veiculo", ""),
            "direction": row.get("sentido", ""),
            "time": row.get("horario", ""),
            "weekdays": {
                day: row.get(day, "") for day in
                ("segunda_feira", "terca_feira", "quarta_feira", "quinta_feira",
                 "sexta_feira", "sabado", "domingo")
            },
            "months": {
                month: row.get(month, "") for month in
                ("janeiro", "fevereiro", "marco", "abril", "maio", "junho",
                 "julho", "agosto", "setembro", "outubro", "novembro", "dezembro")
            },
        })
    payload = {
        "source": "ANTT - Dados Abertos",
        "sourceUrl": resource["url"],
        "dataset": resource.get("name", ""),
        "sourceUpdatedAt": resource.get("last_modified") or resource.get("created"),
        "syncedAt": datetime.now(timezone.utc).isoformat(),
        "license": "Creative Commons Atribuição (conforme metadados do recurso)",
        "recordCount": len(rows),
        "notice": "Horários cadastrados; não confirmam operação no dia, tarifa, poltrona disponível ou autorização de venda.",
        "trips": rows,
    }
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps(payload, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    print(f"Importados {len(rows)} registros de {resource.get('name')}")

if __name__ == "__main__":
    main()
