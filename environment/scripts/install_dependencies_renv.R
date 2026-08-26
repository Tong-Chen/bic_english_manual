#!/usr/bin/env Rscript

# Install ImageGP and the R packages referenced by this repository in renv.
#
# Default: inspect DESCRIPTION, R/, vignettes/ and test/.
#   Rscript scripts/install_dependencies.R
#
# Only DESCRIPTION dependencies:
#   Rscript scripts/install_dependencies.R --package-only
#
# Print the package list without installing:
#   Rscript scripts/install_dependencies.R --dry-run

options(stringsAsFactors = FALSE)
options(repos = c(CRAN = "https://cloud.r-project.org"))

# Chinese mirors
options("repos" = c(CRAN = "https://mirrors.westlake.edu.cn/CRAN/"))
options(BioC_mirror="https://mirrors.westlake.edu.cn/bioconductor")


args <- commandArgs(trailingOnly = TRUE)
dry_run <- "--dry-run" %in% args
package_only <- "--package-only" %in% args

script_arg <- commandArgs(trailingOnly = FALSE)
script_arg <- script_arg[grepl("^--file=", script_arg)]
script_path <- if (length(script_arg)) sub("^--file=", "", script_arg[[1]]) else ""
project_dir <- if (nzchar(script_path)) {
  normalizePath(file.path(dirname(script_path), ".."), mustWork = TRUE)
} else {
  normalizePath(getwd(), mustWork = TRUE)
}

description_path <- file.path(project_dir, "DESCRIPTION")
if (!file.exists(description_path)) {
  stop("Cannot find DESCRIPTION in project directory: ", project_dir)
}

parse_description_packages <- function(description_path) {
  description <- read.dcf(description_path)
  fields <- intersect(c("Depends", "Imports", "Suggests", "LinkingTo", "Enhances"),
                      colnames(description))
  values <- unname(description[1, fields, drop = TRUE])
  values <- paste(values, collapse = ",")
  packages <- unlist(strsplit(values, ",", fixed = TRUE), use.names = FALSE)
  packages <- trimws(packages)
  packages <- sub("[[:space:]]*\\(.*$", "", packages)
  unique(packages[nzchar(packages)])
}

# These are referenced by executable package code or by the repository's
# examples/tests but are not all present in DESCRIPTION. Keeping this small
# explicit supplement also covers dynamic calls which static discovery cannot
# infer (for example library(org_db, character.only = TRUE)).
repository_packages <- c(
  "agricolae", "aplot", "corrplot", "dendextend",
   "eoffice", "eulerr", "futile.logger", "ggbeeswarm",
  "ggforce", "ggfortify", "ggnewscale", "ggplotify", "ggpubr", "ggtree",
  "Hmisc", "htmlwidgets", "jsonlite", "multcompView", "optparse", "patchwork",
  "pairwiseAdonis", "plotly", "plotrix", "plyr", "rmarkdown", "scales",
  "showtext", "sva", "tidyr", "tidyverse", "tximport", "vegan",
  "Vennerable", "data.table", "digest", "conflicted", "limma","RColorBrewer"
)

# Installed through Bioconductor rather than CRAN when available.
bioconductor_packages <- c(
  "BiocParallel", "DESeq2",  "limma",
  "sva", "tximport", "WGCNA", "edgeR","factoextra", "genefilter"
)

# These packages are not available from the normal CRAN/Bioconductor repos.
github_packages <- c(
  pairwiseAdonis = "github::pmartinezarbizu/pairwiseAdonis/pairwiseAdonis",
  Vennerable = "github::js229/Vennerable",
  ggalt = "hrbrmstr/ggalt"
)

# ImageGP requires this exact archived ggbeeswarm version.
ggbeeswarm_package <- "ggbeeswarm"
ggbeeswarm_version <- "0.6.0"
ggbeeswarm_source <- paste0(
  "https://cran.r-project.org/src/contrib/Archive/ggbeeswarm/",
  "ggbeeswarm_", ggbeeswarm_version, ".tar.gz"
)

# R's standard and recommended packages are reported, but are supplied by R
# itself and must not be sent to renv::install().
base_packages <- c(
  "R", "base", "compiler", "datasets", "graphics", "grDevices", "grid",
  "methods", "parallel", "splines", "stats", "tcltk", "tools", "utils"
)

