# Chapitre 5 — Bases de sondage et échantillonnage
## Analyse méthodologique détaillée

**Source :** Manuel des Nations Unies 2026 sur les enquêtes auprès des ménages et des individus, chapitre 5 — Frames and Sampling.  
**Statut :** analyse et propositions de travail ; aucune adoption institutionnelle n'est présumée.

## 1. Objet et portée

La qualité d'une enquête dépend de la cohérence entre population cible, base de sondage, plan de sélection et méthodes d'estimation. Un questionnaire et une collecte de qualité ne compensent pas une base incomplète ou une sélection non probabiliste présentée comme représentative.

Le chapitre répond à deux questions : quelles unités appartiennent à la population étudiée et comment les identifier ? Selon quel mécanisme statistique les unités sont-elles sélectionnées ?

## 2. Section 5.1 — Introduction

Les populations évoluent sous l'effet des migrations, de l'urbanisation, des déplacements, de la construction ou de la disparition de logements et des changements de résidence. Une base doit donc être évaluée, actualisée et documentée.

Risques principaux : sous-couverture, surcouverture, doublons, informations obsolètes, localisation imprécise, incompatibilité des définitions et restrictions d'accès ou de confidentialité.

Avant le tirage, le dossier doit identifier la source, sa date, son unité, son champ, ses limites et les opérations d'actualisation prévues.

## 3. Section 5.2 — Inférence de l'échantillon à la population

### 3.1 Population cible, base et échantillon
La population cible est l'ensemble des unités sur lesquelles l'enquête souhaite produire des résultats. La base permet d'identifier les unités susceptibles d'être sélectionnées. L'échantillon est l'ensemble des unités effectivement sélectionnées.

La base peut différer de la population cible : certaines unités peuvent être absentes et d'autres présentes à tort. Ces écarts constituent des erreurs de couverture.

### 3.2 Unités statistiques
Le protocole distingue l'unité cible, l'unité de sondage à chaque degré, l'unité finale d'échantillonnage, l'unité d'observation et l'unité d'analyse. Elles peuvent être différentes : une enquête peut sélectionner des ménages, interroger leurs membres et produire des estimations individuelles.

### 3.3 Probabilités d'inclusion
Dans un plan probabiliste, chaque unité couverte possède une probabilité d'inclusion connue et positive :
\[
\pi_i=P(i\in s)
\]
Le poids initial est :
\[
d_i=\frac{1}{\pi_i}
\]
Dans un plan à plusieurs degrés, la probabilité globale est construite à partir des probabilités conditionnelles à chaque degré, selon le mécanisme effectivement appliqué.

### 3.4 Inférence et limites
L'inférence utilise les observations de l'échantillon pour estimer des caractéristiques de la population. Sa validité dépend de la couverture, du mécanisme de sélection, des probabilités, de la non-réponse, de la mesure et du traitement.

Un grand échantillon de convenance ne devient pas représentatif par sa seule taille. Il faut distinguer enquêtes probabilistes, enquêtes non probabilistes, études qualitatives et recensements.

### 3.5 Erreurs d'enquête
Les erreurs d'échantillonnage résultent de l'observation d'un échantillon. Les erreurs non liées à l'échantillonnage comprennent les erreurs de couverture, de non-réponse, de mesure, de traitement, de codification et de transmission. Une marge d'erreur ne résume pas toutes ces sources.

### 3.6 Domaines d'estimation
Les domaines doivent être définis avant le calcul de la taille. Les régions, milieux ou sous-populations peuvent nécessiter des allocations spécifiques. La présence d'une région dans l'échantillon ne garantit pas une précision suffisante.

## 4. Section 5.3 — Bases de sondage

### 4.1 Définition et critères de qualité
Une base peut être une liste de personnes, ménages, logements, entreprises, numéros de téléphone ou unités géographiques. Son évaluation porte sur la couverture, l'actualité, l'unicité, l'exactitude, la localisation, les variables auxiliaires, l'accessibilité juridique et technique, la confidentialité et la traçabilité.

