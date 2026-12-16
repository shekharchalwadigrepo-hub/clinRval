# =============================================================================
# clinRval — End-to-End Validation Workflow Example
# =============================================================================
# This script shows a typical sequence used when validating an R environment
# for a clinical trial analysis. All file writes use tempdir() so the example
# is safe to run.

library(clinRval)

# -----------------------------------------------------------------------------
# 1. Capture the current environment (Installation Qualification style record)
# -----------------------------------------------------------------------------
env <- capture_environment(packages = c("stats", "utils"))
print(env$r_version)
print(head(env$packages))

# -----------------------------------------------------------------------------
# 2. Verify package versions against an approved list
# -----------------------------------------------------------------------------
approved <- c(
  stats = as.character(packageVersion("stats")),
  utils = as.character(packageVersion("utils"))
)
verification <- verify_versions(approved)
print(verification)

# -----------------------------------------------------------------------------
# 3. Run reference accuracy tests (Operational Qualification style)
# -----------------------------------------------------------------------------
ref_tests <- run_reference_tests()
print(ref_tests)

# -----------------------------------------------------------------------------
# 4. Tag packages by risk (package names only)
# -----------------------------------------------------------------------------
risk <- tag_risk(c("survival", "dplyr", "ggplot2", "stats"))
print(risk)

# -----------------------------------------------------------------------------
# 5. Create an overall status summary
# -----------------------------------------------------------------------------
status <- summarize_validation_status(
  verification = verification,
  reference_tests = ref_tests,
  risk = risk
)
print(status)

# -----------------------------------------------------------------------------
# 6. Write an audit log and export results (always use tempdir)
# -----------------------------------------------------------------------------
tmp <- tempdir()
log_file <- file.path(tmp, "validation_log.csv")

log_validation("Environment capture", "PASS",
               details = "R version and package inventory recorded",
               logfile = log_file)
log_validation("Version verification", status$overall,
               details = "Compared against approved package list",
               logfile = log_file)

# Export results
export_results(verification, ref_tests, risk,
               prefix = "validation_", dir = tmp)

# -----------------------------------------------------------------------------
# 7. Generate a simple HTML report
# -----------------------------------------------------------------------------
html_file <- file.path(tmp, "validation_report.html")
generate_html_report(
  env = env,
  verification = verification,
  reference_tests = ref_tests,
  risk = risk,
  file = html_file
)

cat("\\nWorkflow complete.\\n")
cat("Log file:     ", log_file, "\\n")
cat("HTML report:  ", html_file, "\\n")
cat("CSV exports written to:", tmp, "\\n")
