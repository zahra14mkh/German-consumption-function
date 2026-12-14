# Estimating the German Consumption Function

**Seasonality, heteroskedasticity and autocorrelation in quarterly data (Stata)**

An econometrics project that estimates a linear consumption function for Germany using quarterly data (Q1/1991–Q3/2025, N = 139) and tests whether the classical OLS assumptions hold. The project covers OLS estimation, joint significance testing of seasonal dummies, heteroskedasticity diagnostics (residual plot, White's test), serial-correlation diagnostics (lagged-residual plot, Breusch–Godfrey test) and corrected inference with robust and Newey–West standard errors.

📄 **Full report:** [`report/German_Consumption_Function_Report.docx`](report/German_Consumption_Function_Report.docx)

---

## Model

$$
\text{Consumption}_t = \alpha + \beta\,\text{GDP}_t + \delta_2 Q2_t + \delta_3 Q3_t + \delta_4 Q4_t + u_t
$$

Consumption and GDP are real quarterly German series. Q1 is the reference quarter, so its dummy is omitted to avoid perfect multicollinearity.

## Key findings

- **GDP is a strong, precisely estimated driver of consumption.** The coefficient is 0.415 (t = 61.6 under conventional OLS), with R² = 0.966.
- **Quarter dummies add nothing.** None is individually significant, and the joint F-test gives F = 0.09, p = 0.967. A model without seasonal dummies explains consumption about equally well.
- **No significant heteroskedasticity.** The residual plot hints at higher dispersion at high GDP levels, but White's test does not reject homoskedasticity (χ²(8) = 10.04, p = 0.263). Robust standard errors are still reported as a safe choice.
- **Strong positive serial correlation.** The lagged-residual plot is clearly upward sloping, and the Breusch–Godfrey test with 4 lags rejects "no serial correlation" (χ²(4) = 92.44, p < 0.001).
- **Conclusions survive the correction.** With Newey–West standard errors (4 lags) the standard error of GDP roughly doubles (0.0067 → 0.0131), but GDP remains highly significant (t = 31.7). The conventional t-statistics overstated precision and should not be reported.

### Results summary

| Variable | Coefficient | Std. err. (OLS) | Std. err. (robust) | Std. err. (Newey–West) |
|---|---|---|---|---|
| GDP | 0.4148 | 0.0067 | 0.0070 | 0.0131 |
| Q2 | −0.0004 | 0.0016 | 0.0018 | 0.0008 |
| Q3 | 0.0003 | 0.0016 | 0.0015 | 0.0010 |
| Q4 | 0.0002 | 0.0016 | 0.0016 | 0.0008 |
| Constant | 0.0931 | 0.0045 | 0.0044 | 0.0082 |

### Diagnostic tests

| Test | H₀ | Statistic | p-value | Decision (5%) |
|---|---|---|---|---|
| Joint F-test, Q2–Q4 | δ₂ = δ₃ = δ₄ = 0 | F = 0.09 | 0.967 | Do not reject |
| White's test | Homoskedasticity | χ²(8) = 10.04 | 0.263 | Do not reject |
| Breusch–Godfrey (4 lags) | No serial correlation | χ²(4) = 92.44 | < 0.001 | Reject |

## Figures

**Heteroskedasticity check:** squared OLS residuals against real GDP. Dispersion looks larger at high GDP levels, but White's test does not confirm heteroskedasticity.

![Squared OLS residuals vs. real GDP](figures/squared_residuals_vs_gdp.png)

**Autocorrelation check:** OLS residuals against their first lag. The clear upward-sloping pattern points to positive serial correlation, which the Breusch–Godfrey test confirms.

![OLS residuals vs. lagged residuals](figures/residuals_vs_lagged_residuals.png)

## Methods and Stata commands

```stata
* Baseline OLS with quarter dummies (Q1 = reference)
reg consumption GDP i.quarter

* Heteroskedasticity: residual plot and White's test
estat imtest, white

* Heteroskedasticity-robust standard errors
reg consumption GDP i.quarter, robust

* Serial correlation: Breusch–Godfrey test with 4 lags
estat bgodfrey, lags(4) nomiss0

* Newey–West (HAC) standard errors, 4 lags
newey consumption GDP i.quarter, lag(4)
```

The complete, commented workflow (including data preparation, time-series setup and figures) is in the do-file.

## Repository structure

```
.
├── README.md
├── report/
│   └── German_Consumption_Function_Report.docx
├── data/
│   └── data.xlsx              # quarterly German macro data, Q1/1991–Q3/2025
├── code/
│   └── do_file.do             # full Stata workflow
├── logs/
│   └── log_file.log           # Stata output
└── figures/
    ├── squared_residuals_vs_gdp.png
    └── residuals_vs_lagged_residuals.png
```

## How to reproduce

1. Clone the repository.
2. Open Stata and set the working directory to the repository root:
   ```stata
   cd "path/to/repository"
   ```
3. Run the do-file:
   ```stata
   do code/do_file.do
   ```
4. Compare your output with the saved log in `logs/`.

**Requirements:** Stata (developed with Stata 19). No user-written packages are required.

## Data

Quarterly German macroeconomic data, Q1/1991 to Q3/2025 (139 observations), containing real consumption and real GDP.

## Limitations and possible extensions

- A high R² with two trending series can reflect a spurious regression. Stationarity and cointegration tests are a natural next step.
- Residual autocorrelation suggests dynamic misspecification. A lagged dependent variable or a model in growth rates or first differences could address it.
- The seasonal dummies may be uninformative because the series are likely already seasonally adjusted. This should be verified from the data source.

## Author

**Zahra Mohamadkhani**