### 4.2 Erreurs de couverture
La sous-couverture correspond à l'absence d'unités cibles ; la surcouverture à la présence d'unités hors champ ; les doublons à la répétition d'une même unité ; les informations obsolètes à des enregistrements qui ne permettent plus une identification fiable.

Les contrôles peuvent combiner comparaisons de sources, vérifications géographiques, listage de terrain et études pilotes. La proximité de deux totaux ne prouve pas que deux sources ont le même champ.

### 4.3 Sources possibles
Les sources examinables comprennent les registres administratifs et statistiques, les recensements, les bases d'enquêtes antérieures, les répertoires téléphoniques, la cartographie, les images satellitaires et d'autres sources numériques.

Chaque source doit être évaluée par rapport à la population cible. Un registre administratif peut omettre les personnes qui n'utilisent pas le service correspondant. Une base téléphonique ne couvre pas nécessairement les personnes sans téléphone ou les numéros partagés. Une image satellite ne permet pas à elle seule d'identifier les ménages éligibles.

### 4.4 Bases aréolaires
Une base aréolaire est constituée d'unités géographiques délimitées. Dans un plan ménages courant, des zones sont sélectionnées, puis les ménages y sont actualisés et listés avant le tirage final. Cette approche peut réduire les coûts de listage national, mais dépend de la qualité des limites, de la couverture et des mesures de taille.

### 4.5 Bases multiples
La combinaison de bases exige des règles d'identification des unités communes, de dédoublonnage, de définition des domaines couverts et de calcul des probabilités. Une simple fusion de fichiers ne produit pas automatiquement une base valide. Les formules de combinaison des probabilités ne sont utilisables que si les hypothèses sur les mécanismes de sélection sont justifiées.

### 4.6 Base maîtresse et rotation
Une base maîtresse peut coordonner les échantillons de plusieurs enquêtes et réduire les coûts de préparation. Elle n'impose pas un échantillon identique pour toutes les enquêtes. La rotation peut faciliter l'analyse des évolutions, mais doit prendre en compte attrition, effets de panel, confidentialité et changements de population.

### 4.7 Gestion des versions
Toute base utilisée pour un tirage doit être identifiée par une version, une date, une source et des règles de transformation. Les modifications sont journalisées. La base ayant servi au tirage est archivée sans modification rétroactive.

## 5. Section 5.4 — Échantillonnage

### 5.1 Plan de sondage
Le plan décrit les unités à chaque degré, les méthodes de sélection, les probabilités, la taille, l'allocation, les mesures de taille et les informations nécessaires à la pondération et à l'estimation de variance.

### 5.2 Échantillonnage aléatoire simple
Pour une population de taille N et un tirage sans remise de taille n :
\[
\pi_i=\frac{n}{N},\qquad d_i=\frac{N}{n}
\]
Cette méthode est simple mais suppose une liste complète ; elle peut être coûteuse lorsque les unités sont dispersées et insuffisante pour les petits domaines.

### 5.3 Échantillonnage systématique
L'intervalle est généralement I=N/n, avec un point de départ aléatoire. L'ordre de la liste doit être examiné car une périodicité peut affecter la sélection. Le protocole précise le tri, le départ et le traitement des arrondis.

### 5.4 Échantillonnage stratifié
La population est divisée en strates mutuellement exclusives et exhaustives, puis un échantillon est tiré dans chaque strate.

Allocation proportionnelle :
\[
n_h=n\frac{N_h}{N}
\]
Allocation de Neyman :
\[
n_h=n\frac{N_hS_h}{\sum_hN_hS_h}
\]
Les allocations non proportionnelles peuvent améliorer la précision dans les petits domaines, mais produisent des poids différents. Les variables de stratification doivent être fiables.

### 5.5 Échantillonnage en grappes
Les unités sont regroupées en grappes, souvent géographiques. La sélection de grappes réduit les déplacements, mais les unités d'une même grappe peuvent se ressembler et accroître la variance. Le nombre de grappes et le nombre d'unités par grappe doivent être arbitrés selon coûts et précision.

