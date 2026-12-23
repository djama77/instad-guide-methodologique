# Bibliothèque documentaire publique

Ce dossier contient la configuration du portail MkDocs. Les documents sources restent dans leurs emplacements actuels à la racine du dépôt.

## Construction locale

Depuis la racine du dépôt :

~~~bash
python portail/prepare_docs.py
python -m pip install "mkdocs>=1.6,<2"
python -m mkdocs build --config-file portail/mkdocs.yml
~~~

Le site généré est placé dans site/ à la racine. Pour prévisualiser :

~~~bash
python -m mkdocs serve --config-file portail/mkdocs.yml
~~~

## Synchronisation documentaire

prepare_docs.py copie uniquement les fichiers Markdown des répertoires explicitement listés dans le script. Les fichiers PDF, données, scripts et autres formats ne sont pas copiés.

Le chapitre 7 est signalé comme en attente tant que son dossier n'est pas présent dans main. La bibliothèque ne récupère pas automatiquement le contenu d'une Pull Request ouverte.

## Publication

Le workflow .github/workflows/deploy-bibliotheque.yml vérifie la construction lors d'une Pull Request. Après fusion dans main, il construit et déploie le site sur GitHub Pages, si Pages est activé avec la source « GitHub Actions » dans les paramètres du dépôt.
