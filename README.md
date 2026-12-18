![Regression project: car prices](car-price-cover.jpeg)

# Regression Project: Car Prices

Which car specifications determine the price, and which regression model fits the data best?

This is the regression project: variable selection, assumption checks and model comparison on the 205 cars, ending in the specification that fits best. The econometric paper on the same data, [car-price-econometrics](https://github.com/Hamsa-Elasaal/car-price-econometrics), tests interactions and simultaneity instead.

## The question

The dataset has 26 variables, categorical and numerical. This project keeps only the numerical ones, thirteen explanatory variables against price, and asks a straight regression question: which of them carry the price, what goes wrong with the assumptions when they are all in one model, and which specification ends up fitting best.

## The data

205 cars, the same Geely Auto "Car Price Prediction" dataset used in the econometrics paper in [car-price-econometrics](https://github.com/Hamsa-Elasaal/car-price-econometrics). All categorical columns are dropped, leaving price and thirteen numerical predictors: wheelbase, carlength, carwidth, carheight, curbweight, enginesize, horsepower, peakrpm, boreratio, stroke, compressionratio, citympg and highwaympg.

Scatterplots against price come first, with a correlation for each pair:

| Predictor | r with price | Reading |
| --- | --- | --- |
| enginesize | 0.874 | strong positive |
| curbweight | 0.835 | strong positive |
| horsepower | 0.808 | strong positive |
| carwidth | 0.759 | strong positive |
| highwaympg | −0.698 | strong negative |
| citympg | −0.686 | strong negative |
| carlength | 0.683 | moderate to strong positive |
| wheelbase | 0.578 | moderate positive |
| boreratio | 0.553 | moderate positive |
| carheight | 0.119 | weak |
| peakrpm | −0.085 | very weak |
| stroke | 0.079 | very weak |
| compressionratio | 0.068 | very weak |

## The method

**The full model.** Price is regressed on all thirteen predictors and the output is read twice, once from the coefficient summary and once from the ANOVA table. The two disagree about which variables are significant, which the report takes as a sign that the assumptions do not hold rather than as a result in itself.

**Multicollinearity.** VIF is used with a threshold of 10. Three variables come in far above it, citympg at 27.13, highwaympg at 24.277 and curbweight at 16.413, so variables are dropped one at a time, highest VIF first, refitting after each drop until every VIF is acceptable.

**Assumptions.** The deterministic assumptions are checked first, then the residuals: expectation zero and constant variance, independence, normality through a Q-Q plot, and Cook's distance for influential points.

**The transformation.** Because the variance and the expectation of the errors fail, a log-log model is fitted, with price and the retained predictors all in logs, and the same checks are run again.

## Main finding

**The full model explains about 84% of the variation in price, but only five of the thirteen predictors are significant.** The F statistic is 83.78. The fitted equation is

price = −47,500 + 12,250·wheelbase − 94.68·carlength + 505.6·carwidth + 163.2·carheight + 1.885·curbweight + 117.3·enginesize − 1,003·boreratio − 3,035·stroke + 298.1·compressionratio + 30.81·horsepower + 2.375·peakrpm − 320.4·citympg + 202.8·highwaympg

and the significant slopes are carwidth, stroke, enginesize, compressionratio and peakrpm.

**Multicollinearity is the first thing that has to go.** citympg, highwaympg and curbweight carry VIFs of 27.13, 24.277 and 16.413, and the report removes citympg and then curbweight, refitting each time, until no VIF is left above the threshold.

**The log-log model fits better.** With price and the six retained predictors in logs, F rises from 83.78 to 119.2 and the model explains about 86% of the variation:

log(price) = −9.68663 + 2.04606·log(carwidth) + 0.45229·log(enginesize) − 0.37012·log(stroke) + 0.38778·log(compressionratio) + 0.61190·log(horsepower) − 0.44217·log(highwaympg)

Read as elasticities, a 1% rise in car width goes with a 2.04% higher price, 1% more horsepower with 0.61%, 1% more engine size with 0.45% and 1% more compression ratio with 0.39%, while 1% more stroke goes with 0.37% less and 1% more highway mpg with 0.44% less. All six are significant, and the confidence intervals exclude zero for each.

**The report's own conclusion is cautious.** The log-log model is the best of the specifications tried, the assumptions are mostly satisfied, but normality of the residuals stays doubtful even after removing outliers, and the report reads that as the car prices not following a normal pattern that a transformation can fix. Its verdict is that the model explains the variation well but is not reliable for prediction.

## This project and its sibling

Both car repos here work from the same 205-car dataset, so this one is worth reading next to the other:

- **car-price-regression** (this repo): the classic multiple-regression project. Variable selection, checking the assumptions, diagnostics, comparing specifications, and which model fits best. The question is what determines a car's price.
- **[car-price-econometrics](https://github.com/Hamsa-Elasaal/car-price-econometrics)**: the econometric paper. Does the body-type effect change with drive wheel (interaction), is there a break at 150 cubic inches (segmented regression), and is horsepower endogenous (Hausman, then 2SLS). The question is about the economics, not the fit.

## Tools used

R: `lm` for the regressions, `vif` for multicollinearity, `anova` for the ANOVA tables, `confint` for the intervals, and the base plotting functions for the scatterplots, residual plots, Q-Q plots, Cook's distance and the residual histogram.

## How to run / reproduce

Open `car-price-regression.R` in R or RStudio and install the packages it loads. Point the `read.csv` call at `CarPrice_Assignment.csv` from [car-price-econometrics](https://github.com/Hamsa-Elasaal/car-price-econometrics), or at the same dataset from Kaggle, and run the file top to bottom: the scatterplots and correlations, the full model with its summary and ANOVA, the VIF checks with citympg and curbweight removed, the assumption checks, then the log-log model with the same checks again.

## Contents

- `README.md`: this file.
- `car-price-cover.jpeg`: the cover image above.
- `car-price-regression.R`: the analysis script.
- `car-price-regression-report.pdf`: the full report, 24 pages, with the R code in the appendix.

## Notes

- Every figure quoted above comes from the report in this repository, `car-price-regression-report.pdf`.
- The report is included as submitted, with the four student ID numbers on its cover removed.
- The data file is not included here; it is the same 205-car dataset published in [car-price-econometrics](https://github.com/Hamsa-Elasaal/car-price-econometrics) as `CarPrice_Assignment.csv`, originally "Car Price Prediction" on Kaggle.
- The report notes its own limitation: the coefficient summary and the ANOVA table disagree on which predictors are significant in the full model, and it treats that as evidence that the assumptions fail.

---

Hamsa Hani Elassal · [github.com/Hamsa-Elasaal](https://github.com/Hamsa-Elasaal)
