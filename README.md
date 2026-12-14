# GDP and Household Consumption in Germany

[Full report (PDF)](German%20Consumption%20Function%20Report.pdf) · [Dataset (Excel)](data.xlsx) · [Stata code](do_file.do) · [Regression output](log_file.log)

How closely does real household consumption track real GDP in Germany, and how much does serial correlation affect the precision of that estimate?

**The main result** is that €1 billion higher real GDP was associated with about **€415 million higher real consumption**, holding the quarter of the year constant. Accounting for serial correlation nearly doubled the standard error, but the association remained statistically significant.

## Data and model

The dataset contains 139 quarterly observations from 1991 Q1 to 2025 Q3. I used Stata to estimate the following model by ordinary least squares (OLS).

**Consumption = α + β × GDP + δ₂ × Q2 + δ₃ × Q3 + δ₄ × Q4 + ε**

Here, **Consumption** represents real personal consumption expenditure, and **GDP** represents real gross domestic product. The quarter indicators capture seasonal differences relative to Q1 at a given level of GDP. The model explains 96.6% of the variation in consumption.

## Why serial correlation matters

Each point in the plot compares one quarter’s residual with the previous quarter’s residual. The upward pattern shows that when consumption exceeded the model’s prediction in one quarter, it tended to exceed it again in the next.

![Scatter plot of quarterly residuals against the previous quarter’s residuals, showing a positive relationship](figures/residuals_vs_lagged_residuals.png)

| Standard error estimator | GDP coefficient | Standard error | t-statistic |
|---|---:|---:|---:|
| Conventional OLS | 0.4148 | 0.0067 | 61.60 |
| Heteroskedasticity-robust | 0.4148 | 0.0070 | 59.43 |
| Newey–West (4 lags) | 0.4148 | 0.0131 | 31.74 |

Correcting for heteroskedasticity alone changed the standard error very little. Newey–West accounts for both heteroskedasticity and serial correlation. With four quarterly lags, the **95% confidence interval for the GDP coefficient is 0.389 to 0.441**.

## Diagnostic tests

| Test | Statistic | p-value | Interpretation |
|---|---:|---:|---|
| Joint F-test for Q2–Q4 | F(3, 134) = 0.09 | 0.9667 | No evidence of seasonal differences under conventional OLS inference |
| White’s test | χ²(8) = 10.04 | 0.2625 | No significant evidence of heteroskedasticity |
| Breusch–Godfrey test | χ²(4) = 92.44 | < 0.001 | Strong evidence of serial correlation |

Because the joint seasonal test uses conventional standard errors, its result warrants caution. The GDP coefficient describes an association. The analysis does not establish causality or test whether the two series share a long-run equilibrium.

## Using the Excel data in Stata

The dataset is provided in Excel format, and the complete econometric analysis is available in the Stata do-file.


**Zahra Mohamadkhani** · Applied Econometrics · Philipps-Universität Marburg
