# LOT 1 — tests pédagogiques sur données entièrement synthétiques
# Dépendance : install.packages("survey")
options(stringsAsFactors = FALSE)
d <- read.csv("donnees_synthetiques.csv")

stopifnot(nrow(d) == 24L)
stopifnot(!anyDuplicated(d$id))
stopifnot(all(d$pi1 > 0 & d$pi1 <= 1))
stopifnot(all(d$pi2 > 0 & d$pi2 <= 1))
stopifnot(all(is.finite(d$y)))
stopifnot(all(d$reponse %in% c(0, 1)))

# Probabilité d'inclusion conjointe au niveau ménage et poids de base.
d$pi <- d$pi1 * d$pi2
d$poids_base <- 1 / d$pi
stopifnot(all(abs(d$poids_base - 4) < 1e-10))

# Ajustement illustratif de non-réponse : taux de réponse de 80 %.
# Ce facteur n'est appliqué qu'à titre de test de formule, pas à l'échantillon
# complet ci-dessous, dont les 24 lignes sont répondantes.
taux_reponse <- 0.80
facteur_nr <- 1 / taux_reponse
stopifnot(abs(facteur_nr - 1.25) < 1e-10)
stopifnot(abs(4 * facteur_nr - 5) < 1e-10)

# Estimations pondérées manuelles.
d$poids_final <- d$poids_base
moyenne_ponderee <- weighted.mean(d$y, d$poids_final)
moyenne_simple <- mean(d$y)
total_pondere <- sum(d$y * d$poids_final)
stopifnot(abs(moyenne_ponderee - mean(d$y)) < 1e-10)
stopifnot(abs(total_pondere - 4 * sum(d$y)) < 1e-10)

# Plan stratifié à grappes : 2 strates, 4 PSU par strate.
if (!requireNamespace("survey", quietly = TRUE)) {
  stop("Package 'survey' absent. Exécuter install.packages('survey').")
}
des <- survey::svydesign(
  ids = ~psu,
  strata = ~strate,
  weights = ~poids_final,
  data = d,
  nest = TRUE
)
res <- survey::svymean(~y, des)
stopifnot(is.finite(as.numeric(coef(res))))
stopifnot(is.finite(as.numeric(survey::SE(res))))

cat("TESTS R : REUSSITE\n")
cat("Moyenne simple/pondérée (poids constants) :", moyenne_ponderee, "\n")
cat("Total pondéré :", total_pondere, "\n")
cat("Erreur-type tenant compte du plan :", as.numeric(SE(res)), "\n")
