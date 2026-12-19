# Local data only

No participant-level observations are included in this repository.

If you have authorised access to the same Cam-CAN teaching dataset, place your
local CSV here under the name `camcan_data.csv`, or set the environment variable
`CAMCAN_DATA_PATH` to the location of your copy.

The columns required by the original analysis are:

| Column | Use |
| --- | --- |
| `age` | Age in years |
| `memory` | ACE-R memory score (0–26) |
| `education` | Degree or Other |
| `income` | Five income categories, 1–5 |
| `sex` | Sex |
| `SubcGM_Left_Hippocampus` | Left hippocampal volume |
| `SubcGM_Right_Hippocampus` | Right hippocampal volume |
| `BrainSegVoltoeTIV` | Original script's TIV covariate (brain segmentation volume relative to estimated intracranial volume) |

The original code filters participants with age below 50, blank education or
zero memory score, and selects complete cases on its specified columns. No
synthetic data are supplied, and the actual teaching dataset must be obtained
through authorised channels to reproduce the original results.
