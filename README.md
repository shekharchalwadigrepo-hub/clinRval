# clinRval

Risk-based validation of R environments and code used in clinical trials.

**Author:** Shekhar Chalwadi  
**GitHub:** [shekharchalwadigrepo-hub/clinRval](https://github.com/shekharchalwadigrepo-hub/clinRval)  
**Email:** skrchalwadicg@gmail.com

## Purpose

clinRval helps clinical trial teams generate structured evidence for the validation of R environments used in clinical studies. The evidence (environment records, version checks, accuracy tests, and timestamped logs) can be included in validation documentation. The package is aligned with the principles of FDA 21 CFR Part 11 and ICH E6 (R2) risk-based quality management. It does not by itself make electronic records compliant with Part 11.

## Installation

```r
# From source after building:
# R CMD build clinRval
# R CMD INSTALL clinRval_0.1.3.tar.gz
```

## Quick Start

```r
library(clinRval)

# 1. Capture the environment
env <- capture_environment(packages = c("stats", "utils"))

# 2. Verify versions
approved <- c(stats = as.character(packageVersion("stats")))
ver <- verify_versions(approved)

# 3. Run reference tests
ref <- run_reference_tests()

# 4. Tag risk (package names only)
risk <- tag_risk(c("survival", "dplyr", "stats"))

# 5. Summarize status
status <- summarize_validation_status(verification = ver, reference_tests = ref, risk = risk)
print(status)

# 6. Log and export (always use tempdir for examples)
tmp <- tempdir()
log_validation("Environment check", "PASS", logfile = file.path(tmp, "log.csv"))
```

## Key Functions

- `capture_environment()` – IQ-style environment record
- `verify_versions()` – Compare against approved package versions
- `check_accuracy()` / `run_reference_tests()` / `run_clinical_tests()` – Accuracy checks
- `tag_risk()` – High/Medium/Low risk classification (packages only)
- `summarize_validation_status()` – Overall status summary
- `log_validation()` / `export_results()` / `generate_html_report()` – Audit trail and reporting

## Regulatory Context

The package helps generate supporting evidence for:
- **FDA 21 CFR Part 11** – Electronic records and audit trails
- **ICH E6 (R2)** – Risk-based approach to computerized systems

It does not replace a full quality management system.


## Templates

Validation protocol template and checklist are included:

```r
# Locate the templates
system.file("templates", "R_Validation_Protocol_Template.docx", package = "clinRval")
system.file("templates", "R_Validation_Checklist.docx", package = "clinRval")
```


## SDTM Example

An example that creates a simple SDTM-like DM dataset and then validates the environment:

```r
source(system.file("examples", "sdtm_validation_example.R", package = "clinRval"))
```
