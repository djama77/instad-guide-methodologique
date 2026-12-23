#!/usr/bin/env python3
"""Prépare une copie documentaire contrôlée pour la bibliothèque MkDocs.

Les sources restent à leur emplacement dans le dépôt. Seuls les fichiers Markdown
des répertoires explicitement listés sont copiés vers portail/docs/contenus.
"""
from pathlib import Path
import re
import shutil

ROOT = Path(__file__).resolve().parents[1]
PORTAL = ROOT / "portail"
DOCS = PORTAL / "docs"
CONTENT = DOCS / "contenus"

SOURCE_DIRS = [
    "01-REFERENCES-INTERNATIONALES",
    "02-ANALYSE-DES-18-CHAPITRES",
    "03-PROCEDURES-METHODOLOGIQUES-INSTAD",
    "05-OUTILS-ET-CANEVAS",
    "06-COLLECTE-DES-DONNEES",
]

EXCLUDED_FILES = {"MOD-08-cahier-tests-techniques.md"}

CHAPTER_TITLES = [
    "Introduction",
    "Vue d’ensemble du paysage des enquêtes",
    "Évaluation des besoins et lancement",
    "Gestion des enquêtes",
    "Conception des questionnaires",
    "Bases de sondage et échantillonnage",
    "Collecte des données",
    "Traitement des données",
    "Pondération",
    "Analyse statistique",
    "Diffusion statistique",
    "Mesure de l’éducation",
    "Gouvernance et victimisation",
    "Mesure du travail",
    "Mesure du patrimoine",
    "Perspective de genre",
    "Enquêtes auprès des personnes déplacées de force",
    "Enquêtes dans les petits États insulaires en développement",
]

def main():
    if CONTENT.exists():
        shutil.rmtree(CONTENT)
    CONTENT.mkdir(parents=True)

    copied = 0
    for relative in SOURCE_DIRS:
        source = ROOT / relative
        if not source.exists():
            continue
        for path in source.rglob("*.md"):
            if any(part.startswith(".") for part in path.relative_to(ROOT).parts):
                continue
            if path.name in EXCLUDED_FILES:
                continue
            target = CONTENT / path.relative_to(ROOT)
            target.parent.mkdir(parents=True, exist_ok=True)
            text = path.read_text(encoding="utf-8")
            text = re.sub(
                r"\\[[^\\]]+\\]\\([^)]*MOD-08-cahier-tests-techniques\\.md[^)]*\\)",
                "Le canevas de tests techniques n'est pas diffusé dans cette bibliothèque publique.",
                text,
            )
            target.write_text(text, encoding="utf-8")
            copied += 1

    chapter_lines = [
        "# Chapitres du guide",
        "",
        "Le manuel de référence comporte 18 chapitres, numérotés de 0 à 17. "
        "Les liens ci-dessous ouvrent les documents méthodologiques disponibles.",
        "",
    ]

    analysis_root = CONTENT / "02-ANALYSE-DES-18-CHAPITRES"
    collection_root = CONTENT / "06-COLLECTE-DES-DONNEES"
    for number, title in enumerate(CHAPTER_TITLES):
        chapter_lines.extend([f"## Chapitre {number} — {title}", ""])
        if number == 6:
            folder = collection_root
        else:
            matches = sorted(analysis_root.glob(f"chapitre-{number:02d}-*")) if analysis_root.exists() else []
            folder = matches[0] if matches else None

        if number == 7 and (folder is None or not folder.exists()):
            chapter_lines.append(
                "Contenu en attente d'intégration dans main. "
                "[Consulter la Pull Request de préparation du chapitre 7](https://github.com/djama77/instad-guide-methodologique/pull/13)."
            )
            chapter_lines.append("")
            continue

        if folder and folder.exists():
            files = sorted(folder.rglob("*.md"))
            if files:
                for file in files:
                    rel = "../" + file.relative_to(DOCS).as_posix()
                    label = file.stem.replace("-", " ").replace("_", " ").capitalize()
                    chapter_lines.append(f"- [{label}]({rel})")
            else:
                chapter_lines.append("Aucun fichier Markdown disponible dans la copie documentaire.")
        else:
            chapter_lines.append("Dossier documentaire non identifié dans la branche principale.")
        chapter_lines.append("")

    chapter_page = DOCS / "chapitres" / "index.md"
    chapter_page.parent.mkdir(parents=True, exist_ok=True)
    chapter_page.write_text("\n".join(chapter_lines), encoding="utf-8")

    inventory = DOCS / "contenus" / "index.md"
    inventory.parent.mkdir(parents=True, exist_ok=True)
    inventory.write_text(
        "# Documents indexés\n\n"
        f"Nombre de fichiers Markdown copiés lors de cette préparation : **{copied}**.\n\n"
        "Les documents sont consultables dans les rubriques et chapitres du portail. "
        "Les fichiers PDF, données, scripts et autres formats ne sont pas inclus dans cette première version.\n",
        encoding="utf-8",
    )
    resource_lines = [
        "# Procédures et canevas documentaires",
        "",
        "Cette rubrique rassemble les procédures méthodologiques et les canevas documentaires disponibles. "
        "Ces contenus restent des propositions tant qu'ils n'ont pas fait l'objet d'une validation institutionnelle.",
        "",
    ]
    for relative in [
        "03-PROCEDURES-METHODOLOGIQUES-INSTAD",
        "05-OUTILS-ET-CANEVAS",
        "06-COLLECTE-DES-DONNEES",
    ]:
        base = CONTENT / relative
        if not base.exists():
            continue
        for folder in sorted(p for p in base.iterdir() if p.is_dir()):
            documents = sorted(folder.rglob("*.md"))
            if not documents:
                continue
            resource_lines.extend([f"## {folder.name}", ""])
            for file in documents:
                rel = "../" + file.relative_to(DOCS).as_posix()
                label = file.stem.replace("-", " ").replace("_", " ").capitalize()
                resource_lines.append(f"- [{label}]({rel})")
            resource_lines.append("")

    resource_page = DOCS / "ressources" / "index.md"
    resource_page.parent.mkdir(parents=True, exist_ok=True)
    resource_page.write_text("\\n".join(resource_lines), encoding="utf-8")

    print(f"Préparation terminée : {copied} fichiers Markdown copiés.")

if __name__ == "__main__":
    main()
