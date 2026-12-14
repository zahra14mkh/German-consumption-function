********************************************************************
*                    Applied Econometrics
*                  Philipps University Marburg
*                   Winter semester 2026/2027
*                     Zahra Mohamadkhani
********************************************************************

clear
clear matrix
capture log close

set linesize 120

cd "C:\Users\SAM-Tech\Downloads"

log using "AEA2627.log", replace

use "AEA2627.dta", clear

keep pce gdp consumption GDP date

* dataset

browse
describe
summarize
list in 1/5

* Data

tsset date, quarterly

* Generate quarter numbers from 1 to 4, starting with Q1 1991
* I do this so i can generate quarter numbers from 1 to 4, with n observations, +1 is for this to convert the numbers to seasonal numbers

gen quarter=mod(_n-1,4)+1
tab quarter

*  OLS regression

reg consumption GDP i.quarter

predict residual_a, resid
label variable residual_a "Residuals"

*  dummies

test 2.quarter 3.quarter 4.quarter

*  Graphical analysis of heteroskedasticity

gen residual_a_sq=residual_a^2
label variable residual_a_sq "Squared Residuals"

twoway (scatter residual_a_sq GDP), title("Squared Residuals vs. Real GDP") xtitle("Real GDP") ytitle("Squared Residuals")

graph export "Figure1.png", replace

*  White's test for heteroskedasticity

estat imtest, white

*  OLS regression with robust standard errors

reg consumption GDP i.quarter, robust



*  Graphical analysis of autocorrelation

reg consumption GDP i.quarter

predict residual2a, resid
label variable residual2a "Residuals"

twoway (scatter residual2a L1.residual2a), title("Residuals vs. Lagged Residuals") xtitle("Residuals (t-1)") ytitle("Residuals (t)")

graph export "Figure2.png", replace

*  Breusch-Godfrey test for autocorrelation

estat bgodfrey, lags(4) nomiss0

*  Newey–West
newey consumption GDP i.quarter, lag(4)

* Finish the session

cap log close
clear
exit
