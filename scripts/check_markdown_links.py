#!/usr/bin/env python3
"""Check local Markdown links without network access."""
from pathlib import Path
import re
import sys
from urllib.parse import unquote, urlsplit

# GitHub Actions starts the step in the checked-out repository root.
ROOT = Path.cwd().resolve()
LINK = re.compile(r'!?\[[^\]]*\]\((<[^>]+>|[^)]+)\)')
errors = []
checked = 0

for source in sorted(ROOT.rglob("*.md")):
    if ".git" in source.parts:
        continue
    try:
        content = source.read_text(encoding="utf-8")
    except UnicodeDecodeError:
        errors.append(f"{source.relative_to(ROOT)}: fichier non UTF-8")
        continue
    for match in LINK.finditer(content):
        raw = match.group(1).strip()
        if raw.startswith("<") and raw.endswith(">"):
            raw = raw[1:-1]
        raw = raw.split(maxsplit=1)[0]
        parsed = urlsplit(raw)
        if parsed.scheme or parsed.netloc or not parsed.path:
            continue
        target = unquote(parsed.path)
        candidate = (source.parent / target).resolve() if not target.startswith("/") else (ROOT / target.lstrip("/")).resolve()
        try:
            candidate.relative_to(ROOT)
        except ValueError:
            errors.append(f"{source.relative_to(ROOT)}: lien sortant du dépôt: {raw}")
            continue
        checked += 1
        if not candidate.exists():
            errors.append(f"{source.relative_to(ROOT)}: cible introuvable: {raw}")

print(f"Liens locaux vérifiés : {checked}")
if errors:
    print(f"Erreurs : {len(errors)}")
    for error in errors:
        print(f" - {error}")
    sys.exit(1)
print("Aucun lien local cassé détecté.")
