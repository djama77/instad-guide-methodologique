# LOT 2 — Plans de sondage ; données entièrement synthétiques
options(stringsAsFactors = FALSE)
d <- read.csv("cadre_synthetique.csv")
stopifnot(nrow(d) == 160L, !anyDuplicated(d$id))
stopifnot(length(unique(d$strate)) == 4L)
stopifnot(all(table(interaction(d$strate, d$psu, drop=TRUE)) == 5L))

# T01 — SRS simple sans remise : pi et poids théoriques.
N <- nrow(d); n <- 30L
pi_srs <- n/N
w_srs <- 1/pi_srs
stopifnot(abs(pi_srs - 0.1875) < 1e-12, abs(w_srs - 160/30) < 1e-12)

# T02 — Stratifié à deux degrés : 2 PSU/8, puis 3 ménages/5.
pi1 <- 2/8; pi2 <- 3/5; pi2deg <- pi1*pi2
w2deg <- 1/pi2deg
stopifnot(abs(pi2deg - 0.15) < 1e-12, abs(w2deg - 20/3) < 1e-12)

# T03 — En grappes à un degré : 3 PSU/8, tous les ménages retenus.
pi_cluster <- 3/8; w_cluster <- 1/pi_cluster
stopifnot(abs(pi_cluster - 0.375) < 1e-12, abs(w_cluster - 8/3) < 1e-12)

# T04 — PPS avec unité de certitude : méthode itérative de pi_i.
# Tailles : total 300 ; taille d'échantillon fixe 3.
M <- c(120,60,40,30,20,10,10,10)
names(M) <- paste0("PSU", seq_along(M))
pps_pi <- function(M, n) {
  pi <- rep(NA_real_, length(M)); active <- rep(TRUE, length(M)); remaining <- n
  repeat {
    p <- remaining * M[active] / sum(M[active])
    idx <- which(active)
    certain <- idx[p >= 1 - 1e-12]
    if (!length(certain)) {
      pi[idx] <- p
      break
    }
    pi[certain] <- 1
    active[certain] <- FALSE
    remaining <- remaining - length(certain)
    if (remaining == 0) { pi[active] <- 0; break }
  }
  pi
}
pi_pps <- pps_pi(M, 3)
stopifnot(abs(sum(pi_pps)-3) < 1e-10)
stopifnot(pi_pps[1] == 1)
stopifnot(all(pi_pps[-1] > 0 & pi_pps[-1] < 1))
stopifnot(all(pi_pps <= 1 & pi_pps >= 0))

# T05 — Tirage PPS systématique à partir des pi d'inclusion.
pps_systematic <- function(pi, seed=20261223) {
  stopifnot(all(pi >= 0 & pi <= 1), abs(sum(pi)-round(sum(pi))) < 1e-8)
  set.seed(seed); m <- as.integer(round(sum(pi)))
  certainty <- which(pi >= 1-1e-12)
  selected <- certainty
  remain <- setdiff(seq_along(pi), certainty)
  r <- m - length(certainty)
  if (r > 0) {
    q <- pi[remain]
    # La somme des probabilités restantes est un entier r.
    start <- runif(1, 0, 1)
    cum <- cumsum(q)
    for (k in 0:(r-1)) {
      hit <- which(cum >= start+k)[1]
      if (!is.na(hit)) selected <- c(selected, remain[hit])
    }
  }
  unique(selected)
}
sel_pps <- pps_systematic(pi_pps)
stopifnot(length(sel_pps)==3L, 1L %in% sel_pps)

# T06 — Sélections aléatoires reproductibles.
set.seed(20261223)
srs_ids <- sample(d$id, 30, replace=FALSE)
stopifnot(length(srs_ids)==30L, !anyDuplicated(srs_ids))
set.seed(20261223)
psu_by_stratum <- unlist(lapply(split(unique(d[c("strate","psu")]), unique(d[c("strate","psu")])$strate),
  function(x) sample(x$psu, 2, replace=FALSE)), use.names=FALSE)
stopifnot(length(psu_by_stratum)==8L)

# T07 — Vérification des totaux et moyennes de population synthétique.
pop_total <- sum(d$y); pop_mean <- mean(d$y)
stopifnot(is.finite(pop_total), is.finite(pop_mean))

# T08 — Estimation avec plan stratifié à deux degrés.
set.seed(20261223)
sample_psu <- do.call(rbind, lapply(split(unique(d[c("strate","psu")]), unique(d[c("strate","psu")])$strate),
  function(x) transform(x[sample(seq_len(nrow(x)),2),], dummy=1)))
samp <- do.call(rbind, lapply(seq_len(nrow(sample_psu)), function(i) {
  z <- d[d$psu==sample_psu$psu[i],]
  z[sample(seq_len(nrow(z)),3),]
}))
samp$pi <- (2/8)*(3/5)
samp$w <- 1/samp$pi
stopifnot(nrow(samp)==24L, all(abs(samp$w-20/3)<1e-10))
if (!requireNamespace("survey", quietly=TRUE)) stop("Installer le package survey.")
samp$fpc1 <- 8\nsamp$fpc2 <- 5\ndes <- survey::svydesign(ids=~psu+id, strata=~strate, fpc=~fpc1+fpc2, weights=~w, data=samp, nest=TRUE)
est <- survey::svymean(~y, des)
stopifnot(is.finite(as.numeric(coef(est))), is.finite(as.numeric(survey::SE(est))))

cat("LOT 2 R : TESTS REUSSIS\n")
cat("Population synthétique :",N,"ménages ; total =",pop_total,"; moyenne =",pop_mean,"\n")
cat("Poids SRS =",w_srs,"; poids deux degrés =",w2deg,"; poids grappes =",w_cluster,"\n")
cat("PPS pi :",paste(round(pi_pps,6),collapse=", "),"; PSU sélectionnées :",paste(sel_pps,collapse=", "), "\n")
