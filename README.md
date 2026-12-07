# Genome-wide interaction study of diet quality on BMI

Analysis code for:

> Han HY, Brassard D, Pokhvisneva I, Silveira PP, Nielsen DE. *A genome-wide interaction study of diet quality on body mass index reflects potential for diet-sensitive genetic loci.* The Journal of Nutrition (under review).

The study tests interactions between genetic variants and diet quality (Alternative Healthy Eating Index, AHEI-2010) on body mass index (BMI) in UK Biobank. It then builds interaction-based polygenic risk scores (iPRS) and tests them in a holdout validation sample.

## Data availability

This repository contains **code only**. No UK Biobank data, participant identifiers or individual-level results are included.

UK Biobank data are available to approved researchers through application at <https://www.ukbiobank.ac.uk/>. This research was conducted under UK Biobank Application Number 45551.

## Software

| Software | Version | Used for |
|---|---|---|
| SAS | 9.4 | Diet and covariate processing, NCI method, simple slopes, validation models |
| R | 4.6.1 | INFO filter, clumping preparation, iPRS construction, figures |
| PLINK | 2.00a3.6 and 1.9b6.21 | Genotype QC, clumping, genotype extraction |
| GCTA | 1.94.1 | GRM and GWIS (`--fastGWA-mlm --envir`, fastGWA-GE) |
| FUMA / MAGMA | v1.5.2 / v1.08 | Gene-based, gene-set and tissue expression analyses |
| NCI multivariate macros | v2.1 | Usual intake of AHEI-2010 components |

Cluster scripts (`.sh`) were run with SLURM on the Digital Research Alliance of Canada. Set `--account` and the paths at the top of each script before running.

## Running the code

Every script has its paths at the top (`%let root = ...` in SAS, `root <- ...` in R, variables in shell scripts). Set them to your own folders before running. Scripts are numbered within each folder; the overall order is:

1. **Diet quality** (`02_diet_quality_AHEI/0`–`3`): AHEI-2010 from Oxford WebQ 24-h recalls
2. **Sample and covariates** (`01_genotype_QC/0`–`5`): sample QC, covariates, discovery/validation split (n = 135,500 / 10,000), GCTA input files
3. **Genotype QC** (`01_genotype_QC/6`–`7`)
4. **Usual intake** (`02_diet_quality_AHEI/NCI`): NCI multivariate method (sensitivity analysis), then `03_GWIS/0_NCI_GCTA_prep.sas`
5. **GWIS** (`03_GWIS/1`–`2`)
6. **FUMA** (`04_FUMA`): web platform; see below
7. **iPRS construction** (`05_iPRS_construction/1`–`11`)
8. **Validation** (`06_iPRS_validation`)

## Repository structure

| Folder | Contents |
|---|---|
| `01_genotype_QC/` | Covariate import and processing, sample QC (heterozygosity, missingness, sex mismatch, relatedness, ancestry), train/test split; variant QC in PLINK (MAF > 0.1%, missingness < 5%, HWE p > 1×10⁻⁶, INFO > 0.3) |
| `02_diet_quality_AHEI/` | Oxford WebQ import, serving sizes, averaging across valid recalls (≥ 100 kcal), AHEI-2010 scoring macro, `Food_categorization.xlsx` (WebQ items mapped to AHEI-2010 components); `NCI/` usual-intake estimation; Supplementary Figure S1 |
| `03_GWIS/` | Sparse GRM; GWIS of variant × AHEI on BMI for AHEIdaily (main) and AHEIusual (sensitivity) |
| `04_FUMA/` | Exported FUMA job settings |
| `05_iPRS_construction/` | Clumping (p < 1×10⁻³, r² = 0.6, 250 kb), genotype extraction, simple slopes at six AHEI percentiles, iPRS weighting (Figure 1, Supplementary Table S2 and Figure S6), Locke et al. BMI PRS |
| `06_iPRS_validation/` | iPRS × AHEI interaction models in the validation sample |

## FUMA settings

FUMA is a web platform (<https://fuma.ctglab.nl/>), so it has no scripts. The files in `04_FUMA/` are the exported settings for each job:

- `params_suggestive_cut_AHEI.config`: full GWIS summary statistics as input. The MAGMA gene-based, gene-set and tissue expression results reported in the paper come from this job.
- `params_genomewide_sig_annotation.config`: genome-wide significant variants only, used to annotate the variants in Table 2.

## External code and credits

- **NCI multivariate macros** are not redistributed here. Download them into the `macros/` folder named in the NCI scripts from <https://epi.grants.cancer.gov/diet/usualintakes/macros_multiple.html>.
- The NCI workflow was adapted from Brassard et al., *Am J Clin Nutr* 2022 (<https://github.com/didierbrassard/hefi2019_cvd>).

## Notes on the cleaned code

- File paths, cluster account names and checks on individual participants were removed. Exploratory analyses that are not reported in the paper were removed.
- Steps that were originally repeated by hand (22 chromosomes; 30 simple-slope chunk scripts; six iPRS blocks) are written as loops or functions with the same calculations.

## Contact

Hannah Yang Han, School of Human Nutrition, McGill University
Daiva E. Nielsen (corresponding author): daiva.nielsen@mcgill.ca
