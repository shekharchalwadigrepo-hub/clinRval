# =============================================================================
# Example: Create a simple SDTM-like dataset and validate the R environment
# =============================================================================
# This example shows how to use clinRval after creating an analysis dataset.
# All file outputs use tempdir() so the example is safe to run.

library(clinRval)

# -----------------------------------------------------------------------------
# 1. Create a simple SDTM-like DM (Demographics) dataset
# -----------------------------------------------------------------------------
set.seed(123)  # for reproducibility of the example data only
dm <- data.frame(
  STUDYID = "STUDY001",
  DOMAIN  = "DM",
  USUBJID = paste0("SUBJ-", sprintf("%03d", 1:20)),
  AGE     = sample(18:75, 20, replace = TRUE),
  SEX     = sample(c("M", "F"), 20, replace = TRUE),
  RACE    = sample(c("WHITE", "BLACK", "ASIAN", "OTHER"), 20, replace = TRUE),
  ARM     = sample(c("Placebo", "Drug A"), 20, replace = TRUE),
  stringsAsFactors = FALSE
)

cat("Simple DM dataset created:\n")
print(head(dm))
cat("\nNumber of subjects:", nrow(dm), "\n")

# -----------------------------------------------------------------------------
# 2. Perform a simple analysis on the dataset
# -----------------------------------------------------------------------------
# Example: mean age by treatment arm
age_summary <- aggregate(AGE ~ ARM, data = dm, FUN = mean)
cat("\nMean age by arm:\n")
print(age_summary)

# Store the result we want to verify later
expected_mean_age_placebo <- age_summary$AGE[age_summary$ARM == "Placebo"]

# -----------------------------------------------------------------------------
# 3. Validate the R environment that produced this result
# -----------------------------------------------------------------------------

# 3a. Capture the environment
env <- capture_environment(packages = c("stats", "utils"))
cat("\nR version captured:\n")
print(env$r_version)

# 3b. Verify key package versions
approved <- c(
  stats = as.character(packageVersion("stats")),
  utils = as.character(packageVersion("utils"))
)
verification <- verify_versions(approved)
print(verification)

# 3c. Run reference accuracy tests
ref_tests <- run_reference_tests()
print(ref_tests)

# 3d. Check accuracy of the analysis we just performed
# check_accuracy expects a function and its arguments
accuracy_result <- check_accuracy(
  fun = mean,
  args = list(dm$AGE[dm$ARM == "Placebo"]),
  expected = expected_mean_age_placebo,
  tolerance = 1e-8
)
print(accuracy_result)
print(attributes(accuracy_result))

# 3e. Tag risk of packages used
risk <- tag_risk(c("stats", "utils"))
print(risk)

# 3f. Overall status summary
status <- summarize_validation_status(
  verification = verification,
  reference_tests = ref_tests,
  risk = risk
)
print(status)

# -----------------------------------------------------------------------------
# 4. Write validation evidence (use your own path in real studies)
# -----------------------------------------------------------------------------
tmp <- tempdir()
log_file <- file.path(tmp, "sdtm_validation_log.csv")

log_validation(
  action = "SDTM DM dataset creation and age summary",
  status = status$overall,
  details = paste("Mean age by arm calculated. Accuracy check passed:", accuracy_result),
  logfile = log_file
)

# Export results
export_results(
  verification = verification,
  reference_tests = ref_tests,
  risk = risk,
  prefix = "sdtm_val_",
  dir = tmp
)

# HTML report
html_file <- file.path(tmp, "sdtm_validation_report.html")
generate_html_report(
  env = env,
  verification = verification,
  reference_tests = ref_tests,
  risk = risk,
  file = html_file
)

cat("\n==== Validation complete ====\n")
cat("Overall status:", status$overall, "\n")
cat("Log:    ", log_file, "\n")
cat("Report: ", html_file, "\n")
cat("CSV files written to:", tmp, "\n")
