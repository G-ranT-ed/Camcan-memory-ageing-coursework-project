# Education, income and memory in healthy ageing

An R project on the cognitive reserve hypothesis using cross-sectional data from the Cambridge Centre for Ageing and Neuroscience (Cam-CAN).

## Abstract (from the original report)

Education has been associated with lower risk of dementia in older adults, but whether it predicts less cognitive decline in healthy ageing remains debated. The present study investigates whether education predicts weaker negative age-memory relationships and whether income acts as a mediator between education and memory performance in a cross-sectional sample of individuals over age 50 from the CAM-CAN cohort. Results indicated that higher education level was associated with stronger negative age-memory relationships. Income was found to predict better memory performance, and the highest income level was associated with more positive age-memory relationships. It is unlikely that income acted a mediator between education and memory because its effects on memory were the opposite of the effects of education. Possible explanations and limitations of the cross-sectional methodology are discussed.

## Research hypotheses (from the original report)

- Hypothesis 1: Higher education level, signalling higher CR, is associated with weaker age-memory relationships
- Hypothesis 2: Income partially accounts for the effect of education, and is associated with education level

## Repository contents

| File | Contents |
| --- | --- |
| `analysis.R` | Complete original R analysis: data preparation, demographics, binomial GLMs, nested model comparison, odds ratios, diagnostics, chi-square test, VIF and all plots |
| `figures/` | Four original aggregate plots extracted from the report |
| `data/README.md` | Local dataset instructions and required column names; no observations |

## Data access

The participant-level CSV is **not included**. To reproduce the analysis,
obtain an authorised copy of the same teaching dataset and store it locally
as `data/camcan_data.csv` (you can rename your local copy of the original
CSV). Alternatively, set the path to your existing copy in R:

```r
Sys.setenv(CAMCAN_DATA_PATH = "/path/to/your/local/camcan_data.csv")
```

The `.gitignore` excludes data files, including the local data directory,
except its instructions. Do not manually upload the dataset via the GitHub
website, where local ignore rules do not apply.

## Running the analysis

Open the repository folder in RStudio, or set it as your working directory in R.

```r
install.packages(c("tidyverse", "dplyr", "ggplot2", "tableone", "car"))
source("analysis.R", print.eval = TRUE)
```

Install the packages only once, then run the single script whenever needed. The original code creates plots interactively and prints model summaries. The existing figures below are extracted from the report,
not newly calculated.

## Original figures

| Memory by age and education | Zoomed view |
| --- | --- |
| ![Memory by age and education](figures/memory_by_age_and_education.png) | ![Memory by age and education, zoomed](figures/memory_by_age_and_education_zoomed.png) |

| Memory by age and income | Education by income |
| --- | --- |
| ![Memory by age and income](figures/memory_by_age_and_income.png) | ![Education by income](figures/education_by_income.png) |

## Reproducibility notes

- The original analysis models memory score as successes out of 26, using binomial GLMs.
- All model formulas, filters and plotting code are preserved. Only the local data path was changed and a duplicate identical right-hippocampus rename was removed. The original code order is retained.
- The original code renames `BrainSegVoltoeTIV` as `TIV`; this variable is a ratio, not the actual intracranial volume column (`EstimatedTotalIntraCranialVol`). This has been retained to avoid changing the original analysis.
- The plotted smooths use age and grouping variables only; they are not adjusted predictions from the full GLM.
- Cross-sectional age associations do not establish within-person memory decline or causal mediation.
- The full assessed report is not included in this code repository. The abstract, hypotheses and aggregate figures are from that report.
- The reorganised code was checked against the original, but not rerun.

## Dataset reference

Shafto, M. A., Tyler, L. K., Dixon, M., Taylor, J. R., Rowe, J. B., Cusack, R., Calder, A. J., Marslen-Wilson, W. D., Duncan, J., & Dalgleish, T. (2014). The Cambridge Centre for Ageing and Neuroscience (Cam-CAN) study protocol: A cross-sectional, lifespan, multidisciplinary examination of healthy cognitive ageing. BMC Neurology, 14(1), 204.
