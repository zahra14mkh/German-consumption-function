# Estimating the German Consumption Function

How closely does household consumption track GDP in Germany? I used Stata to estimate a linear consumption function with 139 quarterly observations from 1991 Q1 to 2025 Q3.

[Full report (PDF)](German%20Consumption%20Function%20Report.pdf) · [Stata code](do%20file.do) · [Regression output](log%20file.log)

## Key finding

Comparing the same quarter across years, **€1 billion higher real GDP was associated with about €415 million higher real consumption**. The model includes quarterly indicators with Q1 as the reference and explains 96.6% of the variation in consumption.

## How serial correlation affects the estimate

Residuals tended to stay above or below zero across consecutive quarters. Accounting for this pattern with Newey–West standard errors nearly doubled the standard error of the GDP coefficient. The estimate remained statistically significant, with a 95% confidence interval of **0.389 to 0.441**.

![Residuals vs. lagged residuals](figures/residuals_vs_lagged_residuals.png)

| Method | GDP coefficient | Standard error | t-statistic |
|---|---:|---:|---:|
| Conventional OLS | 0.4148 | 0.0067 | 61.60 |
| Heteroskedasticity-robust | 0.4148 | 0.0070 | 59.43 |
| Newey–West (4 lags) | 0.4148 | 0.0131 | 31.74 |

## Diagnostic tests

| Test | p-value | Finding |
|---|---:|---|
| Joint F-test for Q2–Q4 (OLS) | 0.9667 | No significant seasonal differences under conventional OLS inference |
| White’s test | 0.2625 | No significant evidence of heteroskedasticity |
| Breusch–Godfrey (4 lags) | < 0.001 | Strong evidence of serial correlation |

The analysis measures an association. Establishing a long-run relationship would require further testing for stationarity and cointegration.

**Zahra Mohamadkhani** · Applied Econometrics · Philipps-Universität Marburg
