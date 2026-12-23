# Reproducibility code for Table 1
#
# Table 1 summarizes participant characteristics and implementation outcomes 
# from the pilot evaluation of the statistical reporting framework.
#
# Data Inputs:
#   scores.rds:
#     Individual survey item scores for acceptability, appropriateness, 
#     and feasibility.
#
#   background_info.rds:
#     Participant roles, prior programming experience, and prior version
#     control experience.
#
# Output:
#   Table 1. Participant Characteristics and Implementation Outcomes.

# Load Packages ----
library(dplyr)
library(gtsummary)
library(gt)

# Load Data ----
scores <- readRDS("Data/scores.rds")
background_info <- readRDS("Data/background_info.rds")


# Summarize Participant Characteristics ----
background_info %>%
  dplyr::select(role.fact, starts_with("experience___"), vc_experience.fact) %>%
  tbl_summary(
    type=starts_with("experience___") ~ "dichotomous",
    value = starts_with("experience___") ~ 1
  ) %>%
  remove_footnote_header() %>%
  modify_table_body(
    ~ .x %>%
      # Add row as an overall label for programming experience questions
      add_row(
        variable = "experience_label",
        row_type = "label",
        label = "Prior Programming Experience",
        .before = 6
      ) %>%
      # Remove rows with frequencies of 0
      filter(
        is.na(stat_0) | stat_0 != "0 (0%)"
      )
  ) %>%
  modify_indent(
    columns = label,
    rows = var_type == "dichotomous"
  ) -> background_tbl

# Summarize Implementation Outcomes ----
scores %>%
  tbl_strata(
    strata = test,
    .combine_with="tbl_stack",
    .combine_args = list(group_header = NULL),
    ~tbl_summary(
      .x, 
      include = score,
      type = everything() ~ "continuous",
      statistic = everything() ~ "{median} ({min}, {max})",
      digits = everything() ~ c(1,0,0)
      ) %>%
      remove_footnote_header(stat_0)
  ) %>%
  modify_table_body(
    ~ .x %>%
      mutate(label = tbl_id1_lbl) 
  ) %>%
  modify_indent(
    columns = label
  )  -> score_tbl

# Combine Participant Characteristics and Impelmentation Outcomes ----
tbl_stack(
    list(
      background_tbl,
      score_tbl  
    ),
    group_header = c(
      "Background", 
      "Acceptability, Appropriateness, and Feasibility Score, median (min, max)"
    )
  ) %>%
  modify_footnote(everything() ~ NA, abbreviation = FALSE) %>%
  as_gt() %>%
  tab_style(
    style = cell_text(weight = "bold"),
    locations = cells_row_groups(groups = everything())
  ) -> table1

# Display Table 1 ----
print(table1)