### 5.6 Échantillonnage à plusieurs degrés
Exemple : sélection des zones au premier degré, des ménages au deuxième, puis éventuellement d'une personne dans le ménage.
\[
\pi_i=\pi_i^{(1)}\times\pi_i^{(2)}\times\cdots\times\pi_i^{(k)}
\]
La probabilité de chaque degré doit correspondre à la sélection réellement exécutée. La sélection d'une personne dans le ménage ajoute une probabilité conditionnelle.

### 5.7 Tirage PPS
Le tirage à probabilité proportionnelle à la taille utilise une mesure de taille (MOS), par exemple le nombre de ménages d'une zone. Dans un cas simple sans unité de certitude :
\[
\pi_i=n\frac{MOS_i}{\sum_jMOS_j}
\]
Les probabilités supérieures à 1 exigent le traitement des unités de certitude et le recalcul des probabilités restantes. La qualité et la date de la MOS sont essentielles.

### 5.8 Échantillonnage à plusieurs phases
Une première phase recueille des informations de base auprès d'un échantillon large ; une phase ultérieure sélectionne un sous-échantillon pour une collecte approfondie. Les probabilités de chaque phase doivent être conservées.

### 5.9 Taille d'échantillon
Pour une proportion sous échantillonnage aléatoire simple :
\[
n_0=\frac{Z^2p(1-p)}{e^2}
\]
Correction de population finie :
\[
n=\frac{n_0}{1+\frac{n_0-1}{N}}
\]
Le dimensionnement final tient également compte du DEFF, de la non-réponse, des domaines, des coûts et de l'indicateur principal.

### 5.10 Effet de plan
\[
DEFF=\frac{Var(\hat\theta)_{plan}}{Var(\hat\theta)_{SRS}}
\]
Le DEFF dépend du plan et de l'indicateur. Il doit être justifié par des données antérieures, une étude pilote ou des hypothèses explicites ; ce n'est pas une constante universelle.

### 5.11 Non-réponse et allocation
Si le nombre de réponses complètes visé est n_c et le taux de réponse attendu r, une approximation de planification est n_s=n_c/r. Les unités éligibles, inéligibles et d'éligibilité inconnue doivent être distinguées.

L'allocation peut être proportionnelle, égale, de Neyman ou tenir compte des coûts et domaines. En grappes, davantage de grappes avec moins de ménages chacune peut améliorer la dispersion, mais augmenter les déplacements.

### 5.12 Logiciels et reproductibilité
R, Stata, Python ou des logiciels spécialisés peuvent être utilisés selon les compétences, licences et méthodes. Le logiciel ne remplace pas la validation méthodologique.

Le dossier conserve la base et sa version, le code, les paramètres, la graine aléatoire, les versions logicielles, les probabilités, le fichier final et le rapport de contrôles.

## 6. Implications pour l'INSTAD

Chaque dossier d'enquête devrait documenter : population cible et exclusions ; unités ; domaines ; source et diagnostic de base ; plan et probabilités à chaque degré ; taille et allocation ; hypothèses de précision et non-réponse ; poids initiaux et informations de variance ; code, graine et versions ; limites d'inférence et validation.

## 7. Correspondance GSBPM

Le chapitre se rattache principalement à :
- GSBPM 2.4 — Design frame and sample ;
- GSBPM 4.1 — Create frame and select sample.

Les opérations d'actualisation, de préparation et de contrôle doivent être coordonnées avec les autres sous-processus de conception et de collecte.

## 8. Conclusion

La qualité de l'échantillon résulte d'une chaîne cohérente : population cible, base adaptée, plan probabiliste, probabilités documentées, sélection reproductible et éléments nécessaires à l'estimation. L'INSTAD peut harmoniser ces pratiques tout en adaptant chaque plan aux objectifs et contraintes de l'enquête. Le contenu doit être vérifié avec le texte intégral du manuel et les autres normes applicables avant adoption.