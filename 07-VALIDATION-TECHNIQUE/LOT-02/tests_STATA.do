* LOT 2 — Plans de sondage ; données synthétiques
clear all
set more off
import delimited "cadre_synthetique.csv", clear

* Structure du cadre
assert _N == 160
isid id
bysort strate psu: assert _N == 5
egen byte tagpsu = tag(strate psu)
bysort strate: egen npsu = total(tagpsu)
assert npsu == 8

* T01 — SRS théorique de 30/160
scalar pi_srs = 30/160
scalar w_srs = 1/pi_srs
assert abs(pi_srs-.1875)<1e-10
assert abs(w_srs-5.3333333333)<1e-8

* T02 — Plan stratifié à deux degrés : 2/8 PSU et 3/5 ménages
scalar pi1 = 2/8
scalar pi2 = 3/5
scalar pi_2deg = pi1*pi2
scalar w_2deg = 1/pi_2deg
assert abs(pi_2deg-.15)<1e-10
assert abs(w_2deg-6.6666666667)<1e-8

* T03 — Plan en grappes à un degré : 3/8 PSU
scalar pi_cluster = 3/8
scalar w_cluster = 1/pi_cluster
assert abs(pi_cluster-.375)<1e-10
assert abs(w_cluster-2.6666666667)<1e-8

* T04 — Tirage reproductible de deux PSU par strate, puis trois ménages/PSU
set seed 20261223
egen byte tag = tag(strate psu)
gen double u_psu = runiform() if tag
bysort strate (u_psu): gen byte rang_psu = sum(tag) if tag
gen byte psu_keep = (rang_psu<=2) if tag
bysort strate psu: egen byte keep_psu = max(psu_keep)
gen double u_hh = runiform() if keep_psu==1
bysort strate psu (u_hh): gen byte rang_hh = sum(keep_psu==1 & !missing(u_hh)) if keep_psu==1
gen byte keep_hh = (rang_hh<=3) if keep_psu==1
count if keep_hh==1
assert r(N)==24

* Poids de base et moyenne pondérée (le poids est constant dans cet exemple)
gen double pi = .15 if keep_hh==1
gen double poids = 1/pi if keep_hh==1
assert abs(poids-6.6666666667)<1e-8 if keep_hh==1
encode strate, gen(strate_id)
encode psu, gen(psu_id)
svyset psu_id [pweight=poids], strata(strate_id) singleunit(centered)
svy, subpop(if keep_hh==1): mean y

* T05 — PPS avec certitude : vérification arithmétique indépendante
* Taille PSU : 120,60,40,30,20,10,10,10 ; somme pi = 3.
scalar pi1_pps = 1
scalar pi2_pps = 2*60/180
scalar pi3_pps = 2*40/180
scalar pi4_pps = 2*30/180
scalar pi5_pps = 2*20/180
scalar pi6_pps = 2*10/180
scalar pi7_pps = 2*10/180
scalar pi8_pps = 2*10/180
scalar sum_pi_pps = pi1_pps+pi2_pps+pi3_pps+pi4_pps+pi5_pps+pi6_pps+pi7_pps+pi8_pps
assert abs(sum_pi_pps-3)<1e-10
assert pi1_pps==1

display "LOT 2 STATA : TESTS REUSSIS"
display "Poids SRS = " %9.4f w_srs
display "Poids deux degres = " %9.4f w_2deg
display "Poids grappes = " %9.4f w_cluster
