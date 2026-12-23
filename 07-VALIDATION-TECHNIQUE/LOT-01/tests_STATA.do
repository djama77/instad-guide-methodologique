* LOT 1 — tests pédagogiques sur données entièrement synthétiques
clear all
set more off

import delimited "donnees_synthetiques.csv", clear

* Contrôles de structure et d'identifiants
assert _N == 24
isid id
assert pi1 > 0 & pi1 <= 1
assert pi2 > 0 & pi2 <= 1
assert inlist(reponse,0,1)
assert !missing(y)

* Probabilité globale et poids de base
generate double pi = pi1*pi2
generate double poids_base = 1/pi
assert abs(poids_base-4) < 1e-10

* Test de facteur de non-réponse, hypothèse illustrative de 80 %
scalar taux_reponse = .80
scalar facteur_nr = 1/taux_reponse
assert abs(facteur_nr-1.25) < 1e-10

* Les 24 unités du fichier sont répondantes ; poids final = poids de base
generate double poids_final = poids_base
summarize y [aw=poids_final]
scalar moyenne_ponderee = r(mean)
assert abs(moyenne_ponderee - 21.5) < 1e-10

* Déclaration du plan stratifié à grappes
encode strate, generate(strate_num)
encode psu, generate(psu_num)
svyset psu_num [pweight=poids_final], strata(strate_num) singleunit(centered)
svy: mean y
estat effects

display "TESTS STATA : REUSSITE"
display "Moyenne ponderee = " %9.4f moyenne_ponderee
