# Estimating the German Consumption Function

How closely does real household consumption track real GDP in Germany? This Stata project uses **139 quarterly observations from 1991 Q1 to 2025 Q3** to estimate that relationship and examine how serial correlation affects its precision.

[Read the report](German%20Consumption%20Function%20Report.pdf) · [View the Stata script](1.do) · [Inspect the regression output](1.log)

## Main finding

Holding the quarter of the year constant, a €1 billion increase in real GDP is associated with approximately **€415 million more in real personal consumption expenditure**. The estimated slope is 0.4148 across all three specifications below. What changes is the uncertainty around it.

| Standard error estimator | GDP standard error | t-statistic | 95% confidence interval |
|---|---:|---:|---:|
| Conventional OLS | 0.00673 | 61.60 | [0.402, 0.428] |
| Heteroskedasticity-robust | 0.00698 | 59.43 | [0.401, 0.429] |
| Newey–West, 4 lags | 0.01307 | 31.74 | [0.389, 0.441] |

Accounting for serial correlation nearly doubles the conventional standard error. The Newey–West confidence interval still lies entirely above zero.

## Model and diagnostics

The model uses Q1 as the reference quarter. Each quarter indicator measures the average difference in consumption relative to Q1 at the same level of GDP.

$$
C_t = \alpha + \beta GDP_t + \delta_2 Q_{2,t} + \delta_3 Q_{3,t} + \delta_4 Q_{4,t} + u_t
$$

| Diagnostic | Statistic | p-value | Interpretation |
|---|---:|---:|---|
| Joint F-test for Q2–Q4, conventional OLS | F(3, 134) = 0.09 | 0.9667 | Little evidence of seasonal differences under conventional inference |
| White’s test | χ²(8) = 10.04 | 0.2625 | No statistically significant evidence of heteroskedasticity |
| Breusch–Godfrey test | χ²(4) = 92.44 | < 0.001 | Strong evidence of serial correlation |

The residual plots in the report show why the last result matters. Quarters with consumption above the fitted value tend to be followed by similar quarters. The analysis therefore uses Newey–West standard errors with a maximum lag of four quarters for inference on GDP.

The model explains 96.6% of the sample variation in consumption. Both series may trend over time, and the analysis does not test for stationarity or cointegration. The slope describes an association and cannot establish a causal effect.

## Reproduce the analysis

You need Stata and the original course dataset, `AEA2627.dta`. The dataset is not included. The PDF and log contain the results for readers without access to the data.

1. Save `1.do` and `AEA2627.dta` in the same folder.
2. Open `1.do` in Stata’s Do-file Editor and change the `cd` line to that folder.
3. Save any open work in Stata, then run the full script. It clears the current dataset and replaces existing output files with the same names.

The script expects `pce`, `gdp`, `consumption`, `GDP`, and `date`. It constructs quarter indicators assuming consecutive observations starting in 1991 Q1.

| Generated file | Contents |
|---|---|
| `AEA2627.log` | Stata output, included here as `1.log` |
| `Figure1.png` | Squared OLS residuals against real GDP |
| `Figure2.png` | OLS residuals against the previous quarter’s residuals |

## Author

**Zahra Mohamadkhani** · Applied Econometrics · Philipps-Universität Marburg · Winter semester 2026/27
