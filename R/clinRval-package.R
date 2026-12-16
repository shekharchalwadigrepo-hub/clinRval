#' clinRval: Risk-Based Validation of R in Clinical Trials
#'
#' Provides functions to support risk-based validation of R environments and
#' packages used in clinical trials. Helps generate structured evidence
#' (environment records, version verification, accuracy checks, and timestamped
#' logs) that can be included in validation documentation. Aligned with the
#' principles of FDA 21 CFR Part 11 and ICH E6 (R2). The package does not
#' by itself make electronic records compliant with Part 11.
#'
#' The package focuses on practical evidence generation: capturing the exact
#' computational environment, verifying package versions, running accuracy and
#' reproducibility checks, tagging packages by risk, and producing timestamped
#' logs and reports that can be archived in the Trial Master File.
#'
#' @section Regulatory context:
#' - FDA 21 CFR Part 11 addresses electronic records and audit trails.
#' - ICH E6 (R2) promotes risk-based quality management of computerized systems.
#' - clinRval helps generate supporting evidence that can be used in validation
#'   documentation. It does not by itself establish Part 11 compliance.
#'
#' @section Main functions:
#' - \code{\link{capture_environment}}: Record R version and packages (IQ-style record)
#' - \code{\link{verify_versions}}: Compare installed versions to an approved list
#' - \code{\link{read_renv_lock}}: Extract versions from an renv.lock file
#' - \code{\link{check_accuracy}}: Compare function output to expected value
#' - \code{\link{check_reproducibility}}: Confirm an expression is deterministic
#' - \code{\link{run_reference_tests}}: Built-in statistical accuracy checks
#' - \code{\link{run_clinical_tests}}: Clinical statistical reference tests
#' - \code{\link{tag_risk}}: Assign High/Medium/Low risk to packages
#' - \code{\link{summarize_validation_status}}: One-page validation status summary
#' - \code{\link{log_validation}}: Append entries to a validation audit log
#' - \code{\link{export_results}}: Export validation results to CSV files
#' - \code{\link{generate_html_report}}: Create a simple HTML validation report
#'
#' @section Templates:
#' Validation protocol template and checklist are included in the package:
#' \code{system.file("templates", package = "clinRval")}
#'
#' @importFrom stats median sd t.test var
#' @importFrom utils capture.output packageVersion sessionInfo write.csv read.csv packageDescription
#' @name clinRval
#' @keywords internal
"_PACKAGE"
