# Reproducibility Materials

This repository contains the data and R code used to reproduce Table 1 (Participant Characteristics and Implementation Outcomes) from the manuscript.

# Data

## Data Availability Statement

Datasets contain participant background characteristics and composite scores for acceptability, appropriateness, and feasibility. Participant identifiers and individual survey item responses were removed to protect participant confidentiality.

## Analysis Datasets

Datasets are provided in both RDS and CSV formats. The RDS files preserve R-specific data structures and are used by the reproducibility script. CSV files are provided for accessibility and use with other software.

### background_info

This dataset contains background information on each participant, including their role, prior programming experience, and prior version control experience.

### scores

This dataset contains participant-level composites scores for acceptability, appropriateness, and feasibility. Composite scores were calculated by summing four survey items within each measure (acceptability, appropriateness, and feasibility), resulting in possible scores ranging from 4 to 20.

Participant identifiers have been removed from both datasets.

# Software Dependencies

Analyses were performed using R version 4.5.2. Package versions and dependencies are documented in `renv.lock`.

# Instructions

1.  Clone or download the repository and open the R project file (QI-Reproducibility.Rproj) in RStudio.

2.  Install the renv package if it is not already installed:

    ``` R
    install.packages("renv")
    ```

3.  In the Rstudio Console run:

    ``` R
    renv::restore()
    ```
    
4.  Run the analysis script. This will generate Table 1, which summarizes participant background information and implementation outcomes.

    ```r
    source("reproduce_table1.R")
    ```
