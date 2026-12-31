#!/usr/bin/env python3
"""Validate repository JSON and basic n8n workflow graph integrity."""
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
errors = []
json_files = sorted(ROOT.rglob("*.json"))

for path in json_files:
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
    except Exception as exc:
        errors.append(f"{path.relative_to(ROOT)}: invalid JSON: {exc}")
        continue

    if path.parts[0] == "workflows" and isinstance(data, dict) and "nodes" in data:
        names = {node.get("name") for node in data.get("nodes", [])}
        if len(names) != len(data.get("nodes", [])):
            errors.append(f"{path.relative_to(ROOT)}: duplicate node names")
        for source, groups in data.get("connections", {}).items():
            if source not in names:
                errors.append(f"{path.relative_to(ROOT)}: unknown connection source {source}")
            for group in groups.get("main", []):
                for edge in group:
                    if edge.get("node") not in names:
                        errors.append(f"{path.relative_to(ROOT)}: unknown connection target {edge.get('node')}")

if errors:
    print("\n".join(errors))
    sys.exit(1)

print(f"Validated {len(json_files)} JSON files.")
