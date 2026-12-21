# Reproducibility Materials


# Data

## Data Availability Statement

## Analysis Datasets

### background_info

This dataset contains background information on each participant, including their role, prior programming experience, and prior version control experience.

### scores

This dataset contains participant-level composites score. Composite scores were calculated by summing four survey items within each measure (acceptability, appropriateness, and feasibility), resulting in possible scores ranging from 4 to 20.

# Software Dependencies

# Instructions

1.  Install the renv package:

    ``` R
    install.packages("renv")
    ```

2.  In the Rstudio Console run:

    ``` R
    renv::restore()
    ```