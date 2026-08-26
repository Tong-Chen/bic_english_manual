#!/usr/bin/env Rscript

# Install ImageGP and the R packages referenced

options(stringsAsFactors = FALSE)
options(repos = c(CRAN = "https://cloud.r-project.org"))

# Chinese mirors
# options("repos" = c(CRAN = "https://mirrors.westlake.edu.cn/CRAN/"))
# options(BioC_mirror="https://mirrors.westlake.edu.cn/bioconductor")
options(BioC_mirror = "https://bioconductor.org")
# options("repos"=c(CRAN="https://mirrors.tuna.tsinghua.edu.cn/CRAN"))
# options(BioC_mirror="https://mirrors.tuna.tsinghua.edu.cn/bioconductor")

# These are referenced by executable package code or by the repository's
# examples/tests but are not all present in DESCRIPTION. Keeping this small
# explicit supplement also covers dynamic calls which static discovery cannot
# infer (for example library(org_db, character.only = TRUE)).
repository_packages <- c(
  "agricolae", "aplot", "corrplot", "dendextend",
   "eoffice", "eulerr", "futile.logger", "ggbeeswarm",
  "ggforce", "ggfortify", "ggnewscale", "ggplotify", "ggpubr",
  "Hmisc", "htmlwidgets", "jsonlite", "multcompView", "optparse", "patchwork",
  "pairwiseAdonis", "plotly", "plotrix", "plyr", "rmarkdown", "scales",
  "showtext", "sva", "tidyr", "tidyverse", "tximport", "vegan",
   "data.table", "digest", "conflicted", "limma",
  "devtools", "RColorBrewer", "textshaping", "fontquiver", "pheatmap"
)

# Installed through Bioconductor rather than CRAN when available.
bioconductor_packages <- c(
  "BiocParallel", "DESeq2",  "limma",
  "sva", "tximport", 'BiocGenerics', "edgeR", "MatrixGenerics", "impute",
  "WGCNA", "Biobase", "genefilter", "factoextra",'graph', 'RBGL'
)

# These packages are not available from the normal CRAN/Bioconductor repos.
github_packages <- c(
  pairwiseAdonis = "pmartinezarbizu/pairwiseAdonis/pairwiseAdonis",
  Vennerable = "js229/Vennerable",
  ImageGP = "Tong-Chen/ImageGP",
  ggalt = "hrbrmstr/ggalt"
)


if (!requireNamespace("BiocManager", quietly = TRUE))
  install.packages("BiocManager")

installed_packages = rownames(installed.packages())

for (i in repository_packages) {
  if (!i %in% installed_packages) {
    install.packages(i, update=FALSE)
    installed_packages = rownames(installed.packages())
  }
}

for (i in bioconductor_packages) {
  if (!i %in% installed_packages) {
    BiocManager::install(i, update=FALSE)
    installed_packages = rownames(installed.packages())
  }
}

for (i in 1:length(github_packages)) {
  if (!names(github_packages[i]) %in% installed_packages) {
    devtools::install_github(github_packages[i])
  }
}

# ImageGP requires this exact archived ggbeeswarm version.
ggbeeswarm_package <- "ggbeeswarm"
ggbeeswarm_version <- "0.6.0"
ggbeeswarm_source <- paste0(
  "https://cran.r-project.org/src/contrib/Archive/ggbeeswarm/",
  "ggbeeswarm_", ggbeeswarm_version, ".tar.gz"
)

if (!"ggbeeswarm" %in% installed_packages){
  install.packages(ggbeeswarm_source, repos = NULL, type = "source")
} else {
  if (installed.packages()["ggbeeswarm","Version"] != "0.6.0") {
    install.packages(ggbeeswarm_source, repos = NULL, type = "source")
  }
}

install.packages("https://cran.r-project.org/src/contrib/Archive/Deriv/Deriv_4.2.0.tar.gz",
                 repos = NULL, type = "source")

for (i in c(repository_packages, bioconductor_packages, names(github_packages))){
  if(! i %in% c("eulerr"))
  library(i, character.only = TRUE)
}

devtools::install_github("Tong-Chen/ImageGP")


# project <- "/opt/ImageGP"
#
# renv::settings$snapshot.type("all", project = project)
#
# renv::snapshot(
#   project = project,
#   prompt = FALSE
# )
