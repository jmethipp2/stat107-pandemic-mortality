# Excess Deaths in the U.S. During the COVID-19 Pandemic

## Files

- `data/cdc_monthly_mortality.csv`: the raw data, "AH Monthly Provisional
  Counts of Deaths for Select Causes of Death by Sex, Age, and Race and
  Hispanic Origin" from the CDC (downloaded from healthdata.gov).
- `00_requirements.R`: installs and loads the package we use (`plot.matrix`).
- `01_funct_DataCleaning.R`: functions for cleaning the data.
- `02_funct_DataProcessing.R`: functions for creating new variables and
  comparing deaths with 2019.
- `03_funct_Plots.R`: functions for making the plots.
- `04_funct_Tests.R`: functions for the t-tests and the comparison of
  COVID-19 deaths with excess deaths from other causes.
- `05_funct_Models.R`: functions for the linear models.
- `11_DataCleaning.Rmd`: cleans the raw data and saves `12_DataSaving.RData`.
- `12_DataSaving.RData`: the clean data.
- `21_DataProcessing.Rmd`: creates new variables, compares deaths with 2019,
  and saves `22_DataSaving.RData`.
- `22_DataSaving.RData`: the processed data.
- `31_DataVisualization.Rmd`: plots and summary statistics, with explanations
  of what they show.
- `41_Tests.Rmd`: runs the t-tests and the comparison of COVID-19 deaths with
  excess deaths from other causes.
- `51_Models.Rmd`: fits the linear models and checks their residuals.
- `FinalReport.Rmd`: our report.
- `FinalReport.pdf`: the knitted report.

## Packages

We use one package, `plot.matrix`, for the heatmaps. To install it, run this
line once in the RStudio Console:

```r
install.packages("plot.matrix")
```

`00_requirements.R` also installs and loads it. Knitting the report to PDF
also needs TinyTeX, which can be installed by running
`install.packages("tinytex")` and then `tinytex::install_tinytex()`.

## Figures

- `31_DataVisualization.Rmd` makes 9 figures with the plot functions in
  `03_funct_Plots.R`: deaths per month, two boxplots of deaths per month by
  period (all deaths, and Alzheimer's and stroke deaths), heatmaps of the
  percent change in deaths by race/ethnicity, by age group, by sex, and by
  race/ethnicity and age group, the percent excess deaths by month for each
  race/ethnicity group, and boxplots of the share of deaths from COVID-19.
- `41_Tests.Rmd` makes a histogram of the monthly excess deaths, a scatter
  plot of COVID-19 deaths vs. excess deaths from other causes, and the
  residual plots for that comparison.
- `51_Models.Rmd` makes the residual plots for the linear models.
- `FinalReport.Rmd` makes 7 figures when it is knitted: deaths per month, the
  race/ethnicity heatmap, the race/ethnicity and age group heatmap, the
  percent excess deaths by month, the share of deaths from COVID-19, the
  scatter plot of COVID-19 deaths vs. excess deaths from other causes, and the
  residual plots for White people.

## How to reproduce our results

1. Download this repository and keep all files in the same folder, with the
   data file inside the `data` folder.
2. Open `00_requirements.R` in RStudio and click Source to install and load
   the package.
3. Knit `11_DataCleaning.Rmd`. This creates `12_DataSaving.RData`.
4. Knit `21_DataProcessing.Rmd`. This creates `22_DataSaving.RData`.
5. Knit `31_DataVisualization.Rmd` to make the plots.
6. Knit `41_Tests.Rmd` to run the tests.
7. Knit `51_Models.Rmd` to fit the linear models.
8. Knit `FinalReport.Rmd` to make `FinalReport.pdf`.