declared_packages <- parse_description_packages(description_path)
discovered_packages <- character()
installer_only_packages <- c("renv", "BiocManager")

if (!dry_run && !requireNamespace("renv", quietly = TRUE)) {
  message("renv is not installed; installing it into the user library first.")
  install.packages("renv")
  install.packages("yaml")
}

if (requireNamespace("renv", quietly = TRUE)) {
  discovered <- tryCatch(
    renv::dependencies(root = project_dir, progress = FALSE),
    error = function(error) {
      warning("renv::dependencies() failed; using the explicit package list: ",
              conditionMessage(error))
      NULL
    }
  )
  if (!is.null(discovered) && "Package" %in% colnames(discovered)) {
    discovered_packages <- setdiff(unique(as.character(discovered$Package)),
                                   installer_only_packages)
  }
}

all_packages <- unique(c(
  "ImageGP",
  declared_packages,
  if (package_only) character() else discovered_packages,
  if (package_only) character() else repository_packages
))
all_packages <- sort(all_packages[grepl("^[A-Za-z][A-Za-z0-9.]*$", all_packages)])

cat("ImageGP dependency inventory", if (package_only) "(DESCRIPTION only)" else "(repository-wide)", "\n", sep = " ")
cat("Project: ", project_dir, "\n", sep = "")
cat("Count: ", length(all_packages), "\n\n", sep = "")
cat(paste0("- ", all_packages), sep = "\n")
cat("\n\n")

if (dry_run) {
  quit(save = "no", status = 0)
}

if (!requireNamespace("renv", quietly = TRUE)) {
  stop("renv could not be installed. Check the R installation and CRAN access.")
}

renv_dir <- file.path(project_dir, "renv")
if (!file.exists(file.path(renv_dir, "activate.R"))) {
  message("Initializing renv in ", project_dir)
  renv::init(project = project_dir, bare = TRUE, restart = FALSE)
} else {
  renv::activate(project = project_dir, profile = NULL)
}
renv::load(project_dir)

installable <- setdiff(all_packages, base_packages)
installable <- setdiff(installable, c("ImageGP", "renv", "BiocManager"))

bioc_to_install <- intersect(installable, bioconductor_packages)
cran_to_install <- setdiff(
  installable,
  c(bioc_to_install, names(github_packages), ggbeeswarm_package)
)

if (length(cran_to_install)) {
  message("Installing CRAN packages: ", paste(cran_to_install, collapse = ", "))
  renv::install(cran_to_install, project = project_dir)
}

if (ggbeeswarm_package %in% all_packages) {
  installed_ggbeeswarm_version <- tryCatch(
    as.character(utils::packageVersion(ggbeeswarm_package)),
    error = function(error) NA_character_
  )
  if (is.na(installed_ggbeeswarm_version) ||
      installed_ggbeeswarm_version != ggbeeswarm_version) {
    message("Installing ggbeeswarm ", ggbeeswarm_version, " from CRAN Archive")
    renv::install(ggbeeswarm_source, project = project_dir)
  } else {
    message("ggbeeswarm ", ggbeeswarm_version, " is already installed")
  }
}

if (length(bioc_to_install)) {
  if (!requireNamespace("BiocManager", quietly = TRUE)) {
    message("Installing BiocManager for Bioconductor packages")
    renv::install("BiocManager", project = project_dir)
  }
  message("Installing Bioconductor packages: ", paste(bioc_to_install, collapse = ", "))
  BiocManager::install(
    bioc_to_install,
    ask = FALSE,
    update = FALSE,
    lib = renv::paths$library(project = project_dir)
  )
}

github_to_install <- intersect(names(github_packages), installable)
if (length(github_to_install)) {
  message("Installing GitHub packages: ", paste(github_to_install, collapse = ", "))
  renv::install(unname(github_packages[github_to_install]), project = project_dir)
}



message("Installing the local ImageGP package")
renv::install(project_dir, project = project_dir)

message("Writing renv.lock")
renv::snapshot(project = project_dir, type = "implicit", prompt = FALSE)

message("Done. The renv environment and renv.lock are ready.")
