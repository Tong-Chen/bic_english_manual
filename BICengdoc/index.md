--- 
title: "BIC: Bioinformatics intelligent cloud-platform"
author: 
- "Chen Tong"
- "New address: https://www.bic.ac.cn/BIC/"
- "New address (ImageGP): https://www.bic.ac.cn/ImageGP/"
- "Old address (ImageGP): http://www.ehbio.com/ImageGP/"
- "chent@nrc.ac.cn"
date: "2026-09-02"
documentclass: article
site: bookdown::bookdown_site
---





# Overview of BIC {-}

Data visualization plays crucial roles in illustrating results and sharing knowledge among researchers. Though many types of visualization tools are widely used, most of which require enough coding experiences or designed for specialized usages. Here, we present ImageGP, a generalized visualization platform which has been running for nearly 4 years and serving 222,643 visits from all over the world. ImageGP supports generalized plots like lines, bars, scatters, boxes, sets, heatmaps and histograms with up to 40 parameters to meet versatile requirements. ImageGP also contains specialized plots like volcano plot, functional enrichment plot, ChIP-binding profiles and single-cell marker-genes plot for more quickly usages. Each tool of ImageGP contains 1 to 6 demos showing input data formats and parameter combinations. ImageGP is specially optimized for commonly used data matrix formats as inputs and could generate publish-ready plots in multiple formats like PDF, PPTX by just two-clicks. 

Input data would be first format checked and required information would be filled in drop-down menu for selection to avoid typo errors. Pasting data tables larger than 1 Mb to text-area of web pages normally would freeze the web browsers. Then the file uploading and management module is developed and uploaded files could be selected and part of contents could be previewed when plotting. The R codes used to generate each plot could be downloaded for reproducible research. Professional users could also tailor the codes for in-depth customization. ImageGP supports data visualization for wet-lab experiment results as well as various types of omics results like scRNA-seq, metagenome, RNA-seq, metabolome with a broad range of users. 

ImageGP is freely accessible at https://www.bic.ac.cn/ImageGP/ or <https://www.bic.ac.cn/BIC/#/>. R package with all codes, documentations and demo files are also available in the GitHub repository (https://github.com/Tong-Chen/ImageGP).

**How to cite?**

ImagGP has served 406,076 individual visits since year 2017 (https://www.revolvermaps.com/livestats/5nn5d3nw217/ ). Searching  www.ehbio.com/ImageGP (old version web sites) in Google Scholar shows that ImageGP has been cited by 160 academic articles in biology fields, including 108 citations since 2020.

<img src="image/BIC_access.png" alt="" width="100%" style="display: block; margin: auto;" />

[ImageGP: An easy-to-use data visualization web server for scientific researchers. iMeta 1: e5.](https://doi.org/10.1002/imt2.5)

Download citation in [RIS](http://www.ehbio.com/ImageGP/ImageGP.ris) format. 

<div class="figure" style="text-align: center">
<img src="image/imageGP_iMETA.png" alt="Published in iMETA." width="100%" />
<p class="caption">(\#fig:unnamed-chunk-2)Published in iMETA.</p>
</div>





<!--chapter:end:index.Rmd-->

# Data {#data-transform}

## Introduction of the common data

### Wide Matrix

Each column in Wide format is a variable, which is more like common gene expression data. For example, each row is a gene, and each column is a sample. It is suitable for a regular matrix and has good readability.


### Long Matrix

The simplest format of Long format is two columns, one column contains all variable types, as in the sample mentioned earlier, one column contains all values. The common gene expression matrix is converted from Wide format to Long format and has three columns, one column is GeneID, one column is sample name, and the other column (usually column name is value) is the gene expression value, which represents the expression level of the corresponding gene in the corresponding sample. This format is convenient for program processing and is also suitable for irregular data.


### FASTA

he FASTA format was developed as a text-based format to represent nucleotide or protein sequences.
An example fasta file showing the first part of the PAX6 gene.

```
>NG 008679.1:5001-38170 Homo sapiens paired box 6 (PAX6)
ACCCICTTTICITAICATIGACATTIAAACTCIGGGGCAGGICCICGCGIAGAACGCGGCIGTCAGATCI
GCCACTICCCCIGCCGAGCGGCGGTGAGAAGTGTGGGAACCGGCGCIGCCAGGCTCACCIGCCICCCCGC
CCICCGCTCCCAGGTAACCGCCCGGGCICCGGCCCCGGCCCGGCTCGGGGCCCGCGGGGCCTCICCGCIG
CCAGCGACTGCTGTCCCCAAATCAAAGCCCGCCCCAAGTGGCCCCGGGGCTIGATTTITGCTTTTAAAAG
GAGGCATACAAAGATGGAAGCGAGTTACTGAGGGAGGGATAGGAAGGGGGGTGGAGGAGGGACTTGTCIT
IGCCGAGTGTGCICIICIGCAAAAGTAGCAAAATGTICCACICCTAAGAGTGGACTICCAGTCCGGCCCT
GAGCIGGGAGTAGGGGGCGGGAGTCIGCTGCTGCIGICTGCTAAAGCCACTCGCGACCGCGAAAAATGCA
GGAGGTGGGGACGCACIITGCATCCAGACCTCCTCIGCATCGCAGTTCACGACATCCACGCIIGGGAAAG
ICCGIACCCGCGCCTGGAGCGCTIAAAGACACCCTGCCGCGGGICGGGCGAGGTGCAGCAGAAGTITCCC
GCGGIIGCAAAGTGCAGATGGCIGGACCGCAACAAAGTCTAGAGATGGGGTICGTIICTCAGAAAGACGC
```

The first line in a FASTA file usually starts with a `>` (greater-than) symbol. This first line is called the “description line”, and can contain descriptive information about the sequence in the subsequent lines. The description can be the ID or name of the sequence such as gene names. However, very infrequently you may see lines starting with a “;” (semicolon). These lines will be taken as a comment, and can hold additional descriptive information about the sequence in subsequent lines.

### FASTQ

FASTQ format is a text-based format for storing both a biological sequence (usually nucleotide sequence) and its corresponding quality scores. Both the sequence letter and quality score are each encoded with a single ASCII character for brevity. 

A FASTQ file has four line-separated fields per sequence:

1. Field 1 begins with a '@' character and is followed by a sequence identifier and an optional description (like a FASTA title line).
2. Field 2 is the raw sequence letters.
3. Field 3 begins with a '+' character and is optionally followed by the same sequence identifier (and any description) again.
4. Field 4 encodes the quality values for the sequence in Field 2, and must contain the same number of symbols as letters in the sequence.

A FASTQ file containing a single sequence might look like this:

```
@SEQ_ID
GATTTGGGGTTCAAAGCAGTATCGATCAAATAGTAAATCCATTTGTTCAACTCACAGTTT
+
!''*((((***+))%%%++)(%%%%).1***-+*''))**55CCF>>>>>>CCCCCCC65
```

Check <https://en.wikipedia.org/wiki/FASTQ_format> for more info.

## [Long To Wide Matrix](http://www.ehbio.com/Cloud_Platform/front/#/analysis?page=b%27NA%3D%3D%27)


[Long To Wide Matrix](http://www.ehbio.com/Cloud_Platform/front/#/analysis?page=b%27NA%3D%3D%27)

In the demo1, paste three-column matrix including the expression of genes in different samples with long matrix format.

In the transforming parameters:

* Transform the column containing genes in long matrix to the row of wide matrix by selecting the option of `Gene` in the `Column used as rownames in wide format matrix` parameter;
* Transform the column containing the value of samples in long matrix to the column of wide matrix by selecting the option of `Sample` in the `Column used as headers in wide format matrix` parameter;
* Transform the column containing the expression of genes in long matrix to the value of wide matrix by selecting the option of `Expr` in the `Column used as numeric values` parameter;
* Specify “0” to replace the missing value by inputting `0` in the textarea of `Specify to replace missing values` parameter;
* Do not transfer all numbers to integer values by selecting `No` in the `Transfer all numbers to integer values` parameter;
* Do not remove rows containing only zeros by selecting `No` in the `Remove rows containing only zeros` parameter.



##  [Merge matrixes](http://www.ehbio.com/Cloud_Platform/front/#/analysis?page=b%27NQ%3D%3D%27)

[Merge matrixes](http://www.ehbio.com/Cloud_Platform/front/#/analysis?page=b%27NQ%3D%3D%27)

In the demo1, paste matrix1 including the expression of genes in different samples and matrix2 including the number of cells in different samples.

In the transforming parameters:

* Specify one column name in matrix1 as common column for merging by selecting the option of `ID` in the `Column used for merging in left matrix` parameter;
* Specify one column name in matrix1 as common column for merging by selecting the option of `ID` in the `Column used for merging in right matrix` parameter;
* Merge two matrixes common rows based on columns shared by the two matrixes by selecting the option of `inner` in the `Combined type` parameter.



## [Wide To Long Matrix](http://www.ehbio.com/Cloud_Platform/front/#/analysis?page=b%27OA%3D%3D%27)

[Wide To Long Matrix](http://www.ehbio.com/Cloud_Platform/front/#/analysis?page=b%27OA%3D%3D%27)

In the demo1, paste a matrix including the expression of genes in different samples with wide matrix format.

In the transforming parameters:

*  Specify the names of column which would stay as original after transfer by selecting the option of `ID` in the `ID variable` parameter;
* Specify “Expression” to be the column name in transferred long matrix to save all values by inputting `Expression` in the textarea of `Column name in long matrix to save all values` parameter;
* Specify “Gene” to be the column name of all measured variables in transferred long matrix by inputting `Expression` in the textarea of `Column name in long matrix to save all values` parameter.



## [Reverse Complement Sequences](http://www.ehbio.com/Cloud_Platform/front/#/analysis?page=b%27MjA%3D%27)

[Reverse Complement Sequences](http://www.ehbio.com/Cloud_Platform/front/#/analysis?page=b%27MjA%3D%27)

In the demo1, paste a sequence with FASTA format.

In the transforming parameters:

* Specify the sequence is DNA sequence by selecting the option of `DNA` in the `Type of base sequences` parameter;
* Specify output the reverse complementary sequences of the input sequences by selecting the option of `Reverse Complementary` in the `Operation type` parameter.



## [RNA translation](http://www.ehbio.com/Cloud_Platform/front/#/analysis?page=b%27MjQ%3D%27)

[RNA translation](http://www.ehbio.com/Cloud_Platform/front/#/analysis?page=b%27MjQ%3D%27)

In the demo1, paste a sequence with FASTA format.

In the transforming parameters:

* Specify translate sequences from the first frame by selecting the option of `the first frame` in the `Frames used for translation` parameter;
* Specify translate sequences in positive strand by selecting the option of `Forward chain` in the `Select sequence strand` parameter;
* Specify standard codon table by selecting the option of `Standard` in the `Codon table` parameter.



## [Reverse File Line](http://www.ehbio.com/Cloud_Platform/front/#/analysis?page=b%27MjY%3D%27)

[Reverse File Line](http://www.ehbio.com/Cloud_Platform/front/#/analysis?page=b%27MjY%3D%27)

In the demo1, paste a matrix including the expression of genes in different sample.

In the transforming parameters:

- Do not output the first line of the file in reverse by selecting the option of `True` in the `Header` parameter.

<!--chapter:end:01.Data.Rmd-->

# Plot


## Boxplot

Both `wide matrix` and `long matrix` data can be used to draw boxplot. In the demo1, we used the gene expression table in different samples with long matrix format and the metadata table of samples.


In the drawing parameters:


* Specify the x-axis to display group information by selecting the option of `conditions` in the `X-axis variable` parameter;

* Specify the y-axis to display the expression of genes in different samples by selecting the option of `ENSG00000109689` in the `Y-axis variable` parameter;

* Add lines of the paired samples in the two groups by selecting the option of `individual` in the `Group variable for lining points` parameter;

* Use the color set “Set3” to color the boxes of two groups by selecting the option of `Set3` in the `Manual color vector (color set)` parameter;

* The `Do statistics significane test for each group` parameter is selected as `yes` so that a letter is added to the top of the box to show whether the gene is significantly different between the two groups.


![](http://www.ehbio.com/Cloud_Platform/Picture_list/Boxplot_demo1.png)



## Flower

In the demo1, paste two-column matrix with the sample information of genes.


In the drawing parameters:


* Specify the column containing genes by selecting the option of `Gene` in the `Column containing all items` parameter;

* Specify the column containing sample information by selecting the option of `Sample` in the `Column containing all sets information` parameter;

* Change the label of the center circle which reflecting the number of common genes of all samples by inputting `core` in the textarea of `Center circle label` parameter.


![](http://www.ehbio.com/Cloud_Platform/Picture_list/flower_demo1.png)



## Line plot

Both `wide matrix` and `long matrix` data can be used to draw line plot. In the demo1, we used the gene expression table in different samples with wide matrix format.


In the drawing parameters:


Use the color set “Set3” to color the lines of genes by selecting the option of `Set3` in the `Manual color vector (color set)` parameter.

![](http://www.ehbio.com/Cloud_Platform/Picture_list/line_demo1.png)



##  Pretty heatmap

In the demo1, we used the common gene expression profile which contains the expression of genes in different samples.


In the drawing parameters:


* The `Duplicate rownames` parameter is selected as `Automatically rename` to deal with duplicate row names of data;

* The `Scale data` parameter is selected as `Raw` to scale the rows of data for clustering and visualization;

* Use the color set “Set3” to color the lines of genes by selecting the option of `Set3` in the `Manual color vector (color set)` parameter.


![](http://www.ehbio.com/Cloud_Platform/Picture_list/pheatmap_demo1.png)



##  Volcano plot

In the demo1, we used the different gene analysis result incluing all gene name, the mean of gene expression between the two groups, log2 fold change of gene expression in the two groups, statistical significance results, some interesting gene names, and the information whether the gene is different between the two groups.


In the drawing parameters:


* Specify the name of the column whose value is log2 fold change of gene expression in the two groups by selecting the option of `log2FoldChange` in the `Fold change column` parameter;

* Specify the name of the column whose value is statistical significance results by selecting the option of `padj` in the `Statistical significance column` parameter;

* The `Log10 transform significance value` parameter is selected as `Log 10 transform` to transform log10 on the statistical significance results;

* Specify the name of the column whose value is the information whether the gene is different in the two groups by selecting the option of `Level` in the `Gene expression change status variable` parameter;

* After selecting the option of `Level` in the `Gene expression change status variable` parameter, the order of variables in the `level` can be set by selecting the order of the options of the `Status variable order` parameter;

* Change the color transparency of points by inputting `0.4` in the textarea of `Color transparency` parameter;

* Add the horizontal lines to show the significance threshold by inputting `fdr` in the textarea of `Horizontal line positions` parameter;

* Add the horizontal and vertical lines to show the threshold of significance and log2 fold change by inputting `0.05,1` in the textarea of `DE genes filtering threshold` parameter. And if `Gene expression change status variable` parameter is empty, the parameter will automatically determine which genes are the different between the two groups based on the provided thresholds.


![](http://www.ehbio.com/Cloud_Platform/Picture_list/volcano_demo1.png)



##  VennDiagram plot

In the demo1, paste two-column matrix with the sample information of genes.


In the drawing parameters:


* Specify the column containing genes by selecting the option of `Gene` in the `Column containing all items` parameter;

* Specify the column containing sample information by selecting the option of `Sample` in the `Column containing all sets information` parameter;

* Samples of interest and order of presentation can be set by selecting `Set1, Set2, Set3, Set4` (multiple options in order) of the `Choose which sets to plot and their order` parameter;

* Change the label size by inputting `0.6` in the textarea of `Label size` parameter;

* Change the blank range around the diagram by inputting `0.1` in the textarea of `Margins` parameter.


![](http://www.ehbio.com/Cloud_Platform/Picture_list/VennDiagram_demo1.png)



##  Enrichment plot

In the demo1, paste four-column matrix with the group information, GeneRatio, statistical significance results, the number of genes of GO terms, and the description of GO terms.


In the drawing parameters:


* Specify the x-axis to display GeneRatio by selecting the option of `geneRatio` in the `X-axis variable` parameter;

* Specify the y-axis to display the description of GO terms by selecting the option of `Description` in the `Y-axis variable` parameter;

* Specify the color of points to display the statistical significance results by selecting the option of `Qvalue` in the `Color variable` parameter;

* Neg log10 transform statistical significance results by selecting the option of `Qvalue` in the `Neg log10 transform variable` parameter;

* Specify the size of points to display the number of genes of GO terms by selecting the option of `Count` in the `Point size variable` parameter;

* Specify the shape of points to display the group information by selecting the option of `SampleGroup` in the `Shape variable` parameter.


![](http://www.ehbio.com/Cloud_Platform/Picture_list/enrichment_demo1.png)



##  Upsetview plot

Both `wide matrix` and `long matrix with header` data can be used to draw upsetview plot. In the demo1, paste wide matrix containing the name of movies and the style of movies.


In the drawing parameters:


Specify the threshold of intersections to plot by inputting `7` in the textarea of the `Number of intersections to show` parameter.

![](http://www.ehbio.com/Cloud_Platform/Picture_list/upsetview_demo1.png)



##  Scatter plot

In the demo1, paste four-column matrix with gene names, the sample information, gene expression, and gene percent.


* Specify the x-axis to display gene by selecting the option of `Gene` in the `X-axis variable` parameter;

* Specify the y-axis to display the sample information by selecting the option of `Cluster` in the `Y-axis variable` parameter;

* Change the color of points to display the gene expression by selecting the option of `Expr` in the `Color variable` parameter;

* Add the label of points to display the gene expression by selecting the option of `Expr` in the `Point size variable` parameter;

* Change the size of points to display the gene percent by selecting the option of `Percent` in the `Size variable` parameter;

* The `Legend position` parameter is selected as `Top` to put the legend above the graph.


![](http://www.ehbio.com/Cloud_Platform/Picture_list/scatter_demo1.png)



##  Bar plot

Both `wide matrix` and `long matrix` data can be used to draw bar plot. In the demo1, we used the gene expression table in different samples with long matrix format.


* Specify the x-axis to display sample information by selecting the option of `ID` in the `X-axis variable` parameter;

* Specify the y-axis to display the expression of genes in different samples by selecting the option of `Expression` in the `Y-axis variable` parameter;

* Change the color of points to display the gene expression by selecting the option of `Gene` in the `Color variable` parameter;

* The `Add text` parameter is selected as `True` so that the texts are added to bars to display the gene expressions;

* Change the font size by inputting `10` in the textarea of `Base font size` parameter;

* Use the color set “Set3” to color the bars by selecting the option of `Set3` in the `Manual color vector (color set)` parameter.


![](http://www.ehbio.com/Cloud_Platform/Picture_list/Bar_demo1.png)



##  Histogram

Both `wide matrix` and `long matrix` data can be used to draw histogram. In the demo1, we used a data which is the weight in different genders with long matrix format.


In the drawing parameters:


* Specify the x-axis to display weight by selecting the option of `weight` in the `X-axis variable` parameter;

* Use the gender as group information by selecting the option of `sex` in the `Group variable` parameter;

* Specify the y-axis to display the density of weight by selecting the option of `Density` in the `Y-axis variable` parameter;

* The graph is composed of histogram and density curve by selecting the option of `Line and Histogram` in the `Plot type` parameter;

* `Fill areas` parameter is selecting as `True` to fill the plot with colors;

* `Vline at mean value` parameter is selecting as `True` to add vertical lines for each group.


![](http://www.ehbio.com/Cloud_Platform/Picture_list/histogram_demo1.png)



##  EulerDiagrams plot

In the demo1, paste two-column matrix with the sample information of genes.


In the drawing parameters:


* The `Specified input format` parameter need to be selected as `Items` due to the need to count the number of genes in different sets;

* Specify the column containing genes by selecting the option of `Gene` in the `Column containing all items` parameter;

* Specify the column containing sample information by selecting the option of `Sample` in the `Column containing all sets information` parameter;

* Set `Plot type` parameter to `Counts` to add the number of genes in different sets;

* Set `Plot shape` parameter to `Circle` to make the graph corresponding to all groups circular;

* Change the font size for numbers by inputting `1` in the textarea of `Font size for numbers` parameter;

* Change the font size for labels by inputting `1` in the textarea of `Font size for labels` parameter;

* Set `Line type` parameter to `Soild` to make the edge of the graph the solid lines;

* Change the color transparency of points by inputting `0.6` in the textarea of `Color transparency` parameter.


![](http://www.ehbio.com/Cloud_Platform/Picture_list/euler_demo1.png)



##  Non-classical venn

In the demo1, paste two-column matrix with the sample information of genes.


In the drawing parameters:


* Specify the column containing genes by selecting the option of `Gene` in the `Column containing all items` parameter;

* Specify the column containing sample information by selecting the option of `Sample` in the `Column containing all sets information` parameter;

* Specify the interest samples to display by selecting the option of `Set1, Set2, Set3` in the `Select sets to show` parameter;

* The `Do weighted` parameter is selected as `No` so that do not calculate the weight of the data;

* The `Venn type` parameter is selected as `Triangles` so that each set is displayed as a triangle and combined into a triangle;

* The `Show the set label` parameter is selected as `True` so that each set is displayed as a triangle and combines into a triangle;

* Add the sample name on the graph by selecting `True` in the `Show the set label` parameter;

* Fill the sets with colors by selecting `True` in the `Fill set` parameter;

* Add the sample boundaries on the graph by selecting `True` in the `Show boundaries of the Sets` parameter;

* Add the elements information of different sets on the graph by selecting `Elements` in the `FaceText` parameter.


![](http://www.ehbio.com/Cloud_Platform/Picture_list/VennDiagram2_demo1.png)


<!--chapter:end:02.plot.Rmd-->

# Analysis


##  [WGCNA](http://www.ehbio.com/Cloud_Platform/front/#/analysis?page=b%27MTY%3D%27)

In the demo1, we used the gene expression table in different samples and the trait data of samples.


In the analysis parameters:


- Specify Bicor to calculate the correlation by selecting the option `Bicor` in the `Aorrelation algorithms` parameter;

- Ahoose a type of network by selecting the option `Signed` in the `Network type` parameter;

- Specify 30 to check by inputting `30` in the textarea of `Specify maximum power to check` parameter;

- Pick the top 2000 genes with the biggest difference between samples to analyse by inputting `2000` in the textarea of `Only select top genes with maximum variances` parameter;

- Remove outlier samples by selecting `TRUE` in the textarea of `Remove outlier samples` parameter;

- Specify -2.5 as the threshold for judging abnormal samples by inputting `-2.5` in the textarea of `Outlier sample detection threshold` parameter;

- Specify 0.85 to define scale-free network by inputting `2` in the textarea of `R square cut` parameter;

- Detect the module whose size is lower than 25 by inputting `25` in the textarea of `Minimum module size for module detection` parameter;

- Specify 2 to split module by inputting `2` in the textarea of `Deep split` parameter;

- Set a random number to ensure that the result is repeatable by inputting `2020` in the `Seed for random number generator` parameter.



##  [DE analysis (limma)](http://www.ehbio.com/Cloud_Platform/front/#/analysis?page=b%27MjU%3D%27)

In the demo1, we used the raw reads count table in different samples and the metadata of samples.


In the analysis parameters:


* Specify the type of input data by selecting the option `Raw reads count` in the `Expression data type` parameter;
* Specify the column containing group information by selecting the option `conditions` in the `Group` parameter;
* Remove outlier samples by selecting `TRUE` in the textarea of `Detect and remove outlier samples` parameter;
* Do not detect and remove batch effect by selecting `False` in the textarea of `Detect and remove outlier samples` parameter;
* The threshold is 1 and -1 of Log2 Fold change by inputting `1` in the textarea of `Log2 Fold change` parameter;
* The threshold is 0.05 of FDR by inputting `0.05` in the textarea of `False discovery rate` parameter.




<!--chapter:end:03.analysis.Rmd-->

# ImageGP CLI

`imagegp` is a cross-platform command-line client for ImageGP. It communicates with the ImageGP server through its HTTP API, allowing users to submit analyses and retrieve results directly from a local terminal.

The `--server` option should specify the ImageGP API base URL rather than only the domain name. During a typical run, the CLI uploads local input files, submits the analysis task, monitors the asynchronous job status, downloads the resulting ZIP archive, and extracts the result files into a local output directory.

The analysis itself is executed on the [ImageGP](https://www.bic.ac.cn/BIC/) server.

## Installation

Choose one of the following methods to install `imagegp`.

### Install from PyPI

```bash
pip install imagegp-cli
```

### Install from GitHub

```bash
pip install "git+https://github.com/Tong-Chen/imagegp-cli.git"
```

### Install from Gitee

```bash
pip install "git+https://gitee.com/ct5869/imagegp-cli.git"
```

### Install from source

```bash
git clone https://github.com/Tong-Chen/imagegp-cli.git
cd imagegp-cli
python -m pip install .
```

## CLI usage

### Basic test

Verify that the CLI is installed correctly and can communicate with the ImageGP server:

```bash
imagegp --help
imagegp tools list
```

### Standard workflow

The current ImageGP server requires authentication for task submission, file upload, status queries, and result downloads.

Register an account at [https://www.bic.ac.cn/BIC/#/userManage](https://www.bic.ac.cn/BIC/#/userManage). Registration is free and requires an email address.

The server login API currently expects the password digest used by the ImageGP web client. By default, `imagegp login` converts the interactively entered password to an MD5 digest before authentication. If an already-generated digest is available, use `--password-digest`.

```bash
# Log in interactively and store the authentication token
# in the system keychain
imagegp login

# Enter the registered email address and password when prompted

# Log out when needed
imagegp logout
```

### Check the CLI version

```bash
imagegp version
```

### List available tools

```bash
imagegp tools list
```

Example output is shown below. Only the first six tools are displayed here:

```text
1       tool    Boxplot
2       tool    Flower plot
3       tool    Line plot
4       tool    Long to wide matrix
5       tool    Merge matrixes
6       tool    Pretty heatmap
```

### Generate a configuration template

Use `config init` to generate an editable configuration file for a selected ImageGP tool:

```bash
# Double quotation marks are recommended, especially for
# tool names containing spaces
imagegp config init --tool "Boxplot" --output boxplot.yaml

# Overwrite an existing configuration file
imagegp config init --tool "Boxplot" --output boxplot.yaml --force
```

The `examples` directory also contains example YAML files that can be used as configuration templates with representative parameters and input files.

### Run a tool

Prepare the required input files, edit the generated configuration file as needed, and submit the analysis:

```bash
imagegp run \
  --config boxplot.yaml \
  --input-dir ./input \
  --output-dir ./result
```

### Run a tool using a built-in demo

For a simpler first test, initialize the configuration directly from a server-provided demo:

```bash
imagegp config init \
  --tool "Boxplot" \
  --demo Demo1 \
  --output boxplot-demo1.yaml

imagegp run \
  --config boxplot-demo1.yaml \
  --input-dir ./input \
  --output-dir ./result
```

A successful run produces output similar to:

```text
status=SUCCESS
output_dir=/Users/ct/github/imagegp-cli/examples/result/run/artifacts/Boxplot_20260805_143210_42
```

By default, only the downloaded analysis results are retained under:

```text
result/run/artifacts/
```

Each run is stored in a directory named according to the tool and execution timestamp. Any parent-directory structure contained in the server-generated ZIP archive is preserved. For example:

```text
result/run/artifacts/Boxplot_20260805_143210_42/
└── plot/
    └── result.png
```

If an analysis fails, the CLI automatically attempts to download the corresponding server log for diagnosis. For a successful run, use `--keep-log` if you also want to retain the server log locally.

```bash
imagegp run --config boxplot.yaml --keep-log
```

### Run another tool using a demo

The same workflow can be used for other ImageGP modules. For example:

```bash
imagegp config init \
  --tool "WGCNA" \
  --demo Demo1 \
  --output WGCNA-demo1.yaml

imagegp run \
  --config WGCNA-demo1.yaml \
  --input-dir ./input \
  --output-dir ./result
```

Example output:

```text
status=SUCCESS
output_dir=/Users/ct/github/imagegp-cli/examples/result/run/artifacts/WGCNA_20260805_143210_43
```

## Configuration templates

The CLI can query server-side tool metadata and use it to generate editable YAML or JSON configuration files.

For example:

```bash
imagegp tools list --query boxplot
imagegp config init --tool 1 --output boxplot.yaml
```

To initialize the configuration from a server-provided demo, including its predefined parameter values and example input files, use `--demo`:

```bash
imagegp config init \
  --tool 1 \
  --demo Demo1 \
  --output boxplot-demo.yaml
```

Demo text inputs are written to the input directory associated with the generated configuration. Demo files referenced by the server are downloaded automatically. Use `--force` to overwrite existing demo files or an existing configuration file.

The generated template includes:

* tool ID;
* required input slots;
* default parameter values;
* input and output directories;
* runtime settings;
* static parameter choices under `_template_help`.

For parameters whose available choices depend on the uploaded data, `_template_help` indicates that the options are derived from column names or unique values in the selected input file.

Parameters are organized into `required` and `optional` sections to make the configuration easier to inspect and edit:

```yaml
params:
  required:
    X_variable: ""
  optional:
    color_variable: ""
```

Before submitting a task, `imagegp run` automatically flattens these sections into the parameter structure expected by the ImageGP API.

Existing configuration files using a flat `params` mapping remain supported.

Before execution, users should review the generated configuration and replace empty required values and input paths where necessary:

```bash
imagegp run --config boxplot.yaml
```

Use `--force` to overwrite an existing configuration template.

If the output file name ends in `.json`, the CLI generates a JSON configuration instead of YAML:

```bash
imagegp config init \
  --tool 17 \
  --output boxplot.json \
  --force
```

## Machine-readable output

For automated workflows, use `--json-output`:

```bash
imagegp run --config boxplot.yaml --json-output
```

This option writes a machine-readable run summary to standard output.

It does not automatically create a local `result.json` file or copy the server-side `manifest.json`. The local file:

```text
result/run/manifest.json
```

contains the task status and run identifiers, but does not contain the submitted parameter values.

## Chinese language support

The command-line interface supports both English and Chinese. English is used by default.

The language can be configured through an environment variable:

```bash
export IMAGEGP_LANGUAGE=zh
imagegp --help
```

Alternatively, specify the language directly before the subcommand:

```bash
imagegp --lang zh tools list
```

`--lang` is an alias for `--language`. Supported values are:

```text
en
zh
```

Machine-readable JSON field names remain unchanged regardless of the selected interface language.

## Optional configuration

The following settings are optional and are not required for routine interactive use.

### Authentication token and server URL

An authentication token and ImageGP API server URL can be provided through environment variables.

Linux or macOS:

```bash
export IMAGEGP_TOKEN='...'
export IMAGEGP_SERVER='https://www.bic.ac.cn/Cloud_Platform_API'
```

Windows PowerShell:

```powershell
$env:IMAGEGP_TOKEN = '...'
$env:IMAGEGP_SERVER = 'https://www.bic.ac.cn/Cloud_Platform_API'
```

`IMAGEGP_SERVER` should contain the complete ImageGP API base URL rather than only the website domain.

## Development installation

For development, create a virtual environment and install the package in editable mode:

```bash
python -m venv .venv
source .venv/bin/activate       # Windows: .venv\Scripts\activate
python -m pip install -e .
```

<!--chapter:end:10.ImageGPCLI.Rmd-->

# ImageGP Tool Catalog

## Professional plots in seconds

### Boxplot

#### Official access link

<https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MQ=='>

#### Core function description

Boxplots are widely used in omics data analysis to summarize and compare the distributions of quantitative measurements across biological groups, experimental conditions, or sample categories. In transcriptomics, boxplots can display normalized gene expression levels for selected genes across tissues, disease states, treatments, or time points, allowing researchers to assess differences in median expression, variability, and potential outliers. In metagenomic and microbiome studies, they are frequently used to compare the relative abundances of microbial taxa, functional pathways, or antimicrobial resistance genes among cohorts. Because abundance data are often highly skewed and contain many low or zero values, appropriate transformations, such as logarithmic transformation, should be considered before visualization. Boxplots are also commonly applied to alpha-diversity indices, including Shannon, Simpson, and Chao1 metrics, to evaluate differences in microbial richness and diversity between groups. In single-cell RNA sequencing, they can illustrate the expression of marker genes, pathway scores, module scores, or pseudotime-associated measurements across cell types, clusters, developmental stages, or treatment conditions. Beyond these applications, boxplots are useful for proteomic intensities, metabolite concentrations, methylation levels, copy-number values, enzyme activities, clinical measurements, and model-performance metrics. Each box typically represents the interquartile range, with the central line indicating the median and the whiskers describing the non-outlier range. However, boxplots should ideally be combined with individual data points, sample-size information, and appropriate statistical tests, because they may conceal multimodal distributions, unequal group sizes, and biologically meaningful subpopulations.

#### Statistical model or algorithmic principle

A boxplot is a nonparametric descriptive-statistical visualization based on the empirical quantiles of a quantitative variable. It does not assume that the data follow a normal or other predefined probability distribution. Given observations ($x_1,\ldots,x_n$), the values are first sorted, and three quartiles are calculated: the first quartile ($Q_1$), median ($Q_2$), and third quartile ($Q_3$), corresponding approximately to the 25th, 50th, and 75th percentiles. The box extends from ($Q_1$) to ($Q_3$), thereby containing the central 50% of observations. Its length is the interquartile range, ($IQR=Q_3-Q_1$), which provides a robust measure of dispersion because it is less sensitive to extreme values than the standard deviation. The line inside the box represents the median and provides a robust estimate of the distribution’s central tendency.

In the commonly used Tukey boxplot, the lower and upper outlier fences are defined as ($Q_1-1.5\times IQR$) and ($Q_3+1.5\times IQR$), respectively. The whiskers extend to the smallest and largest observed values that remain within these fences, rather than necessarily extending to the absolute minimum and maximum. Observations outside the fences are plotted individually as potential outliers. The factor 1.5 is a heuristic rather than a formal significance threshold; for normally distributed data, it identifies only a small proportion of observations as potential outliers. Relative whisker lengths and the position of the median within the box can indicate skewness, while differences among grouped boxplots reveal changes in central tendency and variability. However, boxplots do not directly show sample density, multimodality, statistical significance, or the biological validity of identified outliers.

#### Demo data, acceptable input formats, biological objectives, parameters, and outputs

Use this workflow to visualize, compare, and statistically evaluate the distributions of quantitative biological measurements across experimental groups, sample classes, cell populations, or biological conditions. Typical applications include gene expression analysis, microbial taxonomic or functional abundance comparison, alpha-diversity analysis, single-cell marker-gene visualization, metabolite or protein abundance analysis, and other quantitative omics measurements.

The input table should contain numeric measurements together with variables identifying the corresponding biological feature, sample, group, condition, or individual. Biological identifiers and sample labels should be unique, consistent across files, and matched exactly between the measurement table and metadata file.

Accepted input formats include:

- **XLSX** — An Excel workbook containing a biological measurement table, sample metadata, or both. The relevant data should be stored in a clearly structured worksheet with column headers.
    
- **TXT/TSV** — A tab-delimited text file containing quantitative measurements in long or wide format, sample metadata, feature annotations, or other variables required for grouping and visualization.


System demonstration datasets are provided below.

**Demo 1: Paired comparison of gene expression between two or more conditions**

Visualizes gene expression measurements collected from the same biological individuals, samples, or matched experimental units under different conditions. Samples belonging to the same individual can be connected to show within-subject changes and reduce the visual influence of inter-individual variability.

- [Download `system_file/boxplot/text_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/boxplot/text_Demo1.txt)
- [Download `system_file/boxplot/text_metadata_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/boxplot/text_metadata_Demo1.txt)

**Demo 2: Multi-gene expression comparison with statistical testing and faceting**

Compares the expression levels of multiple genes across two or more biological groups. Each gene is displayed in a separate facet, and statistical tests can be performed independently for the specified group comparisons.

- [Download `system_file/boxplot/boxplot2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/boxplot/boxplot2.txt)
    
- [Download `system_file/boxplot/boxplot2metadata.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/boxplot/boxplot2metadata.txt)
    

**Demo 3: Comparison of expression distributions for multiple genes across several groups**

Displays the distributions of multiple gene-expression measurements across several experimental groups or biological conditions. This example is suitable for evaluating differences in median expression, within-group variability, skewness, and potential outliers.

- [Download `system_file/boxplot/text_Demo3.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/boxplot/text_Demo3.txt)
    

**Demo 4: Comparison of microbial alpha diversity across three groups**

Compares sample-level alpha-diversity indices derived from OTU or ASV profiles across three biological or experimental groups. Common indices include Shannon diversity, Simpson diversity, Chao1 richness, observed features, and related measures.

- [Download `system_file/boxplot/alpha.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/boxplot/alpha.txt)
    
- [Download `system_file/alpha_metadata.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/alpha_metadata.txt)
    

**Demo 5: Vertical visualization of single-cell marker-gene expression**

Displays the expression distributions of selected marker genes across cell types, clusters, developmental states, or treatment groups using vertically oriented boxplots. This layout is suitable when group labels are short and direct comparison across cell populations is required.

- [Download `system_file/boxplot/boxplot_singlecell.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/boxplot/boxplot_singlecell.txt)
    

**Demo 6: Horizontal visualization of single-cell marker-gene expression**

Displays single-cell marker-gene expression using horizontally oriented boxplots. This layout is preferable when cell-type names, cluster annotations, or marker labels are long or when many categories need to be shown clearly.

- [Download `system_file/boxplot/boxplot_singlecell2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/boxplot/boxplot_singlecell2.txt)
    

The primary output is a publication-ready boxplot or composite distribution plot. Depending on the selected options, additional outputs may include individual sample points, paired-sample connecting lines, statistical significance annotations, a statistical-test summary table, and a reproducible plotting script.

#### Key biological parameters

- **Input metadata data** — Uploads or selects the sample metadata table containing biological annotations such as treatment, tissue, disease status, genotype, time point, cell type, batch, subject identifier, or other grouping variables. Sample identifiers in the metadata must match those in the measurement table.
    
- **X-axis variable** — Specifies the categorical or quantitative variable displayed on the x-axis. It commonly represents the biological grouping factor, such as treatment group, tissue type, disease status, genotype, time point, cell cluster, or microbial category. In a horizontal plot, this variable may instead represent the measured value.
    
- **Y-axis variable** — Specifies the quantitative biological measurement displayed on the y-axis, such as normalized gene expression, taxon abundance, alpha-diversity index, protein intensity, metabolite concentration, methylation level, pathway score, or clinical measurement. In a horizontal plot, this variable may define the grouping category.
    
- **Group variable for linking points** — Identifies repeated or matched observations originating from the same biological individual, sample, subject, clone, or experimental unit. Measurements with the same identifier are connected by lines, enabling visualization of within-subject or paired changes across conditions. This parameter should be used only when the observations are biologically paired.
    
- **Log transform** — Applies a logarithmic transformation to the quantitative measurements before plotting. Log transformation can reduce right skew, compress extreme values, stabilize variance, and improve visualization of measurements spanning several orders of magnitude. Available choices include `Raw`, `Log2`, and `Log10`. Use `Raw` for untransformed values. Zero or negative values must be handled appropriately before applying a logarithmic transformation.
    
- **Plot type** — Determines how the distribution and individual observations are visualized without altering the underlying data. Available choices include `Box plot`, `Jitter plot`, `Dotplot`, `Violin plot`, `Box+Jitter`, `Box+Dotplot`, `Box+Violin`, and `Violin+Jitter`. Boxplots summarize the median and interquartile range; jitter and dot plots display individual observations; violin plots show the estimated distribution density. Combined plot types are generally recommended when sample size permits because they reveal both summary statistics and the underlying observations.
    
- **Perform statistical significance tests between groups** — Determines whether statistical comparisons are performed for the specified biological groups. When enabled, the workflow calculates group-wise significance tests and may display p-values or significance symbols on the figure. The selected test should be compatible with the study design, data distribution, number of groups, and whether samples are independent or paired. Default: `FALSE`. Available choices include `Yes` and `No`.

#### Complete analysis workflow

1. The script reads and validates the biological input table, checking feature identifiers, sample labels, groups, and quantitative values.
2. It selects the requested biological variables and applies transformations, ordering, filtering, or scaling specified by the user.
3. When applicable, it performs the relevant statistical test, set operation, enrichment summary, clustering, or feature classification.
4. It generates the visualization so that differences, associations, distributions, overlaps, or biological patterns can be interpreted.
5. It exports the figure, supporting result tables, and the reproducible analysis script.

#### Required R packages and versions

| Package        |                Version |
| -------------- | ---------------------: |
| `dplyr`        |                `1.2.1` |
| `ggbeeswarm`   |                `0.6.0` |
| `ggplot2`      |                `4.0.3` |
| `htmlwidgets`  |                `1.6.4` |
| `ImageGP`      |                `0.2.1` |
| `multcompView` | `0.1-10` |
| `plotly`       | `4.11.0` |
| `reshape2`     |                `1.4.5` |
| `scales`       |                `1.4.0` |

#### Original peer-reviewed paper(s)

- [Chen et al. (2024), ImageGP 2 for enhanced data visualization and reproducible analysis in biomedical research](https://doi.org/10.1002/imt2.5)



### Flower plot

#### Official access link

<https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'Mg=='>

#### Core function description

Flower plot is an ImageGP tool for summarizing shared and group-specific biological features across multiple datasets, experimental conditions, treatments, populations, or analytical methods. Each ellipse represents one feature set, while the center of the flower represents features shared by all included sets. The non-overlapping region of each ellipse reports features uniquely detected in the corresponding group.

The tool is particularly useful for integrating and comparing multiple omics-derived feature lists. In transcriptomic studies, it can identify differentially expressed genes consistently detected across tissues, treatments, time points, or independent experiments, as well as genes specific to an individual condition. In microbiome studies, it can summarize core taxa shared across sample groups, treatment-specific microorganisms, habitat-specific OTUs or ASVs, and differentially abundant taxa repeatedly identified in multiple comparisons. Similar applications include comparison of proteins, metabolites, pathways, gene families, resistance genes, biomarkers, or other feature-level results.

Flower plots can also be used to assess agreement among analytical methods. For example, users may compare differential genes identified by DESeq2, edgeR, and limma, or differential taxa detected by LEfSe, ANCOM-BC, MaAsLin, and other methods. Features detected consistently by several methods may be considered more robust candidates, whereas method-specific features can be examined for differences in model assumptions, filtering criteria, normalization strategies, or statistical power.

For multi-treatment experiments, the workflow provides a concise overview of common responses and treatment-specific effects. Shared features may represent conserved biological responses, core microbial communities, or reproducible biomarkers, while unique features may indicate treatment-specific mechanisms or ecological adaptations. However, a Flower plot is primarily a descriptive set-comparison visualization. It does not evaluate whether an observed overlap is statistically greater than expected by chance, and it does not account for effect size, direction of change, abundance, statistical significance, or dependency among datasets unless these criteria are applied before generating the input lists.

#### Statistical model or algorithmic principle

The Flower plot is based on set operations rather than a probabilistic statistical model. Let each input group be represented as a set of biological identifiers:

  

$$
S_1,S_2,\ldots,S_k  
$$
where each set may contain genes, proteins, taxa, metabolites, pathways, or other biological features.

The features shared by all groups are calculated using the intersection:
  

$$
S_{\mathrm{common}}=\bigcap_{i=1}^{k}S_i 
$$
The number displayed in the center of the flower is:
  

$$
N_{\mathrm{common}}=\left|S_{\mathrm{common}}\right|  
$$
For group ($i$), the group-specific feature set is calculated as:



$$
S_{i,\mathrm{unique}}=S_i\setminus\bigcup_{j\neq i}S_j  
$$
and the corresponding unique feature count is:
  

$$
N_{i,\mathrm{unique}}=\left|S_{i,\mathrm{unique}}\right|  
$$
Depending on the selected option, the value displayed in each ellipse may represent either the total number of features in that group or the number remaining after removal of features shared by all groups.

Before performing set operations, identifiers should be standardized and duplicate entries should be removed. Differences in capitalization, gene symbols, taxonomic ranks, database versions, or identifier types may otherwise cause biologically identical features to be treated as distinct items. For directional results such as upregulated and downregulated genes, the two directions should generally be analyzed separately because the same feature may exhibit opposite responses under different conditions.

The standard Flower plot emphasizes the intersection shared by all sets and the unique component of each set. It does not display every possible partial intersection among subsets of groups. When detailed pairwise or higher-order intersection patterns are required, an UpSet plot, Venn diagram or intersection table is more appropriate.

#### Demo data, acceptable input formats, biological objectives, parameters, and outputs

Use this tool when the biological objective is to compare common and group-specific biological features across multiple lists, datasets, experimental conditions, treatments, populations, or analytical methods.

Typical applications include:

- identifying differentially expressed genes shared across multiple treatments, tissues, time points, or studies;
- selecting robust differential genes or taxa repeatedly detected by several statistical methods;
- identifying core microorganisms shared among multiple sample groups;
- identifying group-specific, treatment-specific, tissue-specific, or habitat-specific taxa;
- comparing common and unique pathways, metabolites, proteins, gene families, or biomarkers;
- evaluating similarities and differences among multiple analytical pipelines;
- distinguishing conserved biological responses from condition-specific responses.

Input data should contain stable biological identifiers and a variable indicating the dataset, group, condition, treatment, or method to which each identifier belongs. Identifiers should be represented consistently across all groups. For example, gene identifiers should not mix gene symbols, transcript IDs, and database accession numbers unless they have first been converted to a common identifier system.

Accepted input formats include:

- **XLSX** — An Excel workbook containing a biological feature table. The relevant worksheet should include a column containing feature identifiers and, where required, columns defining the corresponding groups or feature lists.
    
- **TXT/TSV** — A tab-delimited text file containing biological feature identifiers organized by group, condition, treatment, dataset, or analytical method.
    

A system demonstration dataset is provided below.

**Demo 1: Comparison of shared and group-specific biological features across multiple sets**

This demonstration illustrates how to summarize biological features shared by all input groups and features specific to each group. The input features may represent genes, proteins, OTUs, ASVs, microbial taxa, metabolites, pathways, biomarkers, or results produced by different analytical methods.

- [Download `system_file/flower/text_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/flower/text_Demo1.txt)
    

The primary output is a Flower plot showing the common feature count in the center and the total or group-specific feature count in each ellipse. Additional outputs may include a table of features shared by all groups, group-specific feature lists, set-size summaries, and a reproducible plotting script.

The output can support subsequent biological decisions such as selecting reproducible candidate genes, defining a core microbiome, identifying treatment-specific taxa, prioritizing consensus biomarkers, comparing analytical methods, or designing downstream enrichment and experimental validation analyses.

#### Key biological parameters

- **Column containing all items** — Selects the column containing the biological feature identifiers used for set comparison. These identifiers may represent genes, proteins, transcripts, OTUs, ASVs, species, metabolites, pathways, gene families, resistance genes, or other biological entities. Identifiers should be standardized across all groups, and duplicated identifiers within the same group should be removed or interpreted consistently.
    
- **Ellipse color** — Specifies the colors assigned to the ellipses representing the input biological groups, experimental conditions, treatments, datasets, or analytical methods. Colors affect only visualization and do not change the calculated feature intersections. Distinct and interpretable colors are recommended when comparing several groups.
    
- **Ellipse color transparency** — Controls the transparency of the ellipse fill. Lower transparency values produce more opaque ellipses, whereas higher transparency values make overlapping graphical elements easier to distinguish. This parameter affects only figure appearance and has no effect on feature membership or intersection counts. Default: `0.6`.
    
- **Delete common items** — Determines whether features shared by all input groups are removed before calculating the number displayed for each individual ellipse. When set to `Yes`, each ellipse displays the number of features remaining after removal of the common intersection, thereby emphasizing group-specific or non-common features. When set to `No`, each ellipse displays the total number of features in that group, including features also present in the common intersection. Default: `TRUE`. Available choices include `No` and `Yes`.
    
#### Interpretation guidance

The central region represents features present in every included group and may indicate conserved responses, reproducible discoveries, core microbial members, or consensus candidates across methods. Features unique to an ellipse may indicate condition-specific responses, treatment-specific microorganisms, tissue-specific genes, method-dependent findings, or technical differences among datasets.

The biological interpretation depends strongly on how the input lists were generated. A feature appearing in several lists is not necessarily biologically important, and a feature appearing in only one list is not necessarily unreliable. Results should be interpreted together with effect direction, fold change, abundance, prevalence, statistical significance, detection threshold, sample size, and experimental design.

For differential-analysis results, consistent filtering thresholds should preferably be applied across all groups or methods. When comparing analytical methods, differences in normalization, statistical assumptions, multiple-testing correction, and feature filtering should be documented because these factors can substantially influence the observed overlap.

#### Complete analysis workflow

1. The script reads and validates the biological input table, checking feature identifiers, sample labels, groups, and quantitative values.
2. It selects the requested biological variables and applies transformations, ordering, filtering, or scaling specified by the user.
3. When applicable, it performs the relevant statistical test, set operation, enrichment summary, clustering, or feature classification.
4. It generates the visualization so that differences, associations, distributions, overlaps, or biological patterns can be interpreted.
5. It exports the figure, supporting result tables, and the reproducible analysis script.

#### Required R packages and versions

| Package        |                Version |
| -------------- | ---------------------: |
| `ImageGP`      |                `0.2.1` |
| `plotrix`      | `3.8-4` |
| `RColorBrewer` |                `1.1-3` |

#### Original peer-reviewed paper(s)

- [Lex et al. (2014), UpSet: visualization of intersecting sets](https://doi.org/10.1109/TVCG.2014.2346248)
- [Yang et al. (2024), Visualizing set relationships: EVenn's comprehensive approach to Venn diagrams]([https://doi.org/10.1002/imt2.184](https://doi.org/10.1002/imt2.184).)
- [Chen et al. (2024), ImageGP 2 for enhanced data visualization and reproducible analysis in biomedical research](https://doi.org/10.1002/imt2.5)



### Line plot

#### Official access link

<https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'Mw=='>

#### Core function description

Line plot is an ImageGP tool for visualizing how quantitative biological measurements change along an ordered or continuous variable. It is particularly suitable when the x-axis has an intrinsic sequence, such as time, developmental stage, treatment dose, genomic position, distance from a genomic landmark, sequencing depth, environmental gradient, or successive experimental measurements. By connecting observations in their specified order, the plot highlights temporal dynamics, spatial profiles, dose-dependent responses, accumulation patterns, turning points, and differences in trajectory among biological groups.

In transcriptomic studies, line plots can display expression trajectories of multiple genes across time points, developmental stages, tissues, treatments, or dose gradients. They are useful for identifying co-expressed genes, transient responses, sustained induction or repression, phase-specific expression, and treatment-dependent divergence. In metagenomic and microbiome analyses, line plots are commonly used to draw rarefaction curves showing how observed taxa, OTUs, ASVs, genes, or functional categories accumulate with increasing sequencing depth. They can also illustrate longitudinal changes in taxonomic abundance, alpha diversity, pathway abundance, or microbial community functions.

In epigenomic analyses, line plots can summarize histone modification, DNA methylation, chromatin accessibility, nucleosome occupancy, or transcription-factor binding signals along transcription start sites, gene bodies, enhancers, peaks, or other normalized genomic regions. Similar plots are widely used for ChIP-seq, ATAC-seq, CUT&Tag, CUT&RUN, bisulfite sequencing, and related assays. Other applications include protein or metabolite concentration profiles, enzyme-reaction kinetics, growth curves, physiological responses, fluorescence measurements, pharmacological dose–response experiments, model-training curves, and technical quality-control metrics.

A line plot primarily provides descriptive visualization. It does not by itself establish statistical significance, causality, or biological reproducibility. The x-axis order must therefore reflect a meaningful biological or experimental sequence. Connecting unrelated categories with lines can imply continuity that is not present in the study design.

#### Statistical model or algorithmic principle

A line plot represents a sequence of paired observations:


$$
(x_1,y_1),(x_2,y_2),\ldots,(x_n,y_n)  
$$
where ($x_i$) is an ordered or continuous biological variable and ($y_i$) is the corresponding quantitative measurement. After sorting observations according to the specified x-axis order, adjacent points are connected by line segments. For two neighboring observations ($(x_i,y_i)$) and ($(x_{i+1},y_{i+1})$), the displayed segment is based on linear interpolation:


$$
y(x)=y_i+\frac{y_{i+1}-y_i}{x_{i+1}-x_i}(x-x_i),  
\qquad x_i\leq x\leq x_{i+1}  
$$
The connecting line is a graphical device and does not necessarily imply that the underlying biological process changes linearly between observed points. When several genes, samples, treatments, taxa, or experimental groups are included, the data are partitioned by the selected grouping variable and a separate trajectory is drawn for each group.

If smoothing is enabled, the workflow estimates an underlying trend rather than simply connecting adjacent observations. Depending on the selected method, the fitted relationship may be represented as:


$$
y_i=f(x_i)+\varepsilon_i  
$$
where ($f(x)$) is estimated using a linear model, generalized linear model, generalized additive model, locally weighted regression, robust regression, or an automatically selected smoothing procedure. The residual term ($\varepsilon_i$) represents variation not explained by the fitted trend.

Different smoothing methods encode different assumptions. A linear model estimates a straight-line relationship; a generalized linear model supports non-Gaussian response distributions when appropriately configured; a generalized additive model captures nonlinear trends using smooth basis functions; LOESS estimates a flexible local trend; and robust linear regression reduces the influence of extreme observations. Smoothing should be used to reveal broad patterns rather than to replace the observed measurements. The unsmoothed data points should be retained whenever sample size permits.

For log-transformed measurements, the workflow applies a transformation such as:


$$
y'=\log_2(y+c)
$$
or


$$
y'=\log_{10}(y+c)
$$
where ($c$) is a user-defined pseudocount added before transformation. The pseudocount is necessary when the data contain zeros, but its value can influence low-abundance measurements and should be selected consistently across groups.

#### Demo data, acceptable input formats, biological objectives, parameters, and outputs

Use this workflow when the biological objective is to visualize quantitative changes across an ordered biological, experimental, spatial, or technical variable. The input should contain numeric measurements together with variables defining the x-axis order and, where applicable, the genes, taxa, samples, conditions, or other groups represented by separate lines.

Typical applications include:

- comparing gene-expression trajectories across time points, developmental stages, tissues, treatments, or doses;
- visualizing longitudinal changes in microbial abundance, diversity, or functional profiles;
- evaluating whether sequencing depth is sufficient using rarefaction curves;
- summarizing epigenetic or chromatin-assay signals around transcription start sites, gene bodies, peaks, or regulatory regions;
- comparing transcription-factor binding, chromatin accessibility, methylation, or histone-modification profiles;
- displaying enzyme kinetics, growth curves, dose–response measurements, physiological trajectories, or other repeated experimental observations;
- comparing trajectories generated by different biological groups, analytical methods, or experimental conditions.

Input identifiers and group labels should be consistent throughout the table. Values assigned to the x-axis should either be numeric or have an explicitly defined biological order. For repeated measurements, each sample, subject, or experimental unit should be represented consistently so that independent trajectories are not incorrectly connected.

Accepted input formats include:

- **XLSX** — An Excel workbook containing a structured biological measurement table. The relevant worksheet should include column headers for the x-axis variable, y-axis measurement, and optional grouping or color variables.
    
- **TXT/TSV** — A tab-delimited text file containing quantitative biological measurements in long or otherwise compatible tabular format.
    
System demonstration datasets are provided below.

**Demo 1: Expression trajectories of multiple genes across biological conditions or time points**

Displays changes in gene expression across an ordered series of conditions, developmental stages, treatments, doses, or sampling times. Separate lines can represent different genes or experimental groups, allowing comparison of transient, sustained, delayed, or condition-specific expression responses.

- [Download `system_file/line/text_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/line/text_Demo1.txt)

**Demo 2: Epigenomic signal profiles across transcription start sites and gene-body regions**

Visualizes normalized epigenetic signals, such as histone modification, DNA methylation, chromatin accessibility, or nucleosome occupancy, across genomic regions aligned to a common reference structure. The x-axis may represent upstream regions, transcription start sites, scaled gene bodies, transcription end sites, or downstream regions.

- [Download `system_file/line/text_Demo2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/line/text_Demo2.txt)

**Demo 3: Rarefaction curves for sequencing-depth assessment**

Displays the accumulation of observed taxa, OTUs, ASVs, genes, or functional categories as sequencing depth increases. Curves approaching a plateau suggest that additional sequencing is likely to recover relatively few new features, whereas continuously rising curves indicate incomplete sampling.

- [Download `system_file/line/rare.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/line/rare.txt)

**Demo 4: Transcription-factor binding or regulatory-signal profiles**

Displays transcription-factor binding intensity or other regulatory signals across genomic positions, motif-centered regions, peaks, promoters, enhancers, or experimental conditions. Multiple lines can be used to compare factors, treatments, cell types, or genomic feature classes.

- [Download `system_file/line/text_Demo4.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/line/text_Demo4.txt)

The primary output is a publication-ready line plot showing the observed trajectories and, where selected, fitted smooth trends. Additional outputs may include transformed data, ordered plotting tables, smoothing-model results, summary statistics, and a reproducible plotting script.

#### Key biological parameters

- **X-axis variable** — Selects the ordered or continuous variable along which biological measurements are displayed. Typical choices include time point, developmental stage, treatment dose, sequencing depth, genomic position, distance from a transcription start site, gene-body bin, environmental gradient, or experimental cycle. The selected variable should have a meaningful order because adjacent observations will be connected.
    
- **X-axis variable order** — Defines the display and connection order of x-axis categories when the x-axis variable is categorical. This is important for developmental stages, treatment sequences, tissue series, or other biologically ordered categories that may not be arranged correctly by default alphabetical sorting. An incorrect order can produce misleading trajectories.
    
- **Y-axis variable** — Selects the quantitative biological measurement displayed on the y-axis. Examples include normalized gene expression, transcript abundance, taxon abundance, alpha-diversity value, epigenetic signal intensity, methylation proportion, chromatin accessibility, transcription-factor binding strength, protein abundance, metabolite concentration, enzyme activity, growth measurement, or another numerical response.
    
- **Legend variable** — Defines the variable used to separate observations into distinct line groups and label them in the legend. It may represent genes, taxa, samples, treatments, time-series subjects, cell types, tissues, experimental groups, analytical methods, or other biological categories. Observations sharing the same legend value are generally connected as one trajectory.
    
- **Legend variable order** — Specifies the order in which line groups appear in the legend. This parameter affects visual organization but does not alter the measurements or fitted trajectories. A biologically meaningful order can improve interpretation, particularly for developmental stages, dose groups, taxonomic ranks, or treatment series.
    
- **Color variable** — Maps a biological or experimental variable to line and point colors. It can be used to distinguish treatments, tissues, cell types, taxa, genes, experimental batches, methods, or other groups. The color variable may coincide with the legend variable or provide an additional visual classification.
    
- **Color variable order** — Defines the order in which categories of the color variable are assigned and displayed. This setting is useful for maintaining consistent color assignments across related figures and for arranging categories according to biological relevance rather than default alphabetical order.
    
- **Y-axis value transform** — Determines whether the quantitative y-axis measurements are displayed on their original scale or transformed before plotting. Available choices include `Raw`, `Log2`, and `Log10`. Log transformation can compress large values, reduce right skew, and improve visualization of measurements spanning several orders of magnitude. It changes the visual and numerical scale but does not correct normalization, batch effects, or inappropriate experimental design.
    
- **A value to add before log transform** — Specifies the pseudocount (c) added to each y-axis value before applying a logarithmic transformation. This prevents undefined values when zeros are present. For example, setting the value to `1` produces (\log_2(y+1)) or (\log_{10}(y+1)). The pseudocount should be selected according to the measurement scale because an excessively large value can distort differences among low-abundance observations. Default: `0`.
    
- **Smooth line** — Determines whether a fitted trend is added to the observed data and specifies the smoothing or regression method. Available choices include `No smooth`, `Auto`, `Lm`, `Glm`, `Gam`, `Loess`, and `Rlm`. `No smooth` connects or displays the observed measurements without model fitting. `Lm` fits a linear trend, `Glm` fits a generalized linear model, `Gam` estimates a flexible nonlinear trend, `Loess` performs local smoothing, and `Rlm` fits a robust linear model with reduced sensitivity to outliers. The selected method should match the expected biological relationship, response distribution, number of observations, and intended interpretation.


#### Complete analysis workflow

1. The workflow reads the biological measurement table and validates the selected x-axis, y-axis, grouping, legend, and color variables.
2. It removes or reports invalid, missing, nonnumeric, or incompatible values and checks whether the selected x-axis can be ordered appropriately.
3. It arranges observations according to the user-defined x-axis and group orders.
4. It applies the selected y-axis transformation, including the specified pseudocount where required.
5. It partitions observations by the legend or grouping variable so that each biological feature, sample, treatment, or condition is represented by the correct trajectory.
6. It plots the observed values and connects adjacent observations according to the ordered x-axis.
7. When smoothing is enabled, it fits the selected statistical model independently for the relevant groups and adds the estimated trend to the figure.
8. It applies the selected colors, legend labels, axis labels, and display settings.
9. It exports the publication-ready figure, processed plotting data, applicable model or summary results, and the reproducible analysis script.

#### Interpretation guidance

The direction and slope of a line indicate how rapidly a measurement changes along the x-axis, while peaks, valleys, plateaus, and inflection points may reveal transient responses, saturation, delayed regulation, or stage-specific biological events. Parallel trajectories may indicate similar responses across groups, whereas diverging or crossing lines may suggest condition-dependent effects or interactions.

For rarefaction analysis, curve height reflects the number of detected features, while the curve shape indicates the rate at which new features are recovered with additional sequencing. Comparisons should be made at equivalent sequencing depths because samples with deeper sequencing can otherwise appear artificially richer.

For genomic profile plots, the line commonly represents an average or aggregated signal across many genomic regions rather than a direct observation from a single locus. Peaks in an average profile should therefore be interpreted together with sample variability, locus-level heterogeneity, normalization procedures, and appropriate controls.

Smoothing can clarify broad trends but may obscure sharp biological transitions, local peaks, or between-sample variation. The fitted curve should not be interpreted as additional experimental evidence, particularly when the number of observations is small. Whenever possible, display the observed data points together with the fitted trend and report uncertainty intervals or replicate-level variability separately.

#### Required R packages and versions

| Package       |                Version |
| ------------- | ---------------------: |
| `ggplot2`     |                `4.0.3` |
| `htmlwidgets` |                `1.6.4` |
| `ImageGP`     |                `0.2.1` |
| `plotly`      | `4.11.0` |
| `reshape2`    |                `1.4.5` |

#### Original peer-reviewed paper(s)

- [Chen et al. (2024), ImageGP 2 for enhanced data visualization and reproducible analysis in biomedical research](https://doi.org/10.1002/imt2.5)



### Pretty heatmap

#### Official access link

<https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'Ng=='>

#### Core function description

Pretty heatmap is an ImageGP tool for visualizing patterns within a quantitative data matrix. A heatmap converts each numerical value into a colored cell, allowing large numbers of biological features and samples to be displayed simultaneously. As long as the input can be organized as a numeric matrix, with rows and columns representing biological entities, samples, conditions, genomic regions, or experimental measurements, it can generally be visualized as a heatmap.

The tool is widely applicable to omics and experimental data. In transcriptomics and single-cell studies, rows may represent genes or marker genes and columns may represent samples, cell types, clusters, treatments, tissues, or time points. The heatmap can reveal co-expressed gene modules, treatment-responsive genes, cell-type-specific markers, and similarities among samples. In metagenomics and microbiome studies, it can display the abundances of taxa, OTUs, ASVs, functional pathways, resistance genes, or metabolic modules across samples or environments. In proteomics and metabolomics, it can present protein intensities, phosphorylation levels, metabolite concentrations, or pathway scores. In epigenomics, it can visualize DNA methylation, chromatin accessibility, histone modification, transcription-factor binding, or other signals across genomic regions and samples.

Pretty heatmap supports independent hierarchical clustering of rows and columns. Row clustering groups features with similar quantitative profiles, whereas column clustering groups samples or conditions with similar global patterns. Users can also generate row- or column-correlation heatmaps, add row and column annotations, customize annotation colors, reorder clustering branches, and divide dendrograms into discrete clusters.

For high-dimensional datasets, the workflow can rank rows according to variability statistics such as median absolute deviation or variance and retain only the most variable features. This is useful because genes or taxa with little variation across samples contribute limited information to sample separation and may reduce figure readability. After hierarchical clustering, the dendrogram can be cut into a user-defined number of clusters, enabling identification of co-expression modules, co-abundance groups, sample subtypes, or coordinated experimental-response patterns.

The heatmap is primarily an exploratory and descriptive visualization. Visual clusters or color differences do not by themselves demonstrate statistical significance, biological mechanism, or reproducibility. Interpretation should account for normalization, transformation, scaling, sample size, batch effects, annotation quality, and the distance and clustering methods used.

#### Statistical model or algorithmic principle

Let the input be a numeric matrix:



$$
X=  
\begin{bmatrix}  
x_{11} & x_{12} & \cdots & x_{1m}\\  
x_{21} & x_{22} & \cdots & x_{2m}\\  
\vdots & \vdots & \ddots & \vdots\\  
x_{n1} & x_{n2} & \cdots & x_{nm}  
\end{bmatrix}  
$$
where ($n$) is the number of rows and ($m$) is the number of columns. Depending on the application, rows may represent genes, proteins, metabolites, taxa, pathways, genomic regions, or experimental variables, while columns may represent samples, treatments, time points, tissues, cell types, or other conditions.

Each matrix value ($x_{ij}$) is mapped to a color according to a continuous color scale. Low and high values are represented by different colors, while intermediate values are represented by colors between the two extremes. The mapping may be applied to raw, transformed, scaled, or truncated values.

When a correlation plot is selected, the workflow calculates pairwise correlations between rows or columns. For example, the Pearson correlation between samples (j) and (k) is:


$$
r_{jk}=  
\frac{  
\sum_{i=1}^{n}(x_{ij}-\bar{x}_j)(x_{ik}-\bar{x}_k)  
}{  
\sqrt{\sum_{i=1}^{n}(x_{ij}-\bar{x}_j)^2}  
\sqrt{\sum_{i=1}^{n}(x_{ik}-\bar{x}_k)^2}  
}  
$$
The resulting correlation matrix is displayed as a heatmap. A column-correlation heatmap is commonly used to examine sample similarity, biological replicate consistency, potential batch effects, and unusual samples. A row-correlation heatmap can reveal groups of genes, taxa, proteins, or other features with coordinated profiles.

For hierarchical clustering, the workflow first calculates pairwise distances between rows or columns. The distance between two vectors may be based on Euclidean, Manhattan, correlation, Spearman, Canberra, binary, Minkowski, or other selected metrics. For correlation-based clustering, a commonly used dissimilarity is:
  

$$
d_{ij}=1-r_{ij}  
$$
where ($r_{ij}$) is the correlation between two rows or columns.

Agglomerative hierarchical clustering initially treats each row or column as a separate cluster. At each iteration, the two most similar clusters are merged according to the selected linkage method. Complete linkage uses the largest pairwise distance between members of two clusters, single linkage uses the smallest distance, average linkage uses the average pairwise distance, and Ward methods minimize the increase in within-cluster variation.

The final clustering structure is represented by a dendrogram. Cutting the dendrogram at a selected level, or specifying a target number of clusters, assigns rows or columns to discrete groups. These groups may correspond to co-expressed genes, co-abundant taxa, coordinated epigenetic regions, treatment-response modules, or sample subtypes. However, cluster assignments depend on data preprocessing, distance metric, linkage method, and the selected number of clusters.

For row filtering, a variability statistic is calculated for each row. For example, the median absolute deviation is:



$$
MAD_i=\operatorname{median}_{j}  
\left(  
|x_{ij}-\operatorname{median}_{j}(x_{ij})|  
\right)  
$$
Rows can then be ranked in decreasing order of MAD, variance, mean, or median, and the top-ranked features retained for plotting. MAD is relatively robust to extreme observations and is often suitable for selecting highly variable genes or taxa.

When row scaling is selected, each row is commonly standardized as:


$$
z_{ij}=\frac{x_{ij}-\bar{x}_i}{s_i}  
$$
where ($\bar{x}_i$) and ($s_i$) are the mean and standard deviation of row ($i$). Row scaling emphasizes relative differences across samples for each feature but removes differences in absolute magnitude among features.

#### Demo data, acceptable input formats, biological objectives, parameters, and outputs

Use this workflow when the biological objective is to visualize a quantitative matrix, examine coordinated patterns, compare samples or biological conditions, identify highly variable features, or discover feature and sample clusters.

Typical applications include:

- displaying gene-expression profiles across samples, treatments, tissues, time points, or cell types;
- identifying co-expressed genes and expression modules;
- visualizing microbial taxonomic, OTU, ASV, gene, or pathway abundance;
- comparing protein, phosphoprotein, or metabolite abundance across samples;
- presenting histone modification, DNA methylation, chromatin-accessibility, or transcription-factor-binding signals;
- evaluating sample similarity and biological replicate consistency through correlation heatmaps;
- detecting possible outliers, sample swaps, batch effects, or unexpected sample groupings;
- selecting and displaying the most variable genes, taxa, proteins, or metabolites;
- dividing clustered rows into co-expression or co-abundance groups;
- dividing clustered columns into sample subtypes or response groups;
- integrating categorical and quantitative annotations with molecular profiles.

The main input should be a numeric matrix. Rows and columns must have unique and stable identifiers. Missing, duplicated, nonnumeric, or infinite values should be handled before visualization. When separate annotation files are provided, their row or column names must match the identifiers in the primary matrix.

Accepted input formats include:

- **XLSX** — An Excel workbook containing a quantitative biological data matrix. The first row should normally contain column identifiers, and the first column should contain row identifiers.
- **TXT/TSV** — A tab-delimited text file containing a numeric matrix with row and column names.
- **Row annotation table** — An optional tab-delimited or spreadsheet table containing categorical or quantitative annotations for matrix rows.
- **Column annotation table** — An optional tab-delimited or spreadsheet table containing sample-level or condition-level annotations for matrix columns.

System demonstration datasets are provided below.

**Demo 1: Gene-expression heatmap without hierarchical clustering**

Displays a gene-expression matrix while preserving the original row and column order. This mode is useful when the order already has biological meaning, such as genes arranged by pathway, samples arranged by time point, or genomic regions arranged by position.

- [Download `system_file/pheatmap/text_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/pheatmap/text_Demo1.txt)

**Demo 2: Sample-correlation heatmap with row and column clustering**

Calculates pairwise correlations among samples and displays the resulting correlation matrix with hierarchical clustering. This analysis can be used to evaluate biological replicate consistency, identify sample subgroups, detect potential outliers, and examine whether samples cluster according to treatment, tissue, phenotype, or experimental batch.

- [Download `system_file/pheatmap/text_Demo2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/pheatmap/text_Demo2.txt)

**Demo 3: Gene-expression heatmap with row and column annotations and a customized value color scale**

Displays a quantitative gene-expression matrix together with feature-level and sample-level annotations. Row annotations may represent gene family, pathway, cluster, chromosome, or functional category, whereas column annotations may represent treatment, tissue, genotype, disease status, time point, or batch.

- [Download `system_file/pheatmap/text_Demo3.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/pheatmap/text_Demo3.txt)
- [Download `system_file/pheatmap/Row_Annotation_matrix_text_Demo3.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/pheatmap/Row_Annotation_matrix_text_Demo3.txt)
- [Download `system_file/pheatmap/Col_Annotation_matrix_text_Demo3.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/pheatmap/Col_Annotation_matrix_text_Demo3.txt)

**Demo 4: Gene-expression heatmap with customized annotation colors**

Demonstrates how to assign user-defined colors to categorical row and column annotations. Consistent annotation colors are useful for comparing multiple figures and clearly distinguishing treatments, tissues, cell types, gene clusters, taxonomic groups, or other biological categories.

- [Download `system_file/pheatmap/text_Demo4.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/pheatmap/text_Demo4.txt)
- [Download `system_file/pheatmap/Row_Annotation_matrix_text_Demo4.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/pheatmap/Row_Annotation_matrix_text_Demo4.txt)
- [Download `system_file/pheatmap/Col_Annotation_matrix_text_Demo4.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/pheatmap/Col_Annotation_matrix_text_Demo4.txt)

The primary output is a publication-ready heatmap. Depending on the selected options, additional outputs may include row and column dendrograms, correlation matrices, transformed or scaled matrices, selected top-variable features, row- and column-cluster assignments, annotation tables, and a reproducible plotting script.

#### Key biological parameters

- **A matrix containing values to be shown in heatmap cells** — Specifies the numeric matrix used to be shown in cells of the heatmap. Rows may represent genes, proteins, metabolites, taxa, pathways, genomic regions, or other biological features, and columns may represent samples, treatments, tissues, cell types, time points, or experimental conditions. Each cell must contain a quantitative value such as expression, abundance, intensity, proportion, score, or correlation coefficient.
    
- **Correlation plot** — Determines whether the input matrix is displayed directly or converted into a pairwise correlation matrix. `Row` calculates correlations among rows, whereas `Column` calculates correlations among columns. Column correlation is commonly used to assess sample similarity and replicate consistency, while row correlation can identify features with coordinated biological profiles. Default: `None`. Available choices include `None`, `Row`, and `Column`.
    
- **Hierarchical cluster** — Specifies whether hierarchical clustering is performed for rows, columns, both dimensions, or neither dimension. Row clustering groups biological features with similar profiles, while column clustering groups samples or conditions with similar global patterns. Default: `None`. Available choices include `None`, `Row`, `Column`, and `Column & Row`.
    
- **Cluster method** — Selects the linkage rule used to merge clusters during hierarchical clustering. `Complete` tends to produce compact and relatively separated clusters; `Single` may produce chain-like clusters; `Average` uses average between-cluster distances; `Ward.D` and `Ward.D2` aim to minimize within-cluster variation. The selected method may influence dendrogram topology and cluster membership. Default: `Complete`. Available choices include `Complete`, `Ward.D`, `Ward.D2`, `Single`, `Average`, `Mcquitty`, `Median`, and `Centroid`.
    
- **Row distance matrix method** — Specifies how dissimilarity between rows is calculated before row clustering. Correlation-based distances emphasize similarity in profile shape, whereas Euclidean and related distances are sensitive to absolute magnitude. `Pearson` is often suitable for identifying features with similar trends, while `Spearman` is more robust to monotonic but nonlinear relationships. Default: `Pearson`. Available choices include `Pearson`, `Euclidean`, `Manhattan`, `Maximum`, `Canberra`, `Binary`, `Minkowski`, and `Spearman`.
    
- **Column distance matrix method** — Specifies how dissimilarity between columns is calculated before sample or condition clustering. Correlation-based distances are commonly used to compare overall sample profiles, whereas Euclidean or Manhattan distances may be appropriate after suitable normalization and scaling. Default: `Pearson`. Available choices include `Pearson`, `Euclidean`, `Manhattan`, `Maximum`, `Canberra`, `Binary`, `Minkowski`, and `Spearman`.
    
- **Cut tree (rows)** — Defines the number of row clusters obtained by cutting the row dendrogram. The resulting groups may represent co-expressed genes, co-abundant taxa, coordinated proteins, epigenetic modules, or other sets of features with similar patterns. The selected number should be interpreted as an exploratory partition rather than an automatically validated biological classification.
    
- **Row clustering cutree results as row annotations** — Determines whether row-cluster assignments are added as a row annotation alongside the heatmap. Enabling this option makes the boundaries and membership of gene, taxon, protein, or other feature clusters easier to inspect and export. Default: `FALSE`. Available choices include `False` and `True`.
    
- **Cut tree (columns)** — Defines the number of column clusters obtained by cutting the column dendrogram. These clusters may indicate sample subtypes, treatment-response groups, biological replicate groups, tissues, disease classes, or technical batches.
    
- **Column clustering cutree results as column annotations** — Determines whether column-cluster assignments are added as a column annotation. This option facilitates comparison between unsupervised sample clusters and known biological or experimental metadata. Default: `FALSE`. Available choices include `False` and `True`.
    
- **Column used for reorder row cluster branches** — Selects a row-annotation variable used to rotate or reorder branches within the row dendrogram. Reordering changes the visual arrangement of branches without changing the hierarchical relationships or cluster membership. This can place biologically related annotation groups closer together and improve figure interpretation.
    
- **Exclude order variable from row annotation** — Determines whether the row-annotation variable used for dendrogram reordering is excluded from the displayed row annotations. Default: `FALSE`. Available choices include `False` and `True`.
    
- **Column used for reorder column cluster branches** — Selects a column-annotation variable used to rotate or reorder branches within the column dendrogram. This may improve the visual correspondence between sample clustering and treatments, tissues, time points, or other sample attributes without altering the clustering result.
    
- **Exclude order variable from column annotation** — Determines whether the column-annotation variable used for dendrogram reordering is excluded from the displayed column annotations. Default: `FALSE`. Available choices include `False` and `True`.
    
- **Statistical value for ordering rows in decreasing mode** — Selects the row-level summary statistic used to rank features before plotting or filtering. `mad` and `var` prioritize highly variable features, which are often more informative for distinguishing samples or conditions. `mean` and `median` prioritize features with high overall values rather than high variability. Default: `mad`. Available choices include `mad (Median Absolute Deviation)`, `var (Variance)`, `median`, and `mean`.
    
- **Log transform** — Determines whether matrix values are displayed on their original scale or transformed using a base-2 or base-10 logarithm. Log transformation can compress highly skewed values, reduce the visual dominance of extremely abundant features, and improve representation of measurements spanning several orders of magnitude. It does not replace normalization or batch correction. Default: `Raw`. Available choices include `Raw`, `Log2`, and `Log10`.
    
- **A value to add before log transform** — Specifies the pseudocount added to each matrix value before logarithmic transformation. For example, a value of `1` produces (\log_2(x+1)) or (\log_{10}(x+1)). This is required when zeros are present. The pseudocount should be appropriate for the measurement scale because it can strongly influence low-abundance values.
    
- **Scale data** — Determines whether values are standardized by row or column before color mapping and clustering. `Row` scaling emphasizes relative changes of each feature across samples and is commonly used for gene-expression heatmaps. `Column` scaling emphasizes relative differences among features within each sample. Scaling facilitates pattern comparison but removes information about absolute abundance differences. Default: `None`. Available choices include `None`, `Row`, and `Column`.
    
- **Allowed minimum value** — Sets the lower boundary of the values used for heatmap color mapping. Values below this threshold are truncated to the minimum. This can reduce the visual influence of extreme negative values or highly negative standardized scores without removing the underlying rows or columns.
    
- **Allowed maximum value** — Sets the upper boundary of the values used for heatmap color mapping. Values above this threshold are truncated to the maximum. This is useful for preventing a small number of extreme values from compressing the color differences among most observations.
    
- **Annotation color** — Defines the colors assigned to categorical or continuous row and column annotations. Annotation colors can represent treatment, tissue, phenotype, cell type, batch, gene family, pathway, taxonomic group, feature cluster, or other biological attributes. This setting changes figure appearance but does not affect matrix values or clustering calculations.
    

#### Complete analysis workflow

1. The workflow reads the quantitative matrix and verifies that row identifiers, column identifiers, and matrix values are valid and uniquely defined.
2. It reads optional row and column annotation files and matches annotations to the corresponding matrix identifiers.
3. When selected, it converts the original matrix into a row- or column-correlation matrix.
4. It applies the specified logarithmic transformation and pseudocount.
5. It scales values by row or column when requested.
6. It calculates row-level statistics such as MAD, variance, median, or mean and ranks or filters features accordingly.
7. It truncates displayed values according to the selected minimum and maximum color-scale boundaries.
8. It calculates row and column distance matrices using the selected methods.
9. It performs hierarchical clustering using the selected linkage algorithm.
10. It reorders dendrogram branches according to optional annotation variables without changing the underlying hierarchical structure.
11. It cuts row or column dendrograms into the requested number of clusters and optionally adds cluster assignments as annotations.
12. It maps the processed numerical values to the selected heatmap color scale and adds row annotations, column annotations, dendrograms, labels, and legends.
13. It exports the publication-ready heatmap, processed matrix, correlation matrix where applicable, selected feature list, cluster assignments, annotation results, and reproducible analysis script.

#### Interpretation guidance

Heatmap colors represent relative or absolute numerical values according to the selected preprocessing and color scale. Therefore, the same color does not have a universal biological meaning. Users should confirm whether the displayed values are raw, log-transformed, standardized, normalized, or correlation-based before interpreting the figure.

Rows grouped together by hierarchical clustering have similar profiles under the selected distance and linkage methods. They may represent co-regulated genes, co-abundant microorganisms, coordinated proteins, or shared epigenetic patterns, but clustering alone does not establish direct regulatory or functional relationships.

Columns grouped together may indicate similar molecular profiles among samples or experimental conditions. Expected clustering of biological replicates supports data consistency, whereas unexpected clustering may reflect biological heterogeneity, batch effects, sample mislabeling, insufficient normalization, or outlier samples.

Row scaling is useful for comparing the pattern of each feature across samples, but it can make low-abundance and high-abundance features appear visually equivalent. For this reason, a strongly colored standardized value does not necessarily correspond to high absolute expression or abundance.

Selecting top-variable features improves readability and often strengthens separation among samples, but it is a data-driven filtering step. The resulting heatmap should not be interpreted as a complete representation of all measured features. The ranking statistic, number of retained rows, transformation, and filtering criteria should be reported.

Correlation heatmaps summarize similarity rather than absolute biological activity. High sample correlation indicates similar global profiles but does not imply that every individual gene, taxon, or protein is concordant. Conversely, lower correlation may reflect genuine biological differences, technical variation, batch effects, or differences in sequencing depth and preprocessing.
#### Required R packages and versions

| Package        |  Version | 
| -------------- | -------: | 
| `dplyr`        |  `1.2.1` | 
| `ImageGP`      |  `0.2.1` | 
| `pheatmap`     | `1.0.13` | 
| `RColorBrewer` |  `1.1-3` | 
| `stringr`      |  `1.6.0` | 
| `vegan`        |  `2.7-5` | 

#### Original peer-reviewed paper(s)

- [Chen et al. (2024), ImageGP 2 for enhanced data visualization and reproducible analysis in biomedical research](https://doi.org/10.1002/imt2.5)




### Volcano plot

#### Official access link

<https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'Nw=='>

#### Core function description

Volcano plot is an ImageGP tool for visualizing differential-analysis results by displaying statistical significance and effect size simultaneously. Each point represents one biological feature, such as a gene, transcript, protein, metabolite, miRNA, microbial taxon, OTU, ASV, pathway, or other measured entity. The horizontal axis usually represents the magnitude and direction of change, commonly as log2 fold change, while the vertical axis represents statistical significance, commonly as ($-\log_{10}(p)$) or ($-\log_{10}(\mathrm{adjusted}\ p)$).

This combined representation enables rapid identification of features showing both large biological changes and strong statistical support. Features located toward the upper-right region usually represent significantly increased or enriched features, whereas those toward the upper-left region usually represent significantly decreased or depleted features. Features near the center generally show small effect sizes, weak statistical evidence, or both.

Volcano plots are widely used across omics studies. In transcriptomics, they display differentially expressed genes or transcripts between treatments, tissues, genotypes, disease states, developmental stages, or other experimental groups. In proteomics and phosphoproteomics, they summarize differential protein abundance or phosphorylation changes. In metabolomics and lipidomics, they highlight metabolites or lipids with altered concentrations. In small-RNA studies, they can display differentially expressed miRNAs, siRNAs, or other regulatory RNAs. In metagenomics and microbiome studies, volcano plots can present differentially abundant species, genera, OTUs, ASVs, microbial genes, functional pathways, or resistance determinants.

The workflow supports two principal modes of analysis. First, users may provide a differential-analysis table in which each feature has already been classified as increased, decreased, or unchanged. In this mode, the existing status variable is used directly for coloring and grouping. Second, users may provide fold-change and significance values without predefined status labels. The workflow then classifies features dynamically according to user-defined p-value or adjusted p-value and log2 fold-change thresholds.

Users can display vertical and horizontal threshold lines, customize colors for differential-status categories, reverse plot orientation, limit the displayed y-axis range, and label selected features of biological interest. Feature labeling is useful for highlighting known regulators, biomarkers, pathway members, candidate genes, key microorganisms, or experimentally validated targets, regardless of whether they are among the most statistically significant points.

A Volcano plot is a visualization and prioritization tool rather than an independent differential-analysis method. It does not calculate valid p-values or fold changes from raw omics measurements unless these statistics have already been generated by an appropriate upstream model. Biological interpretation should therefore consider the statistical method, normalization procedure, replicate structure, multiple-testing correction, effect direction, detection limits, and independent validation.

#### Statistical model or algorithmic principle

For each biological feature ($i$), the differential-analysis input typically contains an effect-size estimate and a statistical-significance value:



$$
FC_i=\frac{\bar{x}_{i,\mathrm{group\ 1}}}{\bar{x}_{i,\mathrm{group\ 2}}}  
$$
or, more commonly:



$$
L_i=\log_2(FC_i)  
$$
where ($L_i$) is the log2 fold change. Positive values indicate higher abundance or expression in the numerator group, whereas negative values indicate lower abundance or expression relative to the reference group. The interpretation of direction depends on the contrast definition used in the upstream analysis.

The vertical coordinate is usually calculated as:



$$
S_i=-\log_{10}(p_i)  
$$
or:

  

$$
S_i=-\log_{10}(q_i)  
$$
where ($p_i$) is the nominal p-value and ($q_i$) is a multiple-testing-adjusted p-value, false discovery rate, or equivalent significance measure. Smaller significance values therefore appear higher in the plot.

When user-defined classification is enabled, feature ($i$) may be categorized according to an effect-size threshold ($c$) and a significance threshold ($\alpha$):



$$
\mathrm{Status}_i=  
\begin{cases}  
\mathrm{Upregulated}, & L_i\geq c\ \text{and}\ p_i\leq\alpha\\  
\mathrm{Downregulated}, & L_i\leq-c\ \text{and}\ p_i\leq\alpha\\  
\mathrm{Not\ significant}, & \text{otherwise}  
\end{cases}  
$$
For example, with thresholds ($p\leq0.05$) and ($|\log_2FC|\geq1$), features showing at least a twofold increase or decrease and meeting the significance criterion are marked as differential.

The workflow may also use a predefined status column supplied by the user. In that case, no threshold-based reclassification is required, and point colors are assigned according to the existing categories. This mode is appropriate when differential features have already been identified using more complex criteria, such as adjusted p-value, posterior probability, prevalence, minimum abundance, independent hypothesis weighting, or method-specific classifications.

Vertical reference lines commonly represent effect-size thresholds:



$$
x=-c,\quad x=c  
$$
while the horizontal significance line is commonly placed at:


$$
y=-\log_{10}(\alpha)  
$$
These lines provide visual guides only. They do not alter the original differential-analysis statistics unless the workflow is explicitly configured to classify features using the same thresholds.

Multiple-testing correction is particularly important in omics studies because thousands of features are often tested simultaneously. Where available, adjusted p-values should generally be preferred over nominal p-values for feature classification. However, the selected thresholds remain analytical and prioritization choices rather than universal biological boundaries.

#### Demo data, acceptable input formats, biological objectives, parameters, and outputs

Use this workflow when the biological objective is to visualize and prioritize differential features based on both effect size and statistical significance.

Typical applications include:

- displaying differentially expressed genes or transcripts from RNA-seq, microarray, or single-cell pseudobulk analysis;
- visualizing differential proteins, peptides, or phosphorylation sites;
- identifying differential metabolites, lipids, or other small molecules;
- displaying differential miRNAs or other regulatory RNAs;
- presenting differentially abundant microorganisms, taxa, OTUs, or ASVs;
- comparing differential microbial genes, pathways, enzymes, or resistance determinants;
- highlighting known biomarkers, pathway members, candidate genes, or experimentally validated features;
- applying user-defined significance and fold-change thresholds to classify differential features;
- comparing the number and magnitude of increased and decreased features;
- generating publication-ready summaries of differential-analysis results.

Each row of the input table should represent one biological feature. The table should contain a stable feature identifier, an effect-size column, and a statistical-significance column. It may optionally include a predefined differential-status column and additional annotations used for labeling or coloring.

The fold-change column should preferably contain log2-transformed fold changes. When raw fold-change ratios are supplied, users should confirm whether the workflow transforms them before plotting. Significance values must be positive and should normally fall between 0 and 1 before optional ($-\log_{10}$) transformation. Zero p-values produced by numerical rounding should be replaced with an appropriate minimum positive value before logarithmic transformation.

Accepted input formats include:

- **XLSX** — An Excel workbook containing a differential-analysis result table. The relevant worksheet should include feature identifiers, fold-change values, significance values, and optional status or annotation columns.
- **TXT/TSV** — A tab-delimited text file containing a differential-analysis table with one feature per row and clearly named columns.

System demonstration datasets are provided below.

**Demo 1: Volcano plot using previously classified differential features**

Displays a differential-analysis table in which genes or other biological features have already been categorized as increased, decreased, or unchanged. The supplied status variable is used directly to assign colors and construct the legend.

- [Download `system_file/volcano/volcano.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/volcano/volcano.txt)

**Demo 2: Threshold-based identification and labeling of differential genes**

Uses fold-change and significance values to classify genes dynamically according to user-defined thresholds. A separate feature list is supplied to label selected genes of biological interest on the plot. The same workflow can be applied to proteins, metabolites, miRNAs, microbial taxa, OTUs, ASVs, or other biological features.

- [Download `system_file/volcano/ehbio.simplier.DESeq2.trt._vs_.untrt.results.xls`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/volcano/ehbio.simplier.DESeq2.trt._vs_.untrt.results.xls)
- [Download `system_file/volcano/label_genes_Demo2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/volcano/label_genes_Demo2.txt)

**Demo 3: Volcano plot with a customized color palette**

Demonstrates how to assign user-defined colors to increased, decreased, unchanged, or other feature categories. Customized colors can be used to maintain visual consistency across figures or emphasize biologically important feature classes.

- [Download `system_file/volcano/volcano.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/volcano/volcano.txt)

The primary output is a publication-ready Volcano plot. Depending on the selected settings, additional outputs may include threshold-based differential-status assignments, labeled feature coordinates, filtered feature tables, counts of increased and decreased features, the transformed significance values, and a reproducible plotting script.

#### Key biological parameters

- **Fold change column** — Selects the input column containing the effect-size estimate for each biological feature. This is commonly a log2 fold change calculated by DESeq2, edgeR, limma, proteomics software, metabolomics software, or another differential-analysis method. Positive and negative values represent opposite directions of change according to the defined comparison. Users should verify the numerator, denominator, treatment, and reference groups before interpreting direction.
    
- **Statistical significance column** — Selects the column containing the statistical evidence for differential abundance or expression. Typical values include nominal p-values, adjusted p-values, false discovery rates, or method-specific significance measures. Adjusted p-values are generally preferable for high-dimensional omics analyses because they account for multiple testing.
    
- **Log10 transform significance value** — Determines whether the selected significance values are transformed to (-\log_{10}(p)) or (-\log_{10}(q)) for plotting. Select `Log10 transform` when the input contains untransformed p-values or adjusted p-values between 0 and 1. Select `No transform` when the input column already contains negative log10-transformed significance values. Default: `Log10 transform`. Available choices include `No transform` and `Log10 transform`.
    
- **Gene expression change status variable** — Selects an existing column that classifies features into categories such as `Upregulated`, `Downregulated`, and `Not significant`. Although the interface refers to gene expression, the variable can also describe differential proteins, metabolites, miRNAs, taxa, OTUs, ASVs, pathways, or other features. When this parameter is used, the supplied classifications can be displayed directly without recalculating status from thresholds.
    
- **Set the order of status variable** — Defines the display order of differential-status categories in the legend and color assignment. For example, users may specify `Downregulated`, `Not significant`, and `Upregulated`. This setting affects visual organization but does not change feature classification.
    
- **Differential-feature filtering threshold** — Specifies the statistical-significance and effect-size thresholds used to classify features when no predefined status column is supplied. A value such as `0.05,1` may indicate a significance threshold of (0.05) and an absolute log2 fold-change threshold of (1). Features satisfying both criteria are classified as increased or decreased according to the sign of their fold change. Default: `0.05,1`.
    
- **Coordinate flip** — Controls the orientation of the Volcano plot. In the standard vertical orientation, fold change is displayed on the x-axis and statistical significance on the y-axis. In the horizontal orientation, the axes are exchanged. Orientation affects only presentation and does not change feature classifications or statistics. Default: `FALSE`. Available choices include `Horizontal` and `Vertical`.
    
- **Vertical line positions** — Specifies the x-axis positions of vertical reference lines, typically corresponding to positive and negative log2 fold-change thresholds. For example, positions at `-1,1` indicate twofold decrease and increase thresholds. These lines provide visual guides and should normally match the effect-size threshold used for differential-feature classification.
    
- **Horizontal line positions** — Specifies the y-axis positions of horizontal reference lines. When the y-axis displays (-\log_{10}(p)), a p-value threshold of (0.05) corresponds to approximately (1.301). The reference line is visual unless it is also used by the classification procedure.
    
- **Limit Y-axis value** — Sets the maximum displayed y-axis value. Features with significance values above this limit may be plotted at the boundary. This option prevents extremely small p-values from compressing the main body of the plot. It changes display only and should not alter the original significance values. Default: `10`.
    
- **Feature label variable** — Selects the column containing feature names or identifiers to display on the plot. Labels may represent gene symbols, protein names, metabolite identifiers, miRNA names, taxonomic names, OTU or ASV identifiers, or pathway names.
    
- **Features to label** — Supplies a selected list of features whose names should be shown on the Volcano plot. This allows users to highlight known genes, biomarkers, pathway components, validated targets, specific microorganisms, or other features of interest. Features can be labeled regardless of whether they meet the current differential thresholds, provided that their identifiers match the input table.
    
- **Status or point colors** — Defines the colors assigned to differential-status categories. Users may customize colors for increased, decreased, unchanged, or other predefined groups. Color settings affect visualization only and do not alter statistical values or feature classifications.
    

#### Complete analysis workflow

1. The workflow reads the differential-analysis table and validates feature identifiers, effect-size values, significance values, status categories, and optional label information.
2. It selects the user-specified fold-change and statistical-significance columns.
3. If requested, it transforms the significance values to (-\log_{10}) scale.
4. It checks for missing, nonnumeric, infinite, negative, or zero significance values that may prevent valid plotting.
5. When a predefined status variable is supplied, it uses the existing categories to group and color features.
6. When no predefined status variable is supplied, it classifies features according to the selected significance and effect-size thresholds.
7. It maps fold-change values and transformed significance values to plot coordinates.
8. It draws optional vertical and horizontal threshold reference lines.
9. It applies the selected status order, color palette, coordinate orientation, and y-axis display limit.
10. It matches the requested feature-label list against the feature identifiers and places labels on the corresponding points.
11. It generates the publication-ready Volcano plot and legend.
12. It exports the figure, processed differential table, threshold-based feature classifications, labeled feature information, and reproducible plotting script.

#### Interpretation guidance

Features in the upper-left and upper-right regions combine relatively large effect sizes with strong statistical evidence and are commonly prioritized for downstream interpretation. However, the most statistically significant features are not necessarily the most biologically important, and features with moderate p-values may still be relevant when supported by pathway context, prior evidence, effect consistency, or experimental validation.

The direction of change depends entirely on how the upstream contrast was defined. A positive log2 fold change may mean higher abundance in treatment versus control, disease versus healthy, tissue A versus tissue B, or another numerator-versus-reference comparison. The contrast definition should therefore be reported with every Volcano plot.

Nominal p-values can produce many apparent differential features when thousands of hypotheses are tested. Adjusted p-values or false discovery rates are generally more appropriate for final prioritization. The significance column used in the figure should be stated explicitly.

Effect-size thresholds should reflect the biological system and measurement scale. A universal threshold such as ($|\log_2FC|\geq1$) may be too stringent for tightly regulated proteins or epigenetic measurements and too permissive for highly variable microbial abundances. Thresholds should therefore be treated as analysis-specific prioritization criteria.

For microbiome and metagenomic data, fold changes can be unstable when taxa are rare, zero-inflated, or detected in few samples. Differential taxa should be interpreted together with prevalence, absolute or relative abundance, compositional-data assumptions, and the statistical model used.

A y-axis limit improves readability but may visually place features with different extremely small p-values at the same upper boundary. 

Labels should be selected deliberately. Automatically labeling too many points can obscure the overall pattern, whereas labeling only the most significant features may overlook known regulators or biologically relevant candidates. A concise feature list based on biological hypotheses is generally more informative.

#### Required R packages and versions

| Package       |                Version |
| ------------- | ---------------------: |
| `ggplot2`     |                `4.0.3` |
| `ggrepel`     | `0.9.6` |
| `htmlwidgets` |                `1.6.4` |
| `ImageGP`     |                `0.2.1` |
| `plotly`      | `4.11.0` |

#### Original peer-reviewed paper(s)

- [Chen et al. (2024), ImageGP 2 for enhanced data visualization and reproducible analysis in biomedical research](https://doi.org/10.1002/imt2.5)



### VennDiagram plot

#### Official access link

<https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'OQ=='>

#### Core function description

Venn Diagram is an ImageGP workflow for visualizing shared and unique biological features across multiple lists, groups, samples, or experimental conditions. It can be applied to many types of biological entities, including genes, transcripts, proteins, metabolites, microbial taxa, species, pathways, miRNAs, sequence variants, amplicon sequence variants (ASVs), and operational taxonomic units (OTUs).

For example, the workflow can be used to identify genes shared among tissues, proteins uniquely detected under a treatment condition, metabolites common to several experimental groups, or microbial taxa specific to particular environments, hosts, sampling sites, or disease states. Each set represents a user-defined biological list, and the intersections show features present in two or more sets, whereas the non-overlapping regions show features specific to an individual set.

The workflow is most useful when feature identities and comparison groups have already been clearly defined and the objective is to summarize set membership. It provides an intuitive view of common and group-specific features, supporting exploratory comparison, candidate prioritization, quality assessment, and communication of overlap among biological datasets.

Users may select the column containing feature identifiers, choose which sets are displayed, and define the plotting order. The results include the number and identity of features in each set and intersection, allowing users to retrieve not only intersection counts but also the corresponding genes, proteins, metabolites, taxa, ASVs, OTUs, or other biological features.

A Venn diagram is a descriptive set-comparison method. It does not determine whether an observed overlap is statistically greater or smaller than expected by chance. Statistical significance of an intersection requires a separate analysis, such as a hypergeometric test, Fisher’s exact test, permutation test, or enrichment model with an explicitly defined background universe.

Venn diagrams are generally most readable for a small number of sets. When many groups are compared, the number of possible intersections increases rapidly and an UpSet plot or another matrix-based set visualization may provide a clearer representation.

Users should ensure that feature identifiers are consistent across sets. Differences in gene symbols, database accessions, taxonomic annotation levels, capitalization, version numbers, synonyms, or preprocessing criteria may create artificial set-specific features. The reference database, annotation version, filtering criteria, and identifier-conversion procedures should therefore be recorded and reported.

Check [Evenn](https://www.bic.ac.cn/EVenn/) for more comprehensive usages of Venn diagrams.

#### Statistical model or algorithmic principle

The workflow performs set operations on user-supplied biological feature lists.

For two sets, (A) and (B):

- ($A \cap B$) represents features shared by both sets.
- ($A \setminus B$) represents features specific to set (A).
- ($B \setminus A$) represents features specific to set (B).
- ($A \cup B$) represents all distinct features present in either set.

For three or more sets, the workflow calculates all relevant combinations of intersections and set-specific regions. Duplicate identifiers within the same set are typically treated as a single set member unless the workflow specifies otherwise.

The plotted regions summarize set membership and intersection size. Their visual geometry depends on the selected plotting method and should not automatically be interpreted as quantitatively proportional to the number of features. The exact counts and exported membership tables should be used for quantitative interpretation.

The workflow itself does not model abundance, expression level, effect size, statistical significance, phylogenetic relatedness, or functional similarity. A feature is classified only according to whether its identifier is present or absent in each selected set.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this workflow when the biological objective is to compare shared and unique biological features across lists, samples, groups, tissues, environments, treatments, developmental stages, disease states, analytical methods, or experimental conditions.

Typical applications include:

- Comparing shared and tissue-specific genes or transcripts.
- Identifying common and treatment-specific proteins.
- Comparing metabolites detected across tissues, treatments, or analytical platforms.
- Identifying core and group-specific microbial taxa.
- Comparing shared and unique ASVs or OTUs among environments, hosts, or sample groups.
- Comparing candidate genes, biomarkers, pathways, or differentially abundant features obtained from multiple analyses.
- Evaluating agreement among databases, annotation methods, prediction tools, or experimental platforms.

Input data should contain stable biological feature identifiers and clearly defined set or group labels. All lists should use compatible identifier systems and comparable preprocessing criteria.

Accepted input format:

- **TXT/TSV** — Tab-delimited text containing biological feature identifiers and the sets, groups, samples, or conditions in which they occur.

A system demonstration file is provided when available.

**Demo 1: Two-column matrix containing simulated feature sets**  
[Download system_file/venn/text_Demo1.txt](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/venn/text_Demo1.txt)

**Demo 2: Shared and group-specific taxonomic features or ASVs**  
[Download system_file/venn/venn_demo1.txt](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/venn/venn_demo1.txt)

The main outputs include:

- A Venn diagram showing shared and set-specific regions.
- A reproducible analysis script.
    

Key biological parameters:

- **Column containing all items** — Select the column containing the biological feature identifiers used for set comparison, such as gene IDs, protein accessions, metabolite names, taxonomic identifiers, ASV IDs, or OTU IDs.
    
- **Choose which sets to plot and their order** — Select the sets, groups, samples, or experimental conditions to include in the diagram and specify their display order.
    

Before analysis, users should confirm that:

- Each feature has a stable and non-empty identifier.
- Identifiers are formatted consistently across all sets.
- Duplicate entries within a set would only count once.
- Taxonomic features are compared at the same classification level.
- Gene or protein identifiers refer to compatible annotation versions.
- Feature-detection and filtering thresholds are comparable among groups.
- The biological meaning of “presence” is clearly defined.

#### Complete analysis workflow

1. **Read and validate the input table**  
    The workflow imports the tab-delimited file and checks the selected feature column, set labels, missing values, duplicated identifiers, and data structure.
    
2. **Standardize biological feature identifiers**  
    Feature identifiers are extracted for each selected set. Users should ensure that synonyms, capitalization, database versions, taxonomic levels, and identifier formats have been standardized before comparison.
    
3. **Select sets and define plotting order**  
    The user selects the groups, samples, lists, or experimental conditions to be included and determines their display order.
    
4. **Construct biological feature sets**  
    Each selected column or group is converted into a set of unique biological identifiers. Repeated occurrences of the same identifier within one set are consolidated for membership analysis.
    
5. **Calculate intersections and set-specific regions**  
    The workflow calculates the union, pairwise intersections, higher-order intersections, and features unique to each selected set.
    
6. **Generate the Venn diagram**  
    Shared and unique regions are displayed together with their feature counts. The figure provides an intuitive summary of the relationships among the selected biological sets.
    
7. **Export feature membership results**  
    The workflow outputs tables containing the identifiers assigned to each intersection and set-specific region, allowing users to retrieve the corresponding genes, proteins, metabolites, taxa, ASVs, OTUs, or other features.
    
8. **Interpret the biological overlap**  
    Shared features may represent conserved, core, reproducible, or commonly detected biological components. Set-specific features may represent condition-associated candidates, tissue-specific components, treatment responses, ecological differences, or technical detection differences.
    
9. **Perform downstream validation when required**  
    Important intersections or set-specific features should be evaluated using abundance or expression data, statistical testing, pathway enrichment, functional annotation, external datasets, or experimental validation.
    
10. **Export reproducible results**  
    The final outputs include the visualization, intersection counts, feature-membership tables, and the reproducible analysis script.
    

#### Interpretation notes

A shared feature is not necessarily biologically important, and a set-specific feature is not necessarily condition-specific. Apparent uniqueness may result from detection limits, sequencing depth, missing values, annotation differences, filtering thresholds, batch effects, or inconsistent identifiers.

For microbial data, the presence of an ASV, OTU, or taxon in a set depends on the abundance and prevalence thresholds used before constructing the feature lists. For transcriptomic, proteomic, and metabolomic data, overlap may similarly depend on detection thresholds, differential-analysis criteria, missing-value handling, and database annotation.

The Venn diagram should therefore be interpreted as a summary of the supplied feature lists rather than direct evidence of biological mechanism, differential regulation, functional conservation, or statistical enrichment.

#### Required R packages and versions

| Package       |                Version | 
| ------------- | ---------------------: | 
| `ImageGP`     |                `0.2.1` | 
| `VennDiagram` | `1.7.3` | 

#### Original peer-reviewed paper(s)

- [Yang et al. (2024), Visualizing set relationships: EVenn's comprehensive approach to Venn diagrams]([https://doi.org/10.1002/imt2.184](https://doi.org/10.1002/imt2.184).)
- [Chen et al. (2024), ImageGP 2 for enhanced data visualization and reproducible analysis in biomedical research](https://doi.org/10.1002/imt2.5)



### Enrichment plot

#### Official access link

[https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MTA='](https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MTA=')

#### Core function description

Enrichment plot is an ImageGP workflow for visualizing functional enrichment results obtained from selected or ranked biological features. It is commonly used to display Gene Ontology (GO), KEGG pathway, Reactome pathway, Disease Ontology, functional category, and other gene-set enrichment results derived from differentially expressed genes, differentially modified genes, proteins, metabolites, or other molecular features.

The input is typically a result table generated by an upstream enrichment analysis rather than the original expression matrix. Such results may be obtained using over-representation analysis, such as a hypergeometric test or Fisher’s exact test, or using ranked-list approaches, such as Gene Set Enrichment Analysis (GSEA). The enrichment plot converts these tabular results into an interpretable bubble plot, allowing users to compare enriched biological processes, molecular functions, cellular components, pathways, or functional categories.

For a single feature list, the x-axis commonly represents a quantitative enrichment measure such as GeneRatio, RichFactor, enrichment ratio, fold enrichment, or normalized enrichment score. The y-axis usually represents enriched terms or pathways. The size of each point commonly indicates the number of input genes or features assigned to the corresponding term, whereas point color represents enrichment significance, such as the P value, adjusted P value, false discovery rate, or its negative logarithmic transformation.

When enrichment results from multiple gene sets, experimental groups, tissues, treatments, contrasts, or molecular layers are displayed together, the x-axis may instead represent the different groups or feature sets. In this layout, each row represents an enriched term, and the bubbles summarize the enrichment strength, feature count, and statistical significance of that term in each group. This enables direct comparison of functional similarities and differences across conditions.

Users can flexibly assign table columns to the x-axis, y-axis, point color, point size, and point shape. Variables may be reordered or mathematically transformed to improve readability. The workflow is therefore compatible with enrichment tables generated by different software packages, provided that the relevant columns are clearly defined.

The enrichment plot is a visualization tool and does not itself perform GO, KEGG, or pathway enrichment unless enrichment statistics have already been calculated in the input table. Interpretation depends on the validity of the upstream feature selection, identifier mapping, reference gene universe, annotation database, statistical model, and multiple-testing correction.

#### Statistical model or algorithmic principle

Functional enrichment analysis evaluates whether predefined biological categories contain more selected features, or show stronger coordinated changes, than expected under an appropriate null model.

For over-representation analysis, the enrichment of a functional term is commonly evaluated using a hypergeometric test or Fisher’s exact test. For a given functional category, the analysis considers:

- the number of selected genes or features assigned to the category;
- the total number of selected genes or features;
- the number of background genes or features assigned to the category;
- the total number of genes or features in the reference background.

A typical hypergeometric probability is defined as:



$$
P(X \geq k) =
\sum_{i=k}^{\min(K,n)}  
\frac{\binom{K}{i}\binom{N-K}{n-i}}  
{\binom{N}{n}}  
$$
where:

- ($N$) is the number of features in the background universe;
- ($K$) is the number of background features assigned to the functional category;
- ($n$) is the number of selected features;
- ($k$) is the number of selected features assigned to the category.

Because many functional terms are tested simultaneously, raw P values should generally be corrected for multiple comparisons using methods such as the Benjamini–Hochberg false discovery rate procedure.

Common enrichment statistics include:

- **GeneRatio** — the proportion of selected genes assigned to a functional term, commonly calculated as ($k/n$);
- **RichFactor** — the proportion of genes in a functional term that are represented in the selected list, commonly calculated as ($k/K$);
- **Fold enrichment** — the observed proportion of selected genes in a term divided by the expected background proportion;
- **P value** — the probability of observing an equal or stronger enrichment under the null model;
- **Adjusted P value or FDR** — the significance value after correcting for multiple testing;
- **Enrichment score or normalized enrichment score** — statistics commonly reported by ranked-list methods such as GSEA.

For ranked-list enrichment methods, genes or other features are ordered according to a statistic such as log2 fold change, test statistic, correlation coefficient, or model score. An enrichment score is then calculated according to whether members of a predefined gene set are concentrated near the top or bottom of the ranked list.

The ImageGP enrichment plot visualizes statistics already present in the input table. It does not recalculate the enrichment model or verify the appropriateness of the background universe.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this workflow when the biological objective is to visualize and compare functional enrichment results generated from selected or ranked biological features.

Typical input features include:
- differentially expressed genes;
- differentially expressed transcripts;
- differentially abundant proteins;
- differentially modified genes or proteins;
- genes associated with differential DNA methylation;
- genes associated with differential histone modifications;
- differentially accessible chromatin regions mapped to genes;
- differential alternative-splicing genes;
- differentially abundant microbial functions;
- selected metabolites mapped to pathways;
- candidate genes, biomarkers, or module genes;
- ranked genes used in GSEA or related gene-set analyses.

Typical functional annotation systems include:

- Gene Ontology Biological Process;
- Gene Ontology Molecular Function;
- Gene Ontology Cellular Component;
- KEGG pathways;
- Reactome pathways;
- Disease Ontology;
- WikiPathways;
- transcription-factor target sets;
- phenotype ontologies;
- custom gene sets or functional categories.

The input should be an enrichment-result table in which each row represents a functional term, pathway, or group–term combination. The table should contain suitable columns for term names, enrichment measurements, feature counts, significance values, and, where applicable, group labels.

Accepted input formats:

- **XLSX** — An Excel workbook containing an enrichment-result table in a single worksheet.
- **TXT/TSV** — A tab-delimited text file containing functional terms, enrichment statistics, significance values, feature counts, and optional group information.
    

System demonstration files:

**Demo 1: Example enrichment-result table (generated by ClusterProfiler)**

[Download `system_file/enrichment/text_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/enrichment/text_Demo1.txt)

**Demo 2: GO enrichment-result table (generated by GOEAST)**

[Download `system_file/enrichment/goeast.enrich.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/enrichment/goeast.enrich.txt)

The main output is an enrichment bubble plot in which:

- the **x-axis** commonly represents GeneRatio, RichFactor, fold enrichment, enrichment score, normalized enrichment score, or experimental group;
- the **y-axis** represents enriched GO terms, KEGG pathways, or other functional categories;
- the **point size** commonly represents the number of selected genes or features assigned to each term;
- the **point color** commonly represents the P value, adjusted P value, FDR, or ($-\log_{10}$)-transformed significance;
- the **point shape**, when used, represents an additional grouping or annotation variable.

The workflow may also output the processed plotting table, transformed variables, figure coordinates, the enrichment bubble plot, and a reproducible plotting script.

#### Key biological and graphical parameters

- **X-axis variable** — Select the variable displayed on the x-axis. For a single enrichment result, this is commonly GeneRatio, RichFactor, fold enrichment, enrichment score, or normalized enrichment score. For comparisons involving multiple feature lists or experimental groups, the x-axis may represent the group, treatment, contrast, tissue, omics layer, or gene set.
    
- **X-axis variable order** — Specify the display order of x-axis categories. This is particularly useful when comparing multiple treatments, time points, tissues, gene clusters, or experimental contrasts.
    
- **Y-axis variable** — Select the column containing enriched term or pathway names, such as GO terms, KEGG pathways, Reactome pathways, disease terms, or custom functional categories.
    
- **Y-axis variable order** — Specify the display order of enriched terms. Terms may be ordered by significance, enrichment strength, feature count, biological hierarchy, or a user-defined order.
    
- **Color variable** — Select the variable mapped to point color. Common choices include P value, adjusted P value, FDR, ($-\log_{10}(P)$), ($-\log_{10}(\mathrm{FDR})$), enrichment score, or normalized enrichment score.
    
- **Neg log10 transform variable** — Select a significance variable, such as a P value or adjusted P value, to be transformed using ($-\log_{10}(x)$). This transformation converts smaller and more significant values into larger values, making enrichment significance easier to display and compare.
    
- **Variable for square-root transformation** — Select a numerical variable to be transformed using its square root. This is often useful for feature-count variables when a small number of highly populated terms would otherwise dominate the point-size scale.
    
- **Point size variable** — Select the variable mapped to bubble size. This commonly represents Count, gene number, feature number, core-enrichment gene count, or another measure of the number of selected features assigned to each term.
    
- **Shape variable** — Select an optional categorical variable mapped to point shape, such as ontology class, enrichment method, regulation direction, molecular layer, or experimental category.
    
- **Shape variable order** — Specify the order in which shape categories are assigned and displayed in the legend.
    
- **Scale size min** — Set the minimum displayed point size. This controls graphical appearance only and does not change the underlying feature counts or enrichment statistics.
    
- **Scale size max** — Set the maximum displayed point size. This prevents terms with very large counts from visually dominating the plot and improves comparison among the remaining terms.
    
- **Y-axis variable width** — Set the display width reserved for y-axis term labels. Increasing this value can improve readability when GO terms or pathway names are long. Default: `60`.
    

#### Complete analysis workflow

1. **Generate enrichment results using an appropriate upstream method**  
    Identify selected or ranked genes, proteins, modified genes, metabolites, or other features and perform GO, KEGG, pathway, or gene-set enrichment analysis using an appropriate statistical framework.
    
2. **Define the reference background**  
    For over-representation analysis, define a biologically appropriate background universe, such as all genes measured in the experiment, all genes passing quality control, or all genes that could have been selected. *Using the entire genome without considering the experimental detection space may introduce bias*.
    
3. **Map biological identifiers to functional annotations**  
    Convert input identifiers to the identifier system required by the selected annotation database. Record the organism, database name, annotation release, and mapping procedure. Unmapped or duplicated identifiers should be examined because they affect enrichment counts.
    
4. **Calculate enrichment statistics**  
    Apply a hypergeometric test, Fisher’s exact test, ranked-list enrichment method, or another suitable model. Calculate enrichment ratios, feature counts, P values, and adjusted P values as required.
    
5. **Prepare the enrichment-result table**  
    Arrange the results so that each row represents one functional term or one group–term combination. Include columns for term name, group, enrichment statistic, feature count, P value, adjusted P value, and any additional annotation variables required for plotting.
    
6. **Read and validate the input table**  
    The ImageGP workflow imports the XLSX or tab-delimited file and checks that the selected plotting variables exist and contain suitable numerical or categorical values.
    
7. **Assign visual variables**  
    Select the variables used for the x-axis, y-axis, point color, point size, and optional point shape.
    
8. **Transform variables when required**  
    Apply ($-\log_{10}$) transformation to significance values or square-root transformation to count variables when this improves visual interpretation.
    
9. **Define category order**  
    Arrange groups and enriched terms according to significance, enrichment strength, biological relevance, experimental design, or a user-defined order.
    
10. **Generate the enrichment bubble plot**  
    Plot each functional term or group–term combination as a point. The point position, size, color, and shape jointly summarize the enrichment result.
    
11. **Export the figure and reproducible results**  
    Save the enrichment plot, processed plotting data, and reproducible script for downstream interpretation, reporting, or publication.
    

#### Interpretation notes

A typical enrichment bubble plot should be interpreted according to its explicit variable mappings.

For a single gene list:

- terms located farther along the x-axis generally have a higher GeneRatio, RichFactor, fold enrichment, or enrichment score;
- larger bubbles indicate that more selected genes or features are assigned to the term;
- bubble color indicates statistical significance according to the selected color scale;
- each row represents a GO term, pathway, or functional category.

For multiple gene lists or groups:

- the x-axis represents different groups, contrasts, tissues, treatments, clusters, or gene sets;
- each row represents an enriched term;
- bubble size shows how many genes or features from each group are assigned to the term;
- bubble color shows the enrichment significance or strength in each group;
- missing bubbles may indicate that the term was not detected, did not pass the filtering threshold, or was absent from the supplied table.

The direction of a color scale depends on the selected variable. When raw P values or adjusted P values are mapped directly, smaller values indicate stronger significance. When ($-\log_{10}(P)$) or ($-\log_{10}(\mathrm{FDR})$) is used, larger values indicate stronger significance. The legend must therefore be checked before comparing colors.

A pathway with a very small P value is not necessarily the pathway with the largest biological effect. Significance is affected by the number of selected features, pathway size, annotation structure, sample size, and background definition. Similarly, a large bubble may reflect a broad pathway containing many genes rather than a highly specific biological process.

GO terms and pathways are not statistically or biologically independent. Closely related terms may share many of the same genes and appear repeatedly in the result. Redundant categories should be grouped, simplified, or interpreted together when appropriate.

For differential-expression or differential-modification analyses, enrichment establishes an association between the selected feature set and an annotated function. It does not prove that the pathway is activated, inhibited, causally regulated, or mechanistically responsible for the observed phenotype. Directional pathway interpretation requires additional information, such as gene-level effect direction, pathway topology, enrichment score sign, protein activity, metabolite changes, or experimental validation.



#### Required R packages and versions

| Package       |                Version |
| ------------- | ---------------------: |
| `htmlwidgets` |                `1.6.4` |
| `ImageGP`     |                `0.2.1` |
| `stringr`     |                `1.6.0` |

#### Original peer-reviewed paper(s)

- [Yu et al. (2012), clusterProfiler: an R package for comparing biological themes among gene clusters](https://doi.org/10.1089/omi.2011.0118)
- [Zheng et al. (2008), GOEAST: a web-based software toolkit for Gene Ontology enrichment analysis](http://nar.oxfordjournals.org/cgi/content/abstract/gkn276v1)
- [Chen et al. (2024), ImageGP 2 for enhanced data visualization and reproducible analysis in biomedical research](https://doi.org/10.1002/imt2.5)



### Upsetview plot

#### Official access link

<https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MTE='>

#### Core function description

UpSetView plot is an ImageGP tool for visualizing shared and unique biological features across multiple lists, groups, samples, or experimental conditions. It serves a similar purpose to Flower plots and Venn diagrams but is better suited to comparisons involving a larger number of sets.

The tool can be applied to many types of biological entities, including genes, transcripts, proteins, metabolites, microbial taxa, species, pathways, miRNAs, sequence variants, amplicon sequence variants (ASVs), and operational taxonomic units (OTUs). Typical applications include comparing genes detected across tissues, proteins identified by different analytical methods, metabolites shared among treatments, microbial taxa found in different environments, or candidate variants reported by multiple tools.

In contrast to a Venn diagram, which represents intersections using overlapping circles or ellipses, an UpSet plot represents each intersection as a combination of linked points in a matrix. This matrix-based design remains readable when many sets are included and avoids the geometric complexity and visual ambiguity of high-order Venn diagrams.

The plot usually contains three coordinated components:

- The **top bar plot** shows the size of each intersection, namely the number of biological features belonging to the set combination indicated by the point matrix below.
- The **bottom-left or left-side bar plot** shows the total size of each individual set.
- The **point matrix** identifies which sets contribute to each intersection. A single filled point indicates features unique to one set, whereas two or more vertically linked points indicate features shared by the corresponding sets.

For example, when comparing variant-calling tools, a single point represents variants detected exclusively by one tool, while several linked points represent variants jointly identified by multiple tools. The corresponding bar above reports the number of variants in that exact intersection.

The tool is most useful when feature identities and comparison groups have already been clearly defined and the objective is to summarize set membership across several biological lists. It supports exploratory comparison, method concordance assessment, identification of core or group-specific features, candidate prioritization, quality control, and communication of complex overlap patterns.

UpSetView is a descriptive set-comparison and visualization workflow. It does not determine whether an observed intersection is statistically larger or smaller than expected by chance. Statistical evaluation of overlap requires a separate model, such as a hypergeometric test, Fisher’s exact test, permutation analysis, or enrichment framework with a clearly defined background universe.

Users should ensure that identifiers are standardized across all sets. Differences in gene symbols, accession versions, taxonomic annotation levels, capitalization, synonyms, database releases, or filtering criteria may create artificial set-specific features.

#### Statistical model or algorithmic principle

The workflow converts each supplied biological feature list into a mathematical set and calculates the membership pattern of every distinct feature across the selected sets.

For sets ($A_1, A_2, \ldots, A_m$), each feature can be represented by a binary membership vector:



$$
(z_1,z_2,\ldots,z_m)  
$$
where:



$$
z_i =  
\begin{cases}  
1, & \text{if the feature is present in set } A_i \\  
0, & \text{if the feature is absent from set } A_i  
\end{cases}  
$$
Features sharing the same membership vector belong to the same exclusive intersection.

For example, for three sets (A), (B), and (C):

- ($(1,0,0)$) represents features unique to (A);
- ($(1,1,0)$) represents features shared by (A) and (B), but absent from (C);
- ($(1,1,1)$) represents features shared by all three sets.

The UpSet plot displays these exclusive intersections using a point matrix. Filled points mark the sets included in an intersection, and a vertical line connects the points when two or more sets are involved. The bar above each point combination shows the number of features with exactly that membership pattern.

The individual set size is calculated as the total number of distinct features present in each set, irrespective of their membership in other sets.

Duplicate identifiers within a single set are generally treated as one set member. The workflow models only feature presence or absence. It does not account for expression abundance, effect size, fold change, statistical significance, phylogenetic similarity, or functional relatedness.

Logarithmic display scales may be applied to intersection-size or set-size bars when counts span several orders of magnitude. Such transformations affect only the graphical scale and do not change the underlying intersection membership or counts.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this workflow when the biological objective is to compare shared and unique biological features across several lists, groups, samples, methods, tissues, environments, treatments, developmental stages, disease states, or experimental conditions.

Typical applications include:

- comparing shared and tissue-specific genes or transcripts;
- identifying proteins detected by one or several proteomic methods;
- comparing metabolites across tissues, treatments, or analytical platforms;
- identifying core and group-specific microbial taxa;
- comparing shared and unique ASVs or OTUs across environments or sample groups;
- comparing variants detected by different variant-calling tools;
- assessing agreement among gene-prediction, annotation, or biomarker-discovery methods;
- comparing differential genes, proteins, metabolites, or modified genes obtained from multiple contrasts;
- comparing pathway, phenotype, or functional-category lists;
- identifying features consistently detected across several studies or datasets.

The input data should contain stable biological feature identifiers and clearly defined set membership. All sets should use compatible identifier systems and comparable preprocessing criteria.

Accepted input formats:

- **XLSX** — An Excel workbook containing a biological feature table in a single worksheet.
- **TXT/TSV** — A tab-delimited text file containing biological feature identifiers and their corresponding sets, groups, samples, tools, or experimental conditions.

System demonstration files:

**Demo 1: Example UpSetView data table**

[Download `system_file/upsetview/upsetview.data`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/upsetview/upsetview.data)

**Demo 2: Example biological set-comparison table**

[Download `system_file/upsetview/upset.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/upsetview/upset.txt)

The main outputs include:

- an UpSet plot showing individual set sizes and exclusive intersection sizes;
- a reproducible analysis script.

#### Plot components and interpretation

An UpSetView plot usually contains the following components.

**Intersection-size bar plot**

The vertical bars at the top show the numbers of features in the corresponding intersections. Each bar is aligned with one column of the point matrix below.

A taller bar indicates that more genes, proteins, metabolites, taxa, variants, ASVs, OTUs, or other features belong to that exact set combination.

**Set-size bar plot**

The horizontal bars on the left show the total number of features in each individual set. These counts include all features present in a set, whether they are unique to that set or shared with other sets.

**Intersection matrix**

Each row corresponds to one set, and each column corresponds to one exclusive intersection.

- A single filled point indicates features present only in that set.
- Two or more filled points connected by a vertical line indicate features shared by those sets.
- Rows without filled points in a column indicate sets excluded from that intersection.

The connected points should be interpreted together with the bar directly above them. The points define the set combination, whereas the bar gives the number of features in that combination.

#### Key biological and graphical parameters

- **Keep empty intersections** — Determines whether intersections containing zero features are retained in the plot. When set to `False`, empty combinations are omitted, producing a more compact figure. When set to `True`, all possible set combinations may be displayed, including those with zero features. Default: `False`.
    
- **Decreasing/Increasing** — Controls the ordering of intersections according to their sizes. `Decreasing` places the largest intersections first, whereas `Increasing` places the smallest intersections first. Ordering by decreasing size is generally useful for identifying the dominant overlap patterns. Default: `Decreasing`.
    
- **Scale intersections** — Controls the display scale of the intersection-size bars. `Original` displays raw counts, whereas `Log2` and `Log10` apply logarithmic transformations to improve visualization when intersection sizes differ substantially. This setting changes only the graphical scale and does not alter the underlying counts. Default: `Original`.
    
- **Scale sets** — Controls the display scale of the individual set-size bars. `Original` displays raw set sizes, whereas `Log2` and `Log10` help visualize sets whose sizes span several orders of magnitude. This setting does not change set membership or the original feature counts. Default: `Original`.
    

#### Complete analysis workflow

1. **Read and validate the input table**  
    The workflow imports the XLSX or tab-delimited file and checks the feature identifiers, set labels, missing values, duplicated records, and overall table structure.
    
2. **Standardize biological identifiers**  
    Feature identifiers are extracted and assigned to their corresponding sets. Users should standardize gene IDs, protein accessions, metabolite names, taxonomic identifiers, ASV or OTU IDs, and variant representations before analysis.
    
3. **Construct individual feature sets**  
    Each group, sample, tool, treatment, or experimental condition is converted into a set of unique biological identifiers. Repeated identifiers within one set are consolidated.
    
4. **Calculate set sizes**  
    The workflow counts the total number of distinct features in each individual set. These values are displayed in the left-side set-size bar plot.
    
5. **Determine exclusive membership patterns**  
    For every distinct feature, the workflow records its presence or absence in each set and  assigns it to an exclusive intersection.
    
6. **Calculate intersection sizes**  
    Features with the same membership pattern are grouped, and the number of features in each exclusive intersection is calculated.
    
7. **Handle empty intersections**  
    According to the user setting, intersections containing no features are either retained or removed from the final visualization.
    
8. **Order intersections**  
    Intersection columns are arranged in increasing or decreasing order according to their feature counts.
    
9. **Apply display-scale transformations**  
    Raw, log2, or log10 scales are applied to the intersection-size and set-size bars when requested. The original counts remain unchanged.
    
10. **Generate the UpSetView plot**  
    The workflow draws the top intersection-size bars, the left-side set-size bars, and the  linked-point matrix showing the exact set combinations.
    
11. **Export reproducible results**  
    The final figure, processed table, intersection summaries, membership lists, and reproducible plotting script are exported for downstream interpretation and reporting.
    

#### Interpretation notes

The UpSet plot displays **exclusive intersections**. For example, an intersection linking sets (A) and (B), but not (C), usually represents features present in both (A) and (B) and absent from (C). It should not automatically be interpreted as all features shared by (A) and (B), because some features may also occur in (C) and belong to a different higher-order intersection.

A single-point intersection represents features unique to one set relative to all other displayed sets. However, apparent uniqueness may arise from sequencing depth, detection limits, missing values, filtering thresholds, database annotation, identifier inconsistencies, or differences in preprocessing.

For microbial data, the presence of a taxon, ASV, or OTU depends on the abundance and prevalence thresholds applied before constructing the sets. For transcriptomic, proteomic, metabolomic, and variant data, set membership similarly depends on detection thresholds, significance criteria, missing-value treatment, and identifier mapping.

Large intersections may indicate reproducible, conserved, core, or commonly detected biological features. Small or unique intersections may suggest group-specific candidates, condition-associated responses, method-specific detections, or technical discrepancies. These possibilities should be distinguished using quantitative data, statistical analysis, functional annotation, external validation, or follow-up experiments.

The UpSetView plot summarizes the supplied feature lists. It does not establish biological significance, functional importance, causal relationships, or mechanistic regulation.

#### Required R packages and versions

| Package    |                Version |
| ---------- | ---------------------: |
| `ImageGP`  |                `0.2.1` |
| `reshape2` |                `1.4.5` |
| `UpSetR`   | `1.4.0` |

#### Original peer-reviewed paper(s)

- [Lex et al. (2014), UpSet: visualization of intersecting sets](https://doi.org/10.1109/TVCG.2014.2346248)
- [Yang et al. (2024), Visualizing set relationships: EVenn's comprehensive approach to Venn diagrams]([https://doi.org/10.1002/imt2.184](https://doi.org/10.1002/imt2.184).)



### Scatter plot

#### Official access link

<https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MTI='>

#### Core function description

Scatter plot is a flexible ImageGP tool for visualizing quantitative, categorical, and multivariable biological data. It maps one observation to one graphical point and allows multiple biological variables to be represented simultaneously through x- and y-axis position, point color, size, shape, label, transparency, faceting, and fitted trend lines.

Because of this flexible visual grammar, scatter plots are used across nearly all types of biological and biomedical data, including transcriptomics, proteomics, metabolomics, microbiome studies, single-cell analysis, genetics, phenotyping, enzyme assays, dose-response experiments, clinical measurements, and other quantitative experiments.

In a conventional scatter plot, the x- and y-axes represent two numerical variables. Each point may represent a sample, gene, protein, metabolite, microbial taxon, cell, experimental replicate, patient, or measurement. The plot can reveal positive or negative associations, nonlinear patterns, group separation, heterogeneity, outliers, technical artifacts, and possible batch effects.

Scatter plots can also be used to display ordered experimental data in a form similar to a line plot. For example, the x-axis may represent time, concentration, developmental stage, environmental gradient, or another ordered variable, while the y-axis represents expression, abundance, activity, growth, fluorescence, or phenotype. Points preserve the original observations, and optional fitted lines summarize the overall trend without concealing the underlying data distribution.

When both axes are categorical, the workflow functions as a matrix-style dot plot or bubble plot. This format is conceptually similar to a heatmap but can encode two quantitative variables at the same matrix position. In single-cell transcriptomics, for example, the x-axis may represent marker genes, the y-axis may represent cell clusters or cell types, point color may represent average or scaled gene expression, and point size may represent the percentage of cells in the cluster expressing the gene. This provides a compact summary of both expression intensity and expression prevalence.

The same matrix-style representation can be applied beyond single-cell data. It can compare genes across tissues, pathways across experimental groups, microbial taxa across environments, metabolites across treatments, or proteins across subcellular compartments. Color and size can be assigned to any appropriate numerical variables, such as abundance, fold change, detection frequency, feature count, significance, correlation, or enrichment score.

Several widely used biological plots are specialized forms of scatter plots. A volcano plot maps log2 fold change to the x-axis and statistical significance to the y-axis. An enrichment bubble plot maps functional terms and enrichment statistics to point position, while point size and color represent feature count and significance. Other examples include MA plots, principal component score plots, gene-expression correlation plots, genome-wide association plots, dose-response plots, and marker-gene dot plots.

The workflow is most useful when the biological meaning of each row, the experimental unit, and the variables to be displayed have already been defined. Users can freely assign columns to graphical elements and can transform, reorder, jitter, facet, label, zoom, or fit trends to the data.

Scatter plots are primarily descriptive and exploratory. Visual association, separation, or apparent trend does not establish statistical significance, biological causality, predictive performance, or mechanism. Appropriate statistical models and experimental validation should be used when formal inference is required.

#### Statistical model or algorithmic principle

A scatter plot represents each observation ($i$) using coordinates:



$$
(x_i,y_i)  
$$
where ($x_i$) and ($y_i$) are values selected from two variables in the input table.

Additional variables may be mapped to point properties:



$$
\text{point}_i =  
(x_i,y_i,c_i,s_i,h_i,l_i)  
$$
where:

- ($c_i$) determines point color;
- ($s_i$) determines point size;
- ($h_i$) determines point shape;
- ($l_i$) provides an optional text label.

These graphical mappings allow several dimensions of biological information to be displayed in one figure.

For a matrix-style dot plot, the x- and y-axes are usually categorical. Each coordinate represents one combination of two categories, such as one marker gene in one cell cluster. Point color and size then encode quantitative summaries for that combination.

For example, in a single-cell marker-gene dot plot:




$$
\text{Color}_{g,k} = \\
\\ 
\text{average or scaled expression of gene } g  \\
\text{ in cluster } k  
$$
and:



$$
\text{Size}_{g,k} = 
\frac{\text{number of cells expressing gene } g  
\text{ in cluster } k}  
{\text{total number of cells in cluster } k}  
$$
The definition of an “expressing cell” depends on the upstream preprocessing and expression threshold. It may refer to a nonzero count, normalized expression above zero, or another user-defined criterion.

Optional smooth lines summarize the relationship between x and y using a selected statistical model. Depending on the chosen method, the workflow may fit:

- a linear regression model;
- a generalized linear model;
- a generalized additive model;
- a locally estimated scatterplot smoothing curve;
- a robust linear model;
- an automatically selected smoothing method.

A simple linear trend may be represented as:



$$
y_i = \beta_0 + \beta_1x_i + \varepsilon_i  
$$
where ($\beta_0$) is the intercept, ($\beta_1$) is the estimated slope, and ($\varepsilon_i$) represents residual variation.

Smoothing lines describe the observed trend but do not by themselves establish significance or causality. The model assumptions, confidence intervals, sample dependence, repeated measurements, batch effects, and experimental design should be considered separately.

Jittering adds a small graphical displacement to overlapping points so that repeated or closely spaced observations become visible. It affects only point display and does not change the original values or statistical analysis.

Logarithmic transformations may be applied to selected numerical variables:



$$
x'=\log_2(x)  
$$
or:



$$
x'=\log_{10}(x)  
$$
These transformations are useful for variables spanning several orders of magnitude, but zero and negative values require appropriate handling before transformation.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to visualize distributions, relationships, trends, group differences, multivariable patterns, or categorical-by-categorical summaries of biological measurements.

Typical applications include:

- examining correlations between gene-expression levels measured by different methods;
- comparing transcript, protein, or metabolite abundance between samples;
- visualizing fold change and statistical significance in differential analysis;
- displaying marker-gene expression across single-cell clusters;
- comparing microbial abundance across samples or environmental gradients;
- showing experimental measurements across time, dose, temperature, pH, or substrate concentration;
- visualizing enzyme activity, fluorescence, biomass, growth rate, or product yield;
- comparing observed and predicted values from a statistical or machine-learning model;
- displaying principal component, multidimensional scaling, or other dimensional-reduction coordinates;
- visualizing enrichment results as a term-by-group bubble matrix;
- identifying outliers, nonlinear relationships, heteroscedasticity, or batch-associated separation;
- comparing multiple biological groups using color, shape, labels, or facets;
- presenting marker specificity, prevalence, abundance, or detection frequency in matrix form.


The input table should contain one observation per row or one biologically meaningful summarized record per row. Columns may contain numerical measurements, categorical group labels, feature identifiers, display labels, or variables to be mapped to graphical properties.

Accepted input formats:

- **XLSX** — An Excel workbook containing a biological data table in a single worksheet.
- **TXT/TSV** — A tab-delimited text file containing quantitative measurements, categorical variables, feature identifiers, sample metadata, or summarized biological results.

System demonstration files:

**Demo 1: Gene expression profiles**

[Download `system_file/scatter/scatter_demo2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/scatter/scatter_demo2.txt)

**Demo 2: Single cell gene marker matrix**

[Download `system_file/scatter/text_Demo2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/scatter/text_Demo2.txt)

**Demo 3: Correlation plot**

[Download `system_file/scatter/scatter3.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/scatter/scatter3.txt)

The main output is a publication-ready scatter, dot, or bubble plot. Depending on the selected variables and settings, the output may represent:

- a conventional numerical scatter plot;
- a group-colored scatter plot;
- a size-encoded bubble plot;
- a categorical matrix dot plot;
- a single-cell marker-gene dot plot;
- a time-, dose-, or gradient-dependent trend plot;
- a faceted multigroup scatter plot;
- a labeled candidate-feature plot;
- a volcano-style plot;
- an enrichment-style bubble plot

The tool may also export the transformed plotting table, fitted coordinates, graphical summaries, and a reproducible plotting script.

#### Key biological and graphical parameters

- **X-axis variable** — Select the variable displayed on the x-axis. It may be a continuous measurement, such as expression level, abundance, fold change, concentration, time, or predicted value, or a categorical variable, such as gene, pathway, treatment, tissue, cluster, or sample group.
    
- **X-axis variable order** — Specify the display order of categorical x-axis values. This is useful for arranging genes, treatments, time points, tissues, clusters, pathways, or experimental groups according to biological logic rather than alphabetic order.
    
- **Y-axis variable** — Select the variable displayed on the y-axis. It may be a second quantitative measurement or a categorical variable used to construct a matrix-style dot plot.
    
- **Y-axis variable order** — Specify the display order of categorical y-axis values. This can be used to arrange cell clusters, tissues, pathways, experimental groups, phenotypes, or other biological categories.
    
- **Color variable** — Select the variable mapped to point color. Common choices include expression level, abundance, fold change, P value, adjusted P value, enrichment score, correlation coefficient, group identity, cell type, treatment, or regulation direction.
    
- **Color variable order** — Specify the order of categorical color groups in the legend and color assignment. This does not change the underlying data.
    
- **Shape variable** — Select a categorical variable mapped to point shape. Shape can distinguish treatments, species, tissues, omics layers, sample types, regulation directions, technical platforms, or other groups.
    
- **Shape variable order** — Specify the order of shape categories in the legend and graphical mapping.
    
- **Point label variable** — Select the column used to label points. Labels may represent genes, proteins, metabolites, taxa, samples, patients, pathways, compounds, or candidate features. Labeling should generally be limited to biologically important or selected observations to avoid excessive overlap.
    
- **Size variable** — Select the numerical variable mapped to point size. Common examples include the percentage of cells expressing a marker gene, feature count, read count, abundance, sample size, effect magnitude, pathway gene count, or detection frequency.
    
- **Scale size min** — Set the minimum displayed point size. This parameter controls graphical appearance only and does not alter the underlying numerical values.
    
- **Scale size max** — Set the maximum displayed point size. This prevents observations with large values from dominating the figure and can improve the visibility of smaller points.
    
- **Log variables** — Select one or more numerical variables for logarithmic transformation. This is useful when expression, abundance, concentration, count, or other measurements span a wide dynamic range. Default: `NULL`.
    
- **Log transform** — Select the logarithmic transformation applied to the chosen variables. `Log2` is commonly used for fold-change and omics measurements, whereas `Log10` is often used for concentrations, counts, or significance values. Available choices: `Log2`, `Log10`. Default: `Log2`.
    
- **Jitter points** — Add a small random displacement to point positions to reveal observations that would otherwise overlap. This is particularly useful when one or both axes are categorical or contain repeated values. Jittering changes only the displayed position, not the original data. Available choices: `True`, `False`. Default: `False`.
    
- **Facet variable** — Select a categorical variable used to divide the data into multiple panels. Faceting allows the same relationship to be compared across tissues, treatments, time points, species, datasets, omics layers, or experimental conditions.
    
- **Scale way for each facet plot** — Control whether axis scales are shared across facet panels. `Fixed` uses identical x- and y-axis scales, facilitating direct comparison. `Free`, `Free_x`, and `Free_y` allow one or both axes to vary among panels. Available choices: `Fixed`, `Free`, `Free_x`, `Free_y`.
    
- **Smooth line** — Add an optional fitted line to summarize the relationship between x and y. Available methods include `No smooth`, `Auto`, `Lm`, `Glm`, `Gam`, `Loess`, and `Rlm`. The method should be selected according to the expected relationship, data type, sample size, and robustness requirements. Default: `No smooth`.
    
- **X-axis zoom range** — Restrict the displayed x-axis interval without necessarily removing observations from the underlying input. This is useful for focusing on a biologically relevant range or reducing the influence of extreme values in the displayed figure.
    
- **Y-axis zoom range** — Restrict the displayed y-axis interval to emphasize a selected range of biological measurements or categories. Users should report zooming when it materially changes visual interpretation.
    

#### Complete analysis workflow

1. **Define the biological observation unit**  
    Determine what each row represents, such as a sample, cell, gene, protein, metabolite, pathway, microbial taxon, patient, experimental replicate, or summarized group–feature combination.
    
2. **Prepare the biological data table**  
    Organize the selected variables into columns. Include stable identifiers, quantitative measurements, categorical groups, and optional variables for color, size, shape, labels, or facets.
    
3. **Validate numerical and categorical variables**  
    Confirm that numerical columns contain valid measurements and that categorical variables use consistent labels. Check missing values, duplicated rows, impossible values, and inconsistent units.
    
4. **Select the x- and y-axis mappings**  
    Choose two numerical variables for a conventional scatter plot, an ordered and a quantitative variable for an experimental trend plot, or two categorical variables for a matrix-style dot plot.
    
5. **Assign additional visual encodings**  
    Map variables to point color, size, shape, and labels according to the biological question. Avoid assigning multiple graphical properties without a clear interpretive purpose.
    
6. **Apply transformations when required**  
    Use log2 or log10 transformations for variables with strongly skewed distributions or large dynamic ranges. Record how zeros, negative values, and missing observations were handled.
    
7. **Define category order**  
    Arrange genes, clusters, tissues, treatments, pathways, time points, or other categories according to biological interpretation or experimental design.
    
8. **Use jittering when observations overlap**  
    Add jitter when repeated categorical or discrete coordinates conceal individual data points. The amount of jitter should be sufficient to reveal overlap without distorting group structure.
    
9. **Add grouping, labels, or facets**  
    Use point color, shape, selected labels, or facet panels to compare biological groups and highlight important observations.
    
10. **Fit a trend line when appropriate**  
    Select a linear, generalized linear, additive, local, robust, or automatically determined smoothing method to summarize the relationship between numerical variables.
    
11. **Adjust point-size and axis ranges**  
    Set suitable minimum and maximum point sizes and zoom ranges so that patterns remain visible without obscuring important observations.
    
12. **Generate the scatter, dot, or bubble plot**  
    The workflow maps the selected variables to graphical properties and produces the final figure.
    
13. **Inspect biological and technical patterns**  
    Examine distributions, trends, associations, outliers, group differences, missing combinations, and possible technical artifacts.
    
14. **Export reproducible results**  
    Save the publication-ready figure, transformed plotting table, and reproducible analysis script.
    

#### Common application patterns

**Conventional quantitative scatter plot**

Both axes represent numerical measurements. Each point represents one biological observation. This layout is suitable for correlation analysis, method comparison, observed-versus-predicted evaluation, and relationships between molecular or phenotypic variables.

**Experimental trend scatter plot**

The x-axis represents an ordered variable such as time, dose, temperature, developmental stage, or concentration. The y-axis represents an experimental response. Original data points show variability and replication, while an optional smooth line summarizes the overall trend.

**Single-cell marker-gene dot plot**

The x-axis represents marker genes, and the y-axis represents cell clusters or annotated cell types. Point color represents average or scaled expression, while point size represents the percentage of cells expressing each gene. The figure can reveal cluster-specific, broadly expressed, and weakly detected markers.

**General matrix dot plot**

Both axes represent categorical biological variables. Color and size encode two numerical measurements. This can be used for gene-by-tissue, pathway-by-group, taxon-by-sample, metabolite-by-treatment, or protein-by-compartment comparisons.

**Volcano-style scatter plot**

The x-axis represents log2 fold change, and the y-axis typically represents ($-\log_{10}(P)$) or ($-\log_{10}(\mathrm{adjusted}\ P)$). Color, shape, and labels distinguish differential features or candidates of interest.

**Enrichment-style bubble plot**

One axis represents functional terms, and the other represents enrichment ratio, score, or experimental group. Point size represents the number of mapped features, while color represents significance or enrichment strength.

**Dimensional-reduction scatter plot**

The x- and y-axes represent reduced dimensions such as principal components or embedding coordinates. Color and shape identify sample groups, cell types, batches, or experimental conditions.

#### Interpretation notes

The biological meaning of a scatter plot depends entirely on the selected variable mappings. Axis labels, units, legends, transformations, and point definitions should therefore be reported explicitly.

A visible correlation does not establish causation. Apparent associations may arise from confounding factors, batch effects, compositional constraints, shared normalization, repeated measurements, outliers, or differences in sample size.

A fitted smooth line is a summary of the observed pattern, not direct evidence of a biological mechanism. Different smoothing methods can produce different visual trends, particularly with sparse data, uneven sampling, or extreme observations.

In a matrix-style dot plot, a large point does not necessarily indicate high expression or abundance. It represents the variable assigned to point size, such as expression prevalence or feature count. Point color represents a separate variable and must be interpreted according to the legend.

For single-cell marker plots, average expression and percentage of expressing cells are affected by normalization, dropout, sequencing depth, cluster size, and the threshold used to define expression. Marker specificity should therefore be evaluated together with differential-expression statistics and biological annotation.

Jittering, logarithmic transformation, point-size scaling, faceting, and axis zooming improve visualization but may alter visual emphasis. These settings should not be interpreted as changes in the underlying biological measurements.

Scatter plots support exploratory analysis, quality control, candidate identification, and communication of biological patterns. Formal conclusions should be supported by appropriate statistical testing, model diagnostics, independent datasets, and experimental validation.

#### Complete analysis workflow

1. The script reads and validates the biological input table, checking feature identifiers, sample labels, groups, and quantitative values.
2. It selects the requested biological variables and applies transformations, ordering, filtering, or scaling specified by the user.
3. When applicable, it performs the relevant statistical test, set operation, enrichment summary, clustering, or feature classification.
4. It generates the visualization so that differences, associations, distributions, overlaps, or biological patterns can be interpreted.
5. It exports the figure, supporting result tables, and the reproducible analysis script.

#### Required R packages and versions

| Package       |                Version |
| ------------- | ---------------------: |
| `ggbeeswarm`  | `0.6.0` |
| `ggforce`     | `0.5.0` |
| `ggplot2`     |                `4.0.3` |
| `ggrepel`     | `0.9.6` |
| `htmlwidgets` |                `1.6.4` |
| `ImageGP`     |                `0.2.1` |
| `plyr`        |                `1.8.9` |

#### Original peer-reviewed paper(s)

- [Chen et al. (2024), ImageGP 2 for enhanced data visualization and reproducible analysis in biomedical research](https://doi.org/10.1002/imt2.5)



### Bar plot

#### Official access link

<https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MTM='>

#### Core function description

Bar plot is a flexible ImageGP tool for comparing quantitative biological measurements across samples, groups, features, experimental conditions, or categorical variables. It represents numerical values using bar height or bar length and can display one or several biological features through separate, grouped, stacked, normalized, or faceted bars.

The biological feature represented by a bar may be a gene, transcript, protein, metabolite, lipid, microbial taxon, species, genus, amplicon sequence variant (ASV), operational taxonomic unit (OTU), pathway, phenotype, enzyme activity, experimental measurement, or any other quantitative variable.

For a single biological feature, a bar plot can display its expression, abundance, concentration, activity, or relative level across multiple samples or experimental groups. For example, the x-axis may represent samples, tissues, treatments, developmental stages, or time points, while the y-axis represents the expression of one gene.

The axis mapping can also be reversed conceptually. A bar plot may compare several genes, proteins, metabolites, taxa, or other features within one sample or condition. In this case, each bar represents one feature and the bar height shows its measured abundance or activity.

When several features are compared across several samples or groups, dodged bars place the corresponding bars side by side. This layout supports direct comparison among genes, proteins, metabolites, taxa, treatments, or experimental groups without combining their values.

Stacked bars place several components within the same bar. The total bar height may represent the sum of all components, while each colored segment represents the absolute contribution of one feature. This is suitable for showing absolute expression, abundance, read count, concentration, or other additive quantities.

Filled or normalized stacked bars rescale each bar to the same total height, usually 1 or 100%. Each segment then represents the relative contribution of a feature to the corresponding sample or group. This layout is useful for comparing composition when total measurement depth or total abundance differs among samples.

In microbiome studies, stacked bar plots are widely used to display taxonomic composition across samples or groups. The x-axis usually represents samples, environments, treatments, hosts, or time points; bar segments represent taxa; and segment height represents absolute or relative abundance. Taxa may be summarized at the phylum, class, order, family, genus, species, ASV, or OTU level.

Because microbiome tables may contain hundreds or thousands of taxa, users commonly select a limited number of informative taxa before plotting. The workflow can prioritize taxa with the highest abundance or the greatest variation across samples. High-abundance filtering highlights dominant community members, whereas high-variation filtering emphasizes taxa that change most strongly among samples or conditions. The selected top features can be displayed individually, while remaining low-priority features may be excluded or combined into an “Other” category during upstream data preparation.

The same strategy is applicable to transcriptomic, proteomic, metabolomic, and other omics datasets. For example, users may display the most abundant proteins, the most variable metabolites, the most strongly changing genes, or the dominant functional pathways across samples.

Bar plots can additionally summarize replicate measurements using means, medians, sums, counts, or other statistics. Error bars may be added to represent standard deviation, standard error, confidence intervals, interquartile ranges, or another user-supplied uncertainty measure.

The workflow is most useful when the biological observation unit, feature identity, grouping structure, and numerical measurement have already been defined. Users can assign table columns to the x-axis, y-axis, color, group, error bars, and facets; define category order; transform quantitative values; select informative features; and choose the appropriate bar arrangement.

Bar plots are descriptive visualizations. Differences in bar height do not by themselves establish statistical significance, biological importance, causality, or reproducibility. Formal comparisons require statistical models that reflect the experimental design, replicate structure, distribution of the measurements, and multiple-testing burden.

#### Statistical model or algorithmic principle

A bar plot maps a quantitative value ($y_i$) to the height or length of a graphical bar associated with category ($x_i$).

For directly supplied measurements, the height of a bar may be represented as:


$$
H_i = y_i 
$$
where ($y_i$) may correspond to expression, abundance, concentration, read count, activity, percentage, fold change, or another biological measurement.

When several observations belong to the same category, the bar height may be calculated using an aggregation function:


$$
H_g = f(y_1,y_2,\ldots,y_n) 
$$
where ($f$) may be the mean, median, sum, count, or another summary statistic for group ($g$).

For a stacked bar containing ($m$) biological components, the total bar height is:


$$
H_i = \sum_{j=1}^{m} y_{ij}
$$
where ($y_{ij}$) is the value of component ($j$) in sample or group ($i$).

For a filled or relative stacked bar, each component is normalized by the total value of the corresponding bar:



$$
p_{ij} = 
\frac{y_{ij}}  
{\sum_{j=1}^{m} y_{ij}}  
$$
The proportions within each bar therefore sum to 1, or to 100% when displayed as percentages.

Dodged bars preserve the original values but place different feature or group categories beside one another instead of stacking them. This makes individual bar heights directly comparable across categories.

Feature-ranking statistics may be used to select informative rows before plotting. Common statistics include:

**Mean**


$$
\bar{x} = 
\frac{1}{n}  
\sum_{i=1}^{n} x_i  
$$
The mean prioritizes features with high average abundance or expression but may be influenced by extreme observations.

**Median**

The median prioritizes features with high central abundance and is less sensitive to outliers than the mean.

**Variance**



$$
\operatorname{Var}(x) = 
\frac{1}{n-1}  
\sum_{i=1}^{n}(x_i-\bar{x})^2  
$$
Variance identifies features whose values differ strongly across samples but can be influenced by outliers and by the overall scale of the measurements.

**Median absolute deviation**


$$
\operatorname{MAD}(x) = 
\operatorname{median}  
\left(  
|x_i-\operatorname{median}(x)|  
\right)  
$$
MAD provides a robust measure of variability and is useful for selecting features with strong between-sample variation while reducing the influence of extreme values.

Logarithmic transformations may be applied when values span several orders of magnitude:

  

$$
x'=\log_2(x+c)  
$$
or:



$$
x'=\log_{10}(x+c)
$$
where ($c$) is a user-defined pseudocount added before transformation. The pseudocount is particularly important when the data contain zero values.

The bar plot itself does not perform statistical inference unless an upstream statistical result is supplied. Error bars quantify variability or uncertainty according to the selected variable, but overlapping or non-overlapping error bars should not be treated as a formal significance test.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to compare levels, compositions, counts, proportions, or summary statistics across biological categories.

Typical applications include:

- displaying the expression of one gene across multiple samples, tissues, treatments, or developmental stages;
- comparing multiple genes within one sample or condition;
- comparing multiple genes across multiple samples using dodged bars;
- displaying absolute transcript, protein, metabolite, or taxon abundance using stacked bars;
- displaying relative abundance or composition using filled stacked bars;
- summarizing replicate measurements using means or medians with error bars;
- comparing enzyme activity, fluorescence, biomass, growth rate, product yield, or metabolite concentration across conditions;
- displaying the number of genes, proteins, metabolites, variants, or taxa assigned to different categories;
- comparing pathway scores, functional categories, annotation counts, or enrichment-term counts;
- visualizing taxonomic composition in microbiome datasets;
- showing top-abundance or top-variation taxa, genes, proteins, or metabolites;
- comparing sequencing reads, mapping rates, quality-control metrics, or sample-processing statistics;
- displaying clinical, phenotypic, ecological, or environmental measurements across groups;
- comparing predicted and experimentally measured quantities after suitable summarization;
- presenting counts of differential features across experimental contrasts;
- comparing categorical distributions across tissues, conditions, species, or omics layers.

The input table should contain biologically meaningful identifiers, categorical labels, and numerical measurements. Data may be supplied in long or wide format, depending on the structure supported by the tool.

In long-format data, each row usually represents one feature–sample, feature–group, or component–category combination. Separate columns specify the x-axis category, numerical value, feature identity, grouping variable, and optional error-bar or facet variables.

In wide-format data, rows commonly represent features and columns represent samples or groups, or vice versa. The workflow may transform the table internally into a plotting-compatible structure.

Accepted input formats:

- **XLSX** — An Excel workbook containing a biological data table in a single worksheet.
- **TXT/TSV** — A tab-delimited text file containing expression, abundance, composition, count, experimental measurement, or sample metadata.

System demonstration files:

**Demo 1: Long-format expression matrix showing stacked gene expression**

[Download `system_file/bar/text_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/bar/text_Demo1.txt)

**Demo 2: Wide-format expression matrix showing stacked gene expression**

[Download `system_file/bar/exprTable.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/bar/exprTable.txt)

**Demo 3: Long-format expression matrix showing relative stacked gene expression**

[Download `system_file/bar/text_Demo3.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/bar/text_Demo3.txt)

The main output is a publication-ready bar plot. Depending on the selected settings, the result may be:

- a simple single-series bar plot;
- a multiseries dodged bar plot;
- an absolute stacked bar plot;
- a relative or percentage stacked bar plot;
- a bar plot with error bars;
- a faceted bar plot;
- a top-abundance feature-composition plot;
- a top-variation feature-composition plot;
- a count-based categorical bar plot;
- a summary bar plot based on means, medians, sums, or counts.

The workflow may additionally export the processed plotting table, selected or ranked features, summary statistics, plotted coordinates, and a reproducible analysis script.

#### Key biological and graphical parameters

- **X-axis variable** — Select the categorical or discrete variable displayed on the x-axis. Typical choices include sample, tissue, treatment, time point, experimental group, gene, protein, metabolite, taxon, pathway, phenotype, or another biological category.
    
- **X-axis variable order** — Specify the display order of x-axis categories. This is useful for arranging time points chronologically, treatments by dose, tissues according to biological structure, samples by group, or features by abundance or experimental priority.
    
- **Color variable** — Select the variable used to divide each x-axis category into colored bar series or stacked components. Typical choices include gene, protein, metabolite, taxon, treatment, sample group, pathway, regulation direction, or experimental condition.
    
- **Color variable order** — Specify the order of color categories in the bars and legend. This helps maintain consistent feature or group ordering across figures.
    
- **Y-axis variable** — Select the numerical variable represented by bar height. Examples include expression, normalized count, protein abundance, metabolite concentration, relative abundance, percentage, enzyme activity, feature count, pathway score, biomass, fluorescence, or experimental yield.
    
- **Group variable** — Define an additional biological grouping variable used to distinguish or aggregate observations. Depending on the input structure, this may represent treatment, tissue, condition, replicate group, species, omics layer, sample class, or another experimental category.
    
- **Error-bar variable** — Select the numerical column used to draw error bars. This column should contain a precomputed measure of variability or uncertainty, such as standard deviation, standard error, confidence-interval width, interquartile range, or another biologically appropriate statistic. Users should explicitly report what the error bars represent.
    
- **Statistical value for ordering rows in decreasing mode** — Select the statistic used to rank biological features before plotting. This is useful for selecting the top features from high-dimensional data.
    
    - `mad (Median Absolute Deviation)` prioritizes features with high robust variability across samples.
    - `var (Variance)` prioritizes features with large overall variation.
    - `median` prioritizes features with high median abundance or expression.
    - `mean` prioritizes features with high average abundance or expression.
    
    Default: `mad (Median Absolute Deviation)`.
    
- **Log transform** — Apply a logarithmic transformation to the quantitative values. `Raw` retains the original scale, `Log2` applies a base-2 logarithm, and `Log10` applies a base-10 logarithm. Log transformation is useful for measurements spanning a wide dynamic range but changes the interpretation of stacked totals. Default: `Raw`.
    
- **A value to add before log transform** — Add a pseudocount before applying the selected logarithmic transformation. This prevents undefined values when zeros are present. The pseudocount should be chosen according to the measurement scale and reported in the analysis. Default: `0`.
    
- **Bar placement** — Determine how multiple color or group categories are arranged within each x-axis category.
    
    - `Stack` places components above one another. The total bar height represents the sum of the component values.
        
    - `Dodge` places bars side by side, facilitating direct comparison among features or groups.
        
    - `Fill` normalizes every bar to the same total height and displays the relative contribution of each component.
        
    
    Default: `Stack`.
    
- **Bar height** — Determine how the input observations contribute to bar height.
    
    - `Identity` uses the numerical values supplied in the selected y-axis column.
        
    - `Count` counts the number of observations in each category and does not require the y-axis values to represent bar height.
        
    - `Sum` adds numerical observations belonging to the same category or category combination.
        
    
    Default: `Identity`.
    
- **Facet variable** — Select a categorical variable used to divide the data into separate plotting panels. Faceting is useful for comparing tissues, treatments, taxonomic levels, time periods, species, pathways, omics layers, or experimental batches without placing all bars in one panel.
    
- **Facet variable order** — Specify the display order of facet panels according to the experimental design or biological interpretation.
    
- **Scale way for each facet plot** — Control whether facet panels share the same axis scales.
    
    - `Fixed` uses the same x- and y-axis scales for all panels and is preferred for direct quantitative comparison.
        
    - `Free` allows both axes to vary among panels.
        
    - `Free_x` allows x-axis scales or categories to vary.
        
    - `Free_y` allows y-axis scales to vary.
        
    
    Default: `Free`.
    

#### Common bar-plot layouts

**Single-feature bar plot**

Each bar represents the expression, abundance, concentration, or activity of one feature in one sample or group. This layout is suitable for showing one gene across tissues, one metabolite across treatments, or one enzyme activity across experimental conditions.

**Multiple-feature bar plot**

Each bar represents a different gene, protein, metabolite, taxon, or other feature within one sample or experimental group. Features can be ordered by abundance, effect size, or biological relevance.

**Dodged bar plot**

Bars representing different features or groups are placed side by side within each x-axis category. This layout is suitable for comparing several genes across several samples, multiple treatments within each tissue, or several experimental measurements across groups.

Dodged bars are usually easier to compare quantitatively than stacked components because all bars share a common baseline.

**Absolute stacked bar plot**

Several components are stacked within each bar, and the total bar height represents their sum. This layout is suitable when the components are additive and the total quantity is biologically meaningful.

Examples include total transcript abundance contributed by selected genes, total microbial reads assigned to selected taxa, or total metabolite concentration composed of several compounds.

**Relative stacked bar plot**

Each bar is normalized to the same height, and segments represent proportions or percentages. This layout emphasizes composition rather than total abundance.

It is commonly used for microbial community composition, relative pathway contribution, cell-type composition, metabolite-class composition, or transcript-category composition.

Because all bars have equal height, information about absolute totals is removed. Two samples with very different total counts may therefore appear compositionally similar.

**Summary bar plot with error bars**

Bars show a summary statistic, such as the mean or median of biological replicates, and error bars represent variability or uncertainty. Individual data points are not visible unless added separately, so the number and distribution of replicates should be reported.

**Faceted bar plot**

Separate panels display different subsets of the data, such as tissues, taxonomic levels, treatments, time points, species, or omics layers. Faceting reduces visual crowding and allows related comparisons to be organized consistently.

#### Microbiome composition applications

For microbiome data, each sample commonly contains many taxa or ASVs/OTUs. Plotting every feature can produce an unreadable figure dominated by many narrow segments. Feature selection is therefore often required.

**Top-abundance feature selection**

Features are ranked using their mean or median abundance across samples. The most abundant taxa are retained for visualization.

This approach emphasizes dominant community members and provides an intuitive summary of the major taxonomic composition. However, it may omit low-abundance taxa that vary strongly among groups.

**Top-variation feature selection**

Features are ranked using MAD or variance across samples. The most variable taxa are retained.

This approach emphasizes taxa that differ across samples, treatments, environments, or host groups. Highly variable taxa are not necessarily the most abundant, and their apparent variation should be evaluated using appropriate statistical tests.

**Absolute-abundance stacked bars**

Segment height represents raw counts, normalized counts, estimated cell number, copies, biomass, or another absolute measurement. Differences in total bar height remain visible.

Raw sequencing read counts should not automatically be interpreted as absolute microbial abundance because they are affected by sequencing depth and compositional sampling.

**Relative-abundance stacked bars**

Each sample is normalized to 100%, and segments represent the proportion of each taxon. This is the most common microbiome stacked-bar format.

Relative abundance is compositional: an increase in one taxon necessarily changes the relative proportions of other taxa even when their absolute abundances remain constant. Mechanistic conclusions should therefore not be based on relative stacked bars alone.

**Aggregation of remaining features**

After selecting the top features, the remaining taxa may be combined into an “Other” category. This preserves the full composition of each bar while keeping the figure interpretable.

The procedure used to select top taxa and construct the “Other” category should be reported, including taxonomic level, abundance transformation, prevalence filter, ranking statistic, and number of retained features.

#### Complete analysis workflow

1. **Define the biological observation unit**  
    Determine whether each row represents a sample, replicate, feature, feature–sample combination, taxon–sample combination, or summarized experimental group.
    
2. **Prepare the input table**  
    Organize stable feature identifiers, sample labels, group variables, numerical measurements, and optional error-bar or facet variables into a suitable long- or wide-format table.
    
3. **Validate the biological measurements**  
    Check missing values, duplicated observations, inconsistent sample names, incompatible measurement units, impossible negative values, and inconsistent feature identifiers.
    
4. **Select the x-axis category**  
    Choose the samples, groups, tissues, treatments, time points, genes, proteins, metabolites, taxa, or other categories to be represented by bars.
    
5. **Select the quantitative value**  
    Choose the expression, abundance, concentration, percentage, count, activity, score, or other numerical variable represented by bar height.
    
6. **Assign the color or component variable**  
    Select the gene, protein, metabolite, taxon, treatment, pathway, group, or other variable used to distinguish bar components.
    
7. **Select informative features when necessary**  
    For high-dimensional datasets, rank features by MAD, variance, median, or mean and retain the most informative features for plotting.
    
8. **Define the bar placement**  
    Use dodged bars for direct comparison, stacked bars for additive composition, or filled bars for relative composition.
    
9. **Define the bar-height calculation**  
    Use supplied values directly, count observations, or sum values within categories according to the biological question and input-table structure.
    
10. **Apply logarithmic transformation when appropriate**  
    Apply log2 or log10 transformation to strongly skewed values and add an appropriate pseudocount when zeros are present.
    
11. **Define category order**  
    Arrange samples, features, groups, and facets according to abundance, variability, experimental design, time, dose, taxonomy, or a user-defined order.
    
12. **Add error bars when available**  
    Supply a clearly defined measure of variation or uncertainty. The number of replicates and meaning of the error bars should be reported.
    
13. **Create facet panels when required**  
    Divide complex datasets by tissue, treatment, time point, species, taxonomic level, omics layer, or another biological grouping variable.
    
14. **Generate the bar plot**  
    The workflow maps the selected variables to bar position, height, color, arrangement, error bars, and facets.
    
15. **Inspect biological and technical patterns**  
    Examine dominant features, compositional shifts, differences among groups, unexpected samples, replicate variability, and possible technical artifacts.
    
16. **Export reproducible results**  
    Save the publication-ready figure, processed plotting table, selected-feature list, summary data, and reproducible analysis script.
    

#### Interpretation notes

The interpretation of a bar plot depends on the selected bar arrangement and height calculation.

For dodged bars, individual bar heights can be compared directly because the bars share a common baseline. For stacked bars, only the total height and the bottom segment share a common baseline; differences among internal segments are more difficult to compare precisely.

For filled stacked bars, segment height represents relative composition rather than absolute abundance. All bars have the same total height, so variation in total expression, read number, biomass, concentration, or feature count is not displayed.

A high-abundance feature is not necessarily highly variable or biologically discriminatory. Conversely, a high-variation feature may have low average abundance and may be sensitive to measurement noise or outliers. Mean, median, variance, and MAD therefore answer different feature-selection questions.

When means are displayed, bar height can conceal the distribution of biological replicates, skewness, multimodality, and outliers. For small sample sizes, bar plots should preferably be supplemented by individual data points, boxplots, violin plots, confidence intervals, or the underlying numerical table.

Error bars must be defined explicitly. Standard deviation describes variability among observations, standard error describes uncertainty in the estimated mean, and confidence intervals estimate a range for the population parameter. These quantities are not interchangeable.

Log-transforming values before stacking changes the meaning of the total bar height because the sum of logarithms is not equivalent to the logarithm of the original sum. For compositional or additive stacked bars, transformation should therefore be selected carefully.

For microbiome data, relative-abundance bars are affected by compositional constraints, sequencing depth, taxonomic assignment, filtering thresholds, and prevalence criteria. Apparent increases or decreases should be evaluated using suitable differential-abundance methods and, where possible, absolute-abundance measurements.

For transcriptomic, proteomic, and metabolomic data, bar heights depend on normalization, batch correction, missing-value handling, and feature-detection criteria. These preprocessing steps should be reported alongside the figure.

Bar plots provide an effective summary of levels and compositions, but visible differences do not establish statistical significance, biological causality, pathway activity, or mechanism. Formal conclusions require appropriate statistical testing, model diagnostics, biological replication, and independent validation.

#### Required R packages and versions

| Package        |                Version |
| -------------- | ---------------------: |
| `dplyr`        |                `1.2.1` |
| `ggbeeswarm`   | `0.6.0` |
| `ggplot2`      |                `4.0.3` |
| `htmlwidgets`  |                `1.6.4` |
| `ImageGP`      |                `0.2.1` |
| `RColorBrewer` |                `1.1-3` |
| `tidyr`        | `1.3.1` |

#### Original peer-reviewed paper(s)

- [Chen et al. (2024), ImageGP 2 for enhanced data visualization and reproducible analysis in biomedical research](https://doi.org/10.1002/imt2.5)



### Histogram

#### Official access link

[https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MTU='](https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MTU=')


#### Core function description

Histogram is an ImageGP tool for visualizing the distribution of continuous or approximately continuous biological measurements. It divides the range of a numerical variable into intervals, or bins, and summarizes how many observations fall within each interval.

The workflow can display a distribution using bars, lines, density curves, or a combination of bars and curves. Depending on the selected y-axis statistic, the vertical axis may represent the raw number of observations, the relative frequency of observations, or an estimated probability density.

Histograms are widely used in transcriptomics, proteomics, metabolomics, microbiome studies, single-cell analysis, genetics, phenotyping, clinical research, and conventional biological experiments. Typical variables include gene expression, protein abundance, metabolite concentration, microbial abundance, read count, sequence length, fold change, methylation level, fluorescence intensity, enzyme activity, body weight, cell size, growth rate, and other quantitative measurements.

For gene-expression data, a histogram can display the distribution of expression values for all genes within one sample. When several samples or experimental groups are compared, their distributions can be overlaid, grouped, or separated into facets to assess whether the overall expression profiles are comparable.

For example, users can examine whether:

- samples have similar global expression distributions;
- one sample is systematically shifted toward higher or lower values;
- a group contains more lowly expressed or highly expressed genes;
- normalization has reduced technical differences among samples;
- a sample shows an unusual distribution suggesting a batch effect or quality problem;
- treatment changes the overall distribution of molecular measurements;
- the data are symmetric, skewed, multimodal, heavy-tailed, truncated, or affected by extreme values.

The same analysis can be applied to proteins, metabolites, lipids, taxa, species, ASVs, OTUs, functional pathways, experimental measurements, or other biological entities. Each plotted observation may represent a gene, protein, metabolite, microbial feature, sample, cell, individual, replicate, or experimental measurement, depending on the input table.

A histogram summarizes more distributional detail than a simple bar chart and complements boxplots and violin plots. A boxplot mainly summarizes the median, quartiles, spread, and potential outliers. A violin plot displays a smoothed density estimate, often together with boxplot-like summaries. A histogram directly shows the number or proportion of observations within discrete intervals, making local peaks, gaps, shoulders, skewness, and multimodal structure easier to inspect.

The histogram tools can display:

- a raw-count histogram;
- a relative-frequency histogram;
- a density histogram;
- a count or frequency line based on binned values;
- a smooth density curve;
- a histogram combined with a corresponding line or density curve;
- overlaid distributions for multiple samples or biological groups;
- faceted distribution plots for structured comparisons.    

The tool is descriptive and exploratory. Similar or different-looking distributions do not by themselves establish statistical equivalence, differential abundance, biological mechanism, or treatment effect. Formal conclusions require statistical models appropriate for the experimental design and data distribution.

#### Statistical model or algorithmic principle

Let the numerical observations be:



$$
x_1,x_2,\ldots,x_n
$$
The range of the variable is divided into intervals, or bins:

  

$$
B_1,B_2,\ldots,B_K
$$
For bin ($B_j$), the raw count is:



$$
c_j = 
\sum_{i=1}^{n}  
I(x_i \in B_j)  
$$
where ($I(\cdot)$) is an indicator function that equals 1 when observation ($x_i$) belongs to bin ($B_j$), and 0 otherwise.

Three common y-axis statistics are supported.

**Count**

The bar height represents the number of observations in each bin:



$$
y_j=c_j  
$$
Count histograms preserve the original number of observations and are useful when sample size itself is meaningful or when groups contain comparable numbers of observations.

**Frequency**

The bar height represents the proportion of all observations falling into each bin:

  

$$
f_j=\frac{c_j}{n}  
$$
The frequencies across all bins sum to 1:

  

$$
\sum_{j=1}^{K}f_j=1  
$$
Frequency histograms facilitate comparison among samples or groups with different numbers of observations because they display relative rather than absolute counts.

**Density**

The bar height is normalized by both sample size and bin width:

  

$$
d_j = 
\frac{c_j}{n w_j}  
$$
where ($w_j$) is the width of bin ($B_j$).

The total area of a density histogram equals 1:



$$
\sum_{j=1}^{K}d_jw_j=1
$$
Density is therefore different from frequency. Frequency represents the proportion of observations within a bin, whereas density represents probability per unit of the x-axis variable. Density values can exceed 1 when the distribution is concentrated within a narrow range.

A line representation can be generated by connecting values calculated for consecutive bins. Depending on the selected y-axis statistic, the line may represent:

- count per bin;
- frequency per bin;
- density per bin.

A smooth density curve is commonly estimated using kernel density estimation:



$$
\hat{f}(x) = 
\frac{1}{nh}  
\sum_{i=1}^{n}  
K  
\left(  
\frac{x-x_i}{h}  
\right)  
$$
where:

- ($K$) is a kernel function;
- ($h$) is the bandwidth controlling the degree of smoothing;
- ($n$) is the number of observations.

A smaller bandwidth retains more local detail but may produce an irregular curve. A larger bandwidth produces a smoother curve but may merge biologically meaningful peaks or conceal subpopulations.

Histogram appearance depends strongly on bin width or the number of bins. Very wide bins may hide multimodal structure, local peaks, or gaps. Very narrow bins may emphasize random noise. Distributional conclusions should therefore not rely on one arbitrary binning choice.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to examine and compare the distribution of quantitative biological measurements.

Typical applications include:

- comparing global gene-expression distributions among samples;
- evaluating whether transcriptomic samples have similar distributions after normalization;
- identifying expression-distribution shifts between control and treatment groups;
- displaying protein-abundance distributions across proteomic samples;
- examining metabolite-intensity or concentration distributions;
- comparing microbial abundance distributions among environments or host groups;
- evaluating the distribution of taxon, ASV, or OTU abundance;
- examining distributions of fold changes, P values, methylation levels, or accessibility scores;
- displaying sequencing depth, read length, fragment length, coverage, or mapping-quality distributions;
- assessing enzyme activity, fluorescence intensity, biomass, yield, cell size, or growth measurements;
- comparing clinical or phenotypic measurements among populations;
- identifying skewness, long tails, multimodality, truncation, floor effects, ceiling effects, or outliers;
- evaluating the effect of log transformation, normalization, scaling, or batch correction;
- comparing measured and predicted-value distributions;
- examining residual distributions from statistical or machine-learning models;
- assessing whether replicate measurements have similar distributional characteristics.

The input table should contain at least one numerical column and may also include columns identifying samples, groups, treatments, tissues, time points, batches, species, omics layers, or other biological categories.

Each row should represent one biologically meaningful observation, such as one gene-expression value, protein abundance, metabolite measurement, microbial-feature abundance, cell-level measurement, individual phenotype, or experimental replicate.

Accepted input format:

- **TXT/TSV** — A tab-delimited text file containing numerical measurements and optional sample, group, feature, or facet annotations.
- **XLSX** — An Excel workbook containing a biological feature table in a single worksheet.


System demonstration files:

**Demo 1: Body-weight distributions for male and female groups**

[Download `system_file/histogram/text_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/histogram/text_Demo1.txt)

**Demo 2: Body-weight distributions for male and female groups displayed with facets**

[Download `system_file/histogram/text_Demo2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/histogram/text_Demo2.txt)

**Demo 3: Gene-expression distributions across samples**

[Download `system_file/histogram/histogram_demo3.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/histogram/histogram_demo3.txt)

The main output is a publication-ready distribution figure. Depending on the selected options, the result may be:

- a count histogram;
- a relative-frequency histogram;
- a density histogram;
- a count-distribution line;
- a frequency-distribution line;
- a smooth density curve;
- a histogram combined with a line or density curve;
- an overlaid multigroup distribution plot;
- a faceted distribution comparison.

The workflow may additionally export the transformed plotting table, binned distribution summary, graphical coordinates, and reproducible analysis script.

#### Key biological and graphical parameters

- **X-axis variable** — Select the numerical biological variable whose distribution will be visualized. Typical choices include gene expression, protein abundance, metabolite intensity, microbial abundance, sequence length, fold change, methylation level, fluorescence, enzyme activity, body weight, concentration, phenotype, or another quantitative measurement.
    
- **Color variable** — Select a categorical variable mapped to histogram, line, or density-curve color. Common choices include sample, treatment, tissue, sex, disease state, species, experimental group, batch, omics layer, or measurement method.
    
- **Color variable order** — Specify the order of color categories in the legend and graphical mapping. This helps maintain consistent sample or group ordering across figures.
    
- **Group variable** — Define the categorical variable used to divide observations into separate distributions. It may represent sample, treatment, tissue, biological replicate, disease group, sex, time point, species, batch, or another experimental category.
    
    The group variable determines which observations are summarized together. The color variable determines how those groups are visually distinguished. In many analyses, the same column may be assigned to both variables.
    
- **Group variable order** — Specify the order in which sample or biological groups are processed and displayed. This is useful for arranging time points chronologically, treatments by dose, samples by experimental design, or groups by biological relevance.
    
- **Y-axis statistics** — Select the quantity displayed on the y-axis.
    
    - `Count` displays the raw number of observations in each interval.
        
    - `Frequency` displays the proportion of observations in each interval, commonly calculated as `count / total count`.
        
    - `Density` normalizes the distribution so that the total area equals 1.
        
    
    Default: `Frequency`.
    
- **Plot type** — Select how the distribution is represented.
    
    - `Line` displays values calculated across consecutive intervals as a connected line. The line follows the selected y-axis statistic and may therefore represent count, frequency, or density.
        
    - `Histogram` displays the binned distribution using bars.
        
    - `Density line` displays a smooth kernel-density estimate.
        
    - `Line and Histogram` overlays the line representation on the histogram, allowing both interval-level counts or frequencies and the overall distributional shape to be examined.
        
    
    Default: `Line`.
    
- **Y-axis value transform** — Apply a transformation to the plotted y-axis statistics. `Raw` retains the original count, frequency, or density values; `Log2` and `Log10` compress large differences in y-axis magnitude. Default: `Raw`.
    
    This setting transforms the displayed y-axis statistics rather than the original x-axis biological measurements.
    
- **A value to add before log transform** — Add a constant to y-axis values before applying a logarithmic transformation:
    
  

$$
y'=\log_b(y+c)  
$$
    where (c) is the user-specified value. This prevents undefined results when some bins have zero counts, frequencies, or densities. Default: `0`.

- **Scale value** — Divide all x-axis values by a user-defined constant before plotting. Scaling changes the graphical units but does not change the relative shape of the distribution.
    
- **Facet variable** — Select a categorical variable used to separate the data into multiple panels. Faceting is useful when overlapping distributions are difficult to interpret or when many samples, treatments, tissues, species, or omics layers are compared.
    
- **Facet variable order** — Specify the display order of facet panels according to experimental design or biological interpretation.
    
- **Scale way for each facet plot** — Control whether facet panels share identical axis scales.
    
    - `Fixed` uses the same x- and y-axis ranges for all panels and is preferred for direct distributional comparison.
        
    - `Free` allows both x- and y-axis scales to vary.
        
    - `Free_x` allows the x-axis range to vary.
        
    - `Free_y` allows the y-axis range to vary.
        
    
    Default: `Fixed`.
    

#### Common histogram and distribution-curve layouts

**Count histogram**

The x-axis is divided into intervals, and bar height represents the raw number of observations in each interval.

This layout is useful when groups have similar sample sizes or when the number of observations is itself biologically meaningful. However, count histograms may be difficult to compare when groups contain different numbers of observations.

**Frequency histogram**

Bar height represents the proportion of observations within each interval.

This format is suitable for comparing the shapes of distributions across samples or groups with different numbers of genes, proteins, metabolites, taxa, cells, or experimental measurements.

**Density histogram**

Bar height represents estimated probability density, and the total area of the histogram equals 1.

This layout is appropriate when the primary objective is to compare distributional shape independently of sample size. Density values should not be interpreted as raw counts or direct percentages.

**Count or frequency line**

Values calculated for consecutive intervals are represented as connected points or line segments rather than bars.

This format reduces visual overlap when several samples or groups are compared. The y-axis interpretation depends on whether Count, Frequency, or Density has been selected.

**Density curve**

A smooth kernel-density curve represents the estimated distribution of a continuous measurement.

Density curves are particularly useful for identifying broad peaks, skewness, multimodal patterns, and distributional shifts. They are conceptually related to the density component of a violin plot.

**Histogram with distribution line**

Bars display the binned observations, while an overlaid line summarizes the corresponding count, frequency, or density pattern.

This layout combines the transparency of interval-level data with the readability of a continuous distribution profile.

**Overlaid multigroup distribution**

Several samples or biological groups are displayed in the same coordinate system using different colors.

This layout supports direct comparison of location, spread, skewness, and peak structure but may become difficult to interpret when many distributions overlap.

**Faceted distribution comparison**

Each sample, group, tissue, treatment, or omics layer is displayed in a separate panel.

Faceting reduces overlap and is useful when many groups are compared. Fixed axes should generally be used when direct comparison of distributions is required.

#### Applications in omics data

**Transcriptomics**

Histograms can show the expression distribution of all genes in each sample. Similar distributions after suitable normalization may indicate broad comparability, whereas systematic shifts may suggest differences in library composition, normalization, RNA quality, sequencing depth, batch structure, or biological state.

Histograms can also display distributions of:

- raw or normalized counts;
- counts per million;
- transcripts per million;
- transformed expression values;
- log2 fold changes;
- test statistics;
- P values or adjusted P values;
- gene-level variance;
- transcript lengths or coverage.

**Single-cell transcriptomics**

The workflow can display distributions of:

- genes detected per cell;
- total counts or unique molecular identifiers per cell;
- mitochondrial read percentage;
- marker-gene expression;
- cluster-level expression summaries;
- cell-cycle scores;
- dimensional-reduction or model-derived scores.

Such distributions are useful for quality control, threshold selection, and comparison among cell populations or batches.

**Proteomics**

Histograms can display protein intensity, spectral count, peptide count, missingness-related summaries, fold change, sequence coverage, or protein-abundance distributions among samples.

Strong shifts or truncation may indicate differences in sample loading, normalization, detection limits, batch effects, or biological composition.

**Metabolomics and lipidomics**

The workflow can compare metabolite or lipid intensity distributions across samples, treatments, tissues, or analytical batches. It can also reveal skewness, detection-limit effects, zero inflation, and the effects of normalization or log transformation.

**Microbiome and metagenomics**

Histograms can display distributions of taxon abundance, ASV or OTU abundance, prevalence, sequencing depth, read count, gene-family abundance, pathway abundance, genome coverage, or sequence length.

Because microbiome abundance data are often sparse, zero-inflated, and compositional, distributional differences should not be interpreted without appropriate preprocessing and statistical analysis.

**Epigenomics and genomics**

Histograms can display DNA methylation levels, chromatin-accessibility scores, peak intensity, coverage depth, variant quality, allele frequency, sequence length, or genomic distance distributions.

**Experimental and phenotypic data**

Histograms can compare distributions of enzyme activity, metabolite production, fluorescence, absorbance, biomass, growth rate, concentration, physiological measurements, clinical indicators, or morphological traits across experimental groups.

#### Relationship to boxplots and violin plots

Histograms, boxplots, and violin plots all describe distributions, but they emphasize different aspects of the data.

A boxplot summarizes the distribution using a small number of statistics, commonly the median, quartiles, interquartile range, and potential outliers. It is compact and effective for comparing many groups but does not show detailed distributional shape.

A violin plot displays a mirrored density estimate and can reveal skewness, broad peaks, and multimodality. However, its appearance depends on the kernel-density bandwidth, and it does not directly show interval-level counts.

A histogram displays observations within explicit numerical intervals. It can reveal:

- local peaks;
- gaps;
- shoulders;
- asymmetry;
- long tails;
- truncation;
- multiple subpopulations;
- concentration near detection limits;
- the influence of binning.

Histograms generally provide more explicit distributional detail than boxplots and a more direct connection to observed counts than violin plots. However, histograms require more horizontal space and may be less compact when many groups are compared.

For comprehensive comparison, histograms or density curves may be used together with boxplots, violin plots, summary statistics, or formal distributional tests.

#### Complete analysis workflow

1. **Define the biological observation unit**  
    Determine whether each row represents a gene, protein, metabolite, taxon, ASV, OTU, cell, individual, sample-level measurement, experimental replicate, or another biological observation.
    
2. **Prepare the quantitative input table**  
    Organize the numerical variable, sample identifiers, group labels, and optional facet annotations into a tab-delimited table.
    
3. **Validate numerical measurements**  
    Check missing values, non-numeric entries, inconsistent units, duplicated observations, impossible values, and extreme measurements.
    
4. **Select the x-axis variable**  
    Choose the quantitative biological measurement whose distribution will be displayed.
    
5. **Define biological groups**  
    Select the sample, tissue, treatment, species, batch, time point, or other category used to divide observations into separate distributions.
    
6. **Choose the y-axis statistic**  
    Use Count to preserve raw observation numbers, Frequency to compare relative proportions, or Density to compare normalized distributional shapes.
    
7. **Choose the plot representation**  
    Display the results as a histogram, a binned line, a smooth density curve, or a combined histogram and line.
    
8. **Apply y-axis transformation when required**  
    Use raw, log2, or log10 y-axis values according to the magnitude and dynamic range of the calculated counts, frequencies, or densities.
    
9. **Add a constant before logarithmic transformation**  
    Specify a suitable value when zero-height bins are present. The selected constant should be reported because it affects the transformed scale.
    
10. **Apply a scale multiplier when needed**  
    Multiply frequencies by 100 to display percentages or use another scale factor appropriate for the intended units.
    
11. **Assign colors and category order**  
    Use consistent colors and biologically meaningful ordering for samples, groups, treatments, or tissues.
    
12. **Create facets when distributions overlap excessively**  
    Separate complex comparisons into panels and select fixed or free axis scales according to the analytical objective.
    
13. **Generate the histogram or distribution curve**  
    The workflow calculates the selected distribution statistics and maps them to bars, lines, or density curves.
    
14. **Inspect distributional characteristics**  
    Examine central tendency, spread, skewness, tail behavior, peaks, gaps, multimodality, shifts among groups, and possible outliers or technical artifacts.
    
15. **Export reproducible results**  
    Save the publication-ready figure, processed plotting data, distribution summaries, and reproducible analysis script.
    

#### Interpretation notes

Histogram shape depends on bin width, sample size, transformation, grouping, and the selected y-axis statistic. The same dataset may appear smooth, irregular, unimodal, or multimodal under different binning choices.

Count histograms should not be compared directly across groups with substantially different numbers of observations unless sample-size differences are biologically relevant. Frequency or density representations are generally more appropriate for comparing distributional shape across unequal groups.

Frequency and density are not interchangeable. Frequency represents the proportion of observations within an interval. Density is normalized by interval width so that the total area under the distribution equals 1.

A higher density value does not necessarily mean that a group contains more observations. It indicates that observations are more concentrated within that region of the x-axis.

Overlapping distributions do not prove that two groups are statistically equivalent. Similarly, a visible shift does not establish that the difference is statistically significant or biologically meaningful. Formal comparison may require tests of location, variance, distributional shape, or a statistical model accounting for covariates and experimental design.

For gene-expression data, similar global distributions do not guarantee that individual genes are unchanged. Two samples may have similar overall expression distributions while showing substantial gene-specific differences.

Conversely, global distribution shifts may reflect either biological changes or technical effects, including normalization method, sequencing depth, batch effects, missing-value handling, detection limits, or sample composition.

For omics data, observations are often dependent rather than independent. Genes may be co-regulated, proteins may belong to the same complexes, metabolites may share pathways, and microbial features are compositionally constrained. Distribution plots summarize the measurements but do not model these dependencies.

Kernel-density curves depend on the selected bandwidth. Excessive smoothing may conceal subpopulations, while insufficient smoothing may create artificial peaks. Density curves should therefore be interpreted together with histograms, sample size, and raw observations when possible.

Log transformation of y-axis statistics changes graphical scaling but does not transform the original biological measurements on the x-axis. This distinction should be reported clearly.

Histograms and distribution curves are effective for exploratory analysis, normalization assessment, quality control, sample comparison, and detection of global shifts. Biological conclusions should be supported by appropriate statistical testing, replicate structure, model diagnostics, and independent validation.

#### Required R packages and versions

| Package       |                Version |
| ------------- | ---------------------: |
| `dplyr`       |                `1.2.1` |
| `ggplot2`     |                `4.0.3` |
| `htmlwidgets` |                `1.6.4` |
| `ImageGP`     |                `0.2.1` |
| `reshape2`    |                `1.4.5` |

#### Original peer-reviewed paper(s)

- [Chen et al. (2024), ImageGP 2 for enhanced data visualization and reproducible analysis in biomedical research](https://doi.org/10.1002/imt2.5)


### EulerDiagrams plot

#### Official access link

<https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MjM='>

#### Core function description

Euler Diagram is an ImageGP tool for visualizing shared, unique, nested, and mutually exclusive biological feature sets. It is closely related to a Venn diagram and can be used to compare genes, transcripts, proteins, metabolites, microbial taxa, species, pathways, miRNAs, sequence variants, amplicon sequence variants (ASVs), operational taxonomic units (OTUs), or other biological entities across lists, samples, groups, methods, or experimental conditions.

Each closed shape represents one biological set. Non-overlapping regions represent features unique to a set, whereas overlapping regions represent features shared by two or more sets. One set may also be drawn completely inside another when all of its features are contained within the larger set.

The main distinction between an Euler diagram and a conventional Venn diagram is that an Euler diagram displays only the set relationships that actually occur in the supplied data. Intersections with a count of zero do not need to be represented. When two sets share no features, they can be drawn as separate regions rather than as overlapping circles containing a zero-valued intersection.

This omission of empty intersections reduces unused space and simplifies the figure, particularly when the data contain mutually exclusive groups, nested sets, or only a small number of nonzero intersections.

Euler diagrams also aim to represent set and intersection sizes through region area. Larger sets are generally displayed using larger circles, ellipses, or polygons, and larger intersections occupy correspondingly larger overlapping regions. This area-based representation provides a more quantitative visual summary than a standard Venn diagram in which circle size and overlap geometry may be largely schematic.

For example, when comparing genes detected in several tissues, a large circle may indicate a tissue containing many detected genes, whereas a small overlapping region may indicate that only a limited number of genes are shared. When comparing microbial taxa among environments, separate circles indicate groups with no shared taxa, while nested regions may indicate that the taxa observed in one environment are entirely contained within another.

The workflow is useful for:

- identifying features shared among biological groups;
- retrieving features specific to one sample, condition, tissue, or method;
- visualizing inclusion or subset relationships;
- displaying mutually exclusive biological sets;
- comparing the relative sizes of feature lists;
- summarizing agreement among analytical methods or databases;
- communicating biologically meaningful overlap without displaying impossible or empty intersections.

Euler diagrams are generally most interpretable for a small number of sets. As the number of sets increases, it may become difficult or mathematically impossible to represent every intersection accurately using simple circles or ellipses. For comparisons involving many sets, an UpSet plot is usually clearer.

The tool summarizes supplied set membership and does not test whether an observed overlap is statistically greater or smaller than expected by chance. Statistical evaluation requires a separate method, such as a hypergeometric test, Fisher’s exact test, permutation test, or enrichment model with an explicitly defined background universe.

Users should standardize feature identifiers across all sets. Differences in gene symbols, protein accession versions, metabolite names, taxonomic levels, capitalization, synonyms, annotation databases, or preprocessing criteria may generate artificial set-specific or shared features.

#### Statistical model or algorithmic principle

Let the biological sets be:



$$
A_1,A_2,\ldots,A_m
$$
Each set contains a collection of distinct biological feature identifiers. The workflow calculates the sizes of the individual sets and their observed intersections.

For two sets, (A) and (B):

- ($A \cap B$) represents features shared by both sets;
- ($A \setminus B$) represents features specific to (A);
- ($B \setminus A$) represents features specific to (B);
- ($A \cup B$) represents all distinct features occurring in either set.

If:



$$
|A \cap B|=0
$$
the sets have no shared features and may be drawn as non-overlapping regions.

If:

  

$$
A \subseteq B
$$
all features in (A) are also present in (B), and the region representing (A) may be drawn completely inside the region representing (B).

For three or more sets, the workflow calculates the counts of all supplied or observed set combinations. Unlike a complete Venn diagram, an Euler diagram does not require every theoretically possible intersection to appear in the figure.

For example, if three sets (A), (B), and (C) contain no three-way shared features:



$$
|A \cap B \cap C|=0 
$$
the central three-way intersection can be omitted. The diagram only needs to represent the pairwise or individual regions that have nonzero counts.

The plotting algorithm searches for a geometric arrangement in which the areas of the sets and intersections approximate the supplied counts or percentages. Depending on the selected algorithm and the complexity of the set relationships, the fitted shapes may be circles, ellipses, or more flexible regions.

Ideally, the area assigned to a set or intersection is proportional to its corresponding value:



$$
\text{Area}(R_i)\propto n_i  
$$
where ($R_i$) is a plotted region and ($n_i$) is the supplied count or percentage.

However, exact area proportionality may not always be geometrically achievable, especially when several sets have complex or contradictory intersection patterns. The resulting layout may therefore be an optimized approximation. Numerical labels and exported intersection tables should be used for exact quantitative interpretation.

Duplicate identifiers within the same set are normally treated as one set member unless counts have already been summarized in the input table.

The tool models only set membership and region size. It does not account for expression abundance, effect size, fold change, statistical significance, phylogenetic distance, functional similarity, or biological causality.

#### Relationship to Venn diagrams

Euler diagrams and Venn diagrams both visualize relationships among sets, but they differ in several important ways.

**Representation of possible intersections**

A complete Venn diagram represents every theoretically possible intersection among the displayed sets, including intersections whose count is zero.

An Euler diagram represents only the intersections that occur in the supplied data. Empty intersections can be omitted.

**Representation of set size**

In many conventional Venn diagrams, circle size is schematic and may not correspond to the number of features in the set.

In an area-proportional Euler diagram, larger regions generally represent larger sets, and overlapping areas are fitted to reflect intersection sizes.

**Use of space**

Venn diagrams may reserve space for empty or biologically impossible intersections.

Euler diagrams omit these regions when the data allow, producing a more compact layout.

**Subset relationships**

Euler diagrams can naturally represent one set inside another when one biological set is a subset of another.

A conventional Venn diagram may still draw all sets as similarly sized overlapping circles, making such inclusion relationships less obvious.

**Interpretability**

Venn diagrams are useful for simple, schematic comparisons and for emphasizing all possible set combinations.

Euler diagrams are useful when actual set sizes, zero intersections, mutually exclusive groups, or nested relationships are important to the biological interpretation.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this workflow when the biological objective is to compare shared, unique, nested, or mutually exclusive biological feature sets across lists, samples, groups, methods, or experimental conditions.

Typical applications include:

- comparing genes expressed in different tissues;
- identifying common and tissue-specific transcripts;
- comparing proteins detected by multiple proteomic methods;
- comparing metabolites among treatments or organs;
- identifying shared and environment-specific microbial taxa;
- comparing ASVs or OTUs across sample groups;
- comparing variants identified by different variant callers;
- assessing overlap among candidate-gene lists;
- comparing biomarkers reported by different studies;
- evaluating agreement among databases or annotation tools;
- comparing differential genes from multiple contrasts;
- visualizing core and condition-specific pathway sets;
- showing that one biological feature list is fully contained within another;
- showing that two groups contain no shared features.

The input should provide either:

- biological feature identifiers together with their corresponding set membership; or
- precomputed intersection labels and counts.

All feature lists should use stable and compatible identifiers and comparable filtering criteria.

Accepted input format:

- **XLSX** — An Excel workbook containing an Euler-diagram input table in a single worksheet.
* **TXT/TSV** — A tab-delimited text file containing biological feature identifiers organized by group, condition, treatment, dataset, or analytical method.

System demonstration files:

**Demo 1: Simulated data for an Euler diagram**

[Download `system_file/euler/text_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/euler/text_Demo1.txt)

**Demo 2: Euler diagram showing subset relationships and zero intersections among groups**

[Download `system_file/euler/text_Demo2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/euler/text_Demo2.txt)

The main outputs include:

- an Euler diagram showing the observed set relationships;
- individual set sizes;
- nonzero intersection sizes;
- unique-region counts;
- subset or inclusion relationships;
- mutually exclusive set relationships;
- counts or percentages displayed within the corresponding regions;
- supporting intersection summaries;
- a reproducible plotting script.

When the input contains individual feature identifiers rather than summarized counts, the workflow may also output membership tables listing the genes, proteins, metabolites, taxa, ASVs, OTUs, variants, or other features assigned to each region.

#### Key biological and graphical parameters

- **Column containing all items** — Select the column containing biological feature identifiers, such as gene IDs, transcript IDs, protein accessions, metabolite names, taxonomic identifiers, ASV IDs, OTU IDs, variant IDs, pathway names, or other stable feature labels.
    
    This parameter is used when set membership is derived from an item-level input table. Identifiers should be non-empty, consistently formatted, and comparable across all sets.
    
- **Intersection** — Select the column defining the set or intersection represented by each row.
    
    Depending on the input structure, values may indicate:
    
    - a single set, such as `A`;
    - a pairwise intersection, such as `A&B`;
    - a higher-order intersection, such as `A&B&C`;
    - another explicit encoding of the sets involved.
    
    The intersection labels must follow a consistent convention so that the workflow can distinguish individual sets from shared regions.
    
- **Count** — Select the numerical column containing the size of each set or intersection.
    
    The count may represent the number of genes, proteins, metabolites, taxa, variants, ASVs,  OTUs, pathways, or other biological features assigned to the corresponding region.
    
    Counts should be non-negative. A count of zero indicates that the corresponding  intersection is empty and may be omitted from the Euler diagram.
    
- **Plot type** — Select whether region labels display absolute counts or relative percentages.
    
    - `Counts` displays the number of biological features assigned to each region.
    - `Percent` displays the relative proportion represented by each region.
    
    Default: `Counts`.
    
    Percentages should be interpreted according to the denominator used by the workflow or  supplied table. The denominator may be the union of all displayed sets or another predefined total and should be reported explicitly.
    
- **Line type** — Select the border style used for set boundaries.
    
    Available choices include:
    
    - `No line`;
    - `Solid`;
    - `Dashed`;
    - `Dotted`;
    - `Dot-dash`;
    - `Long-dash`;
    - `Two-dash`.
    
    Default: `Solid`.
    
    Line type is a graphical setting and does not alter set membership, intersection counts, or region geometry.

#### Common Euler-diagram patterns

**Partially overlapping sets**

Two or more regions overlap, indicating that some features are shared while others remain specific to each set.

For example, two tissues may contain a common group of expressed genes together with tissue-specific genes.

**Mutually exclusive sets**

Two regions do not overlap, indicating that their intersection count is zero.

For example, two analytical methods may identify completely distinct candidate sets, or two environments may contain no shared taxa after the applied filtering criteria.

**Subset or nested relationship**

One region lies entirely inside another, indicating that all members of the smaller set are contained within the larger set.

For example, all experimentally validated proteins may be contained within a larger computationally predicted protein set.

**Multiple nonzero intersections with omitted empty regions**

Several sets may have pairwise intersections but no higher-order intersection. The Euler diagram displays the observed pairwise overlaps while omitting the nonexistent central intersection.

**Area-proportional comparison**

Larger circles or regions indicate sets with more biological features. Larger overlapping regions indicate larger intersections.

Area should be treated as an approximate quantitative encoding unless the plotting algorithm reports an exact area fit.

#### Complete analysis workflow

1. **Define the biological sets**  
    Determine which samples, tissues, treatments, methods, environments, databases, or experimental conditions will be compared.
    
2. **Prepare feature identifiers or summarized intersections**  
    Supply either item-level feature membership or precomputed set and intersection counts.
    
3. **Standardize biological identifiers**  
    Harmonize gene symbols, protein accessions, metabolite names, taxonomic levels, ASV or OTU identifiers, variant representations, and annotation versions across all sets.
    
4. **Validate the input table**  
    Check required columns, missing values, duplicated records, invalid counts, inconsistent intersection labels, and incompatible identifiers.
    
5. **Construct individual sets**  
    When item-level data are supplied, convert each group or condition into a set of unique biological identifiers.
    
6. **Calculate set and intersection sizes**  
    Determine the numbers of features unique to each set and shared by each observed set combination.
    
7. **Identify zero intersections**  
    Detect set combinations containing no features. These empty intersections can be omitted from the Euler layout.
    
8. **Identify subset relationships**  
    Determine whether one set is entirely contained within another and represent this relationship using nested regions when geometrically appropriate.
    
9. **Choose counts or percentages**  
    Display either absolute feature numbers or relative percentages according to the biological objective.
    
10. **Fit the Euler geometry**  
    Arrange circles, ellipses, or other regions so that the topology reflects the observed intersections and the region areas approximate the supplied values.
    
11. **Apply the selected border style**  
    Draw set boundaries using the selected line type without changing the underlying geometry.
    
12. **Generate the Euler diagram**  
    Display unique regions, nonzero intersections, mutually exclusive relationships, nested sets, and the corresponding counts or percentages.
    
13. **Inspect geometric fit and labels**  
    Confirm that the displayed topology matches the input data and use numerical labels rather than visual area alone for exact comparison.
    
14. **Export reproducible results**  
    Save the publication-ready figure, set summaries, intersection table, optional feature-membership lists, and reproducible plotting script.
    

#### Interpretation notes

A larger Euler region generally represents a larger biological set, and a larger overlapping area generally represents a larger intersection. However, exact area proportionality may not be achievable for complex set relationships. Counts or percentages printed in the regions should therefore be treated as the authoritative values.

The absence of an overlapping region indicates that the corresponding intersection is zero in the supplied data. It does not prove that the biological groups can never share features under another detection threshold, annotation database, taxonomic level, or experimental design.

A non-overlapping Euler layout can arise from biological specificity, but it may also result from:

- inconsistent feature identifiers;
- different annotation releases;
- detection limits;
- sequencing depth;
- missing values;
- different significance thresholds;
- taxonomic-resolution differences;
- database coverage;
- sample-size differences;
- preprocessing or filtering choices.

A nested region indicates a subset relationship in the supplied feature lists. It does not by itself demonstrate developmental origin, regulatory dependence, functional containment, or causal hierarchy.

For microbial data, the presence or absence of a taxon, ASV, or OTU depends on abundance and prevalence thresholds. For transcriptomic, proteomic, metabolomic, and epigenomic data, set membership similarly depends on detection thresholds, normalization, significance criteria, missing-value handling, and identifier mapping.

Counts and percentages answer different questions. Counts show the absolute number of features, while percentages show relative contribution. Percentage labels should not be interpreted without knowing the denominator.

Euler diagrams are most effective for a limited number of sets with relatively simple overlap structures. When many sets or intersections are involved, an UpSet plot should be considered because it represents complex intersection structures more explicitly.

The Euler diagram summarizes the supplied biological feature sets. It does not establish statistical enrichment, biological importance, functional activity, causal relationships, or molecular mechanism. Important shared or unique features should be evaluated using quantitative measurements, statistical testing, functional annotation, external datasets, and experimental validation.

#### Required R packages and versions

| Package   |                Version |
| --------- | ---------------------: |
| `eulerr`  | `7.0.2` |
| `ImageGP` |                `0.2.1` |

#### Original peer-reviewed paper(s)

- [Lex et al. (2014), UpSet: visualization of intersecting sets](https://doi.org/10.1109/TVCG.2014.2346248)
- [Yang et al. (2024), Visualizing set relationships: EVenn's comprehensive approach to Venn diagrams]([https://doi.org/10.1002/imt2.184](https://doi.org/10.1002/imt2.184).)
- [Chen et al. (2024), ImageGP 2 for enhanced data visualization and reproducible analysis in biomedical research](https://doi.org/10.1002/imt2.5)



### Non-classical venn

#### Official access link

[https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'Mjc='](https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'Mjc=')

#### Core function description

Non-classical Venn diagram is an ImageGP tool based on the R package `Vennerable` for visualizing shared and unique biological features across multiple lists, groups, samples, analytical methods, or experimental conditions.

Its biological purpose is similar to that of conventional Venn diagrams, Euler diagrams, Flower plots, and UpSet plots: it summarizes which features are unique to individual sets and which are shared by two or more sets. The compared features may include genes, transcripts, proteins, metabolites, microbial taxa, species, pathways, miRNAs, sequence variants, amplicon sequence variants (ASVs), operational taxonomic units (OTUs), biomarkers, or other biological entities.

Unlike a conventional Venn diagram, which usually uses overlapping circles or ellipses, the `Vennerable` workflow supports several non-classical geometric layouts. Sets may be represented using ellipses, circles, squares, triangles, rectangles, polygons, or specialized layouts such as Chow–Ruskey, Edwards, and Battle diagrams.

These alternative layouts are useful because circular Venn diagrams become increasingly difficult to construct and interpret as the number of sets increases. Some set relationships cannot be represented clearly using simple circles without distorted shapes, crowded labels, very small regions, or ambiguous intersections. Non-classical layouts use different geometries to reserve space for a larger number of possible intersections and may provide a more structured representation of complex set relationships.

For example:

- a triangle-based layout can represent several sets using intersecting triangular regions;
- an Edwards layout uses rectangular or symmetric geometric subdivisions to display higher-order intersections;
- a Chow–Ruskey layout uses polygonal or symmetric regions to represent all possible intersections among several sets;
- square or rectangular layouts may provide clearer boundaries and more usable label space than circular layouts;
- a Battle layout offers another geometric arrangement for complex set combinations.

The tool can be used to compare genes expressed in different tissues, proteins identified by several experimental platforms, metabolites detected under multiple treatments, microbial taxa observed across habitats, variants called by different software tools, or candidate features reported by multiple studies.

Non-classical Venn diagrams are particularly useful when the primary objective is to display the complete logical structure of set membership rather than to preserve familiar circular geometry. They can show individual sets, pairwise intersections, higher-order intersections, and features shared by all displayed sets.

However, alternative geometry does not automatically guarantee better interpretability. A mathematically complete diagram may still contain many small or irregular regions, especially when several sets are included. The most appropriate visualization depends on the actual intersection structure, the number of nonzero regions, the distribution of intersection sizes, and the intended biological message.

For this reason, Venn-type visualizations are often best evaluated empirically. The same data may be displayed using circles, ellipses, triangles, squares, Edwards layouts, Euler diagrams, or UpSet plots. Generating several candidate layouts allows users to determine which representation most clearly reveals dominant intersections, unique groups, subset relationships, or method agreement.

The final visualization should be selected according to readability and biological interpretation rather than novelty of shape. A familiar circular Venn diagram may be best for two or three simple sets, a non-classical Venn layout may better display four or more complete set combinations, an Euler diagram may be more compact when many intersections are empty, and an UpSet plot is usually preferable when the number of sets or intersections becomes large.

The tool is descriptive. It summarizes the supplied set membership but does not test whether an observed overlap is biologically or statistically significant. Formal evaluation requires a separate statistical method, such as a hypergeometric test, Fisher’s exact test, permutation test, or enrichment model with an explicitly defined background universe.

Users should standardize feature identifiers and preprocessing criteria across all sets. Differences in gene symbols, accession versions, taxonomic levels, metabolite naming, capitalization, database releases, significance thresholds, or filtering procedures may create artificial shared or set-specific features.

#### Statistical model or algorithmic principle

Let the supplied biological sets be:


$$
A_1,A_2,\ldots,A_m  
$$
Each biological feature is classified according to whether it is present or absent in each set. Its membership can be represented by a binary vector:



$$
(z_1,z_2,\ldots,z_m)  
$$
where:



$$
z_i =  
\begin{cases}  
1, & \text{if the feature is present in set } A_i \\  
0, & \text{if the feature is absent from set } A_i  
\end{cases}  
$$
Features with the same binary membership vector belong to the same exclusive intersection.

For example, for four sets (A), (B), (C), and (D):

- ((1,0,0,0)) represents features unique to (A);
- ((1,1,0,0)) represents features shared by (A) and (B), but absent from (C) and (D);
- ((1,1,1,0)) represents features shared by (A), (B), and (C), but absent from (D);
- ((1,1,1,1)) represents features shared by all four sets.

For (m) sets, there are up to:



$$
2^m-1
$$
non-empty membership combinations, excluding the region outside all sets.

The number of possible regions therefore increases rapidly with the number of sets:

- two sets allow up to 3 non-empty regions;
- three sets allow up to 7;
- four sets allow up to 15;
- five sets allow up to 31;
- six sets allow up to 63.

This combinatorial growth explains why classical circular Venn diagrams become difficult to construct and read when many sets are included.

The `Vennerable` package provides different geometric layouts for representing these membership combinations. The selected layout determines the shapes and spatial arrangement of the sets, but it does not change the underlying feature membership or intersection counts.

Unlike an area-proportional Euler diagram, a non-classical Venn diagram is primarily intended to represent the logical existence of all possible intersections. Region area is not necessarily proportional to the number of biological features in that region. A visually large region may contain few features, while a narrow region may contain many.

Exact interpretation should therefore rely on numerical labels and exported membership tables rather than apparent region area.

Duplicate identifiers within one set are generally treated as a single set member unless the workflow explicitly uses pre-aggregated counts. The workflow evaluates presence and absence only. It does not model expression level, abundance, effect size, statistical significance, functional similarity, or causal relationships.

#### Relationship to other set visualizations

Non-classical Venn diagrams belong to the same broad family of set-overlap visualizations as classical Venn diagrams, Euler diagrams, Flower plots, and UpSet plots, but each representation emphasizes different properties.

**Classical Venn diagram**

A classical Venn diagram usually uses overlapping circles or ellipses and is most intuitive for two or three sets. It is familiar and visually simple, but it becomes crowded when more sets are included.

**Non-classical Venn diagram**

A non-classical Venn diagram uses triangles, squares, rectangles, polygons, or specialized symmetric layouts to represent more possible set combinations. It is useful when users want to preserve a complete Venn structure but classical circles are insufficient.

**Euler diagram**

An Euler diagram displays only intersections that actually occur. Zero-valued intersections may be omitted, and region area may be fitted approximately to set or intersection size. It is often more compact when the data contain many empty intersections or clear subset relationships.

**Flower plot**

A Flower plot usually emphasizes one central shared set and several surrounding group-specific sets. It is effective for showing core and unique features but does not represent all higher-order intersection combinations among peripheral groups.

**UpSet plot**

An UpSet plot represents intersections using a point matrix and bars. It is generally the clearest option for many sets or many nonzero intersections and allows exact comparison of intersection sizes, although it is less pictorial than Venn-type diagrams.

No single visualization is optimal for every dataset. Users should consider:

- the number of sets;
- the number of nonzero intersections;
- whether empty intersections need to be shown;
- whether exact intersection-size comparison is important;
- whether subset relationships are present;
- whether a familiar pictorial representation is preferred;
- how much space is available for labels;
- whether the figure is intended for exploration, presentation, or publication.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to compare shared and unique biological features across multiple lists, samples, methods, tissues, groups, or experimental conditions and when alternative Venn geometries may provide a clearer representation than conventional circles.

Typical applications include:

- comparing genes expressed across several tissues or developmental stages;
- identifying common and tissue-specific transcripts;
- comparing proteins detected by multiple proteomic methods;
- comparing metabolites among tissues, treatments, or analytical platforms;
- identifying core and group-specific microbial taxa;
- comparing ASVs or OTUs across environments or host groups;
- comparing variants detected by different variant-calling tools;
- assessing agreement among gene-prediction or annotation methods;
- comparing differential genes, proteins, metabolites, or modified genes from multiple contrasts;
- comparing candidate biomarkers from several studies;
- comparing pathways, functional categories, or disease-associated feature lists;
- visualizing high-order intersections involving four or more sets;
- testing which Venn-type layout most clearly communicates the observed overlap pattern.

The input should contain stable biological feature identifiers and clearly defined set membership. All sets should use compatible identifiers, annotation versions, taxonomic levels, and filtering criteria.

Accepted input format:

- **TXT/TSV** — A tab-delimited text file containing biological feature identifiers and their corresponding sets, samples, groups, tools, or experimental conditions.
- **XLSX** — An Excel workbook containing a biological feature table in a single worksheet.


System demonstration files:

**Demo 1: Simulated feature sets displayed using a triangular layout**

[Download `system_file/venn2/text_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/venn2/text_Demo1.txt)

**Demo 2: Simulated feature sets displayed using an Edwards rectangular layout**

[Download `system_file/venn2/text_Demo2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/venn2/text_Demo2.txt)

The main outputs include:

- a non-classical Venn diagram using the selected geometric layout;
- counts for unique and shared regions;
- pairwise and higher-order intersection summaries;
- membership tables listing features in each intersection;
- lists of features unique to individual sets;
- lists of features shared by selected combinations of sets;
- a processed plotting table;
- a reproducible analysis script.

The feature-membership tables should be treated as the authoritative output for downstream biological interpretation, especially when regions are small, irregular, or difficult to compare visually.

#### Key biological and graphical parameters

- **Column containing all items** — Select the column containing the biological feature identifiers used to construct the sets.
    
    Examples include:
    
    - gene IDs;
    - transcript IDs;
    - protein accessions;
    - metabolite names or identifiers;
    - microbial taxon names;
    - species identifiers;
    - ASV IDs;
    - OTU IDs;
    - variant identifiers;
    - pathway names;
    - biomarker identifiers.
    
    Identifiers should be stable, non-empty, consistently formatted, and comparable across the selected sets. Duplicate entries within one set should be checked and handled appropriately.
    
- **Venn type** — Select the geometric layout used to represent the sets and their intersections.
    
    Available choices include:
    
    - `Ellipses`;
    - `Circles`;
    - `Squares`;
    - `Chow_Ruskey`;
    - `Triangles`;
    - `Edwards`;
    - `Battle`.
    
    Default: `Ellipses`.
    
    The selected layout changes the geometry and visual arrangement of the diagram but does not alter the underlying set membership or intersection counts.

#### Interpretation of available Venn layouts

**Ellipses**

Elliptical layouts extend the familiar circular Venn representation and may provide additional flexibility for arranging several overlapping sets. They are visually familiar but can still produce narrow or crowded intersections.

**Circles**

Circular layouts are the most intuitive and are generally suitable for a small number of sets with simple overlap patterns. They may not represent all higher-order intersections clearly when many sets are included.

**Squares**

Square or rectangular set boundaries provide straight edges and larger labelable regions. They may improve the readability of some intersection structures but can appear less biologically familiar than circular diagrams.

**Triangles**

Triangular layouts use intersecting triangles to represent set membership. They can provide a distinct spatial arrangement for several sets and may make some high-order intersections easier to locate.

**Chow–Ruskey**

The Chow–Ruskey layout is designed to provide a symmetric Venn representation for multiple sets using non-circular geometry. It can display complete intersection structures that are difficult to represent using simple circles.

**Edwards**

The Edwards layout uses highly symmetric rectangular or curved arrangements to represent all possible intersections among several sets. It is mathematically structured and can be useful for higher-order Venn diagrams, although the biological interpretation may initially be less intuitive.

**Battle**

The Battle layout provides another non-classical arrangement for representing multiple intersecting sets. Its usefulness depends on the number of sets and the distribution of nonzero intersection counts.

The names of these layouts refer to geometric construction methods rather than different biological or statistical analyses.

#### Selecting an appropriate layout

The suitability of a Venn layout cannot always be predicted from the input table alone. Two datasets containing the same number of sets may have very different intersection structures.

A useful evaluation strategy is to generate several candidate plots and inspect:

- whether the largest intersections are visually apparent;
- whether important unique regions are easy to locate;
- whether labels can be placed without overlap;
- whether small intersections remain visible;
- whether the all-set intersection is easy to identify;
- whether the layout reflects the main biological comparison;
- whether readers can understand the set boundaries without extensive explanation.

For simple two- or three-set comparisons, circles or ellipses are usually sufficient.

For four or more sets, triangles, squares, Chow–Ruskey, Edwards, or Battle layouts may provide clearer representation of all possible combinations.

When many possible intersections have zero counts, an Euler diagram may avoid unnecessary regions and produce a more compact figure.

When exact intersection sizes are the main concern or when many sets are compared, an UpSet plot is generally easier to read than any Venn-style geometry.

It is often reasonable to generate more than one representation during exploratory analysis and retain the layout that most clearly communicates the biological pattern. However, visual preference should not override accurate labeling or complete reporting of intersection counts.

#### Complete analysis workflow

1. **Define the biological comparison**  
    Determine which samples, tissues, treatments, methods, environments, databases, studies, or experimental conditions will be represented as sets.
    
2. **Prepare the feature table**  
    Organize stable biological identifiers and their set membership in a tab-delimited input file.
    
3. **Standardize biological identifiers**  
    Harmonize gene symbols, transcript IDs, protein accessions, metabolite names, taxonomic levels, ASV or OTU identifiers, variant formats, and annotation versions across all sets.
    
4. **Validate the input data**  
    Check missing identifiers, duplicated entries, inconsistent set labels, incompatible identifier systems, and inappropriate filtering differences.
    
5. **Construct individual feature sets**  
    Convert each selected sample, group, method, or condition into a set of unique biological identifiers.
    
6. **Calculate membership combinations**  
    Determine whether each feature is present or absent in each set and assign it to the corresponding exclusive intersection.
    
7. **Calculate intersection counts**  
    Count the numbers of features unique to individual sets and shared by each pairwise or higher-order set combination.
    
8. **Select a Venn layout**  
    Choose ellipses, circles, squares, Chow–Ruskey, triangles, Edwards, or Battle geometry.
    
9. **Generate the non-classical Venn diagram**  
    Map the calculated intersections to the regions defined by the selected layout and display the corresponding counts.
    
10. **Inspect region visibility and label placement**  
    Check whether important intersections are visible, labels are readable, and the set boundaries can be interpreted correctly.
    
11. **Compare alternative layouts when necessary**  
    Generate additional Venn types when the initial geometry produces crowded, narrow, or ambiguous regions.
    
12. **Consider alternative set visualizations**  
    Use an Euler diagram when many intersections are empty or an UpSet plot when many sets and intersections need to be compared quantitatively.
    
13. **Export feature membership results**  
    Save the identifiers assigned to each unique and shared region for downstream functional analysis or experimental validation.
    
14. **Export reproducible results**  
    Save the publication-ready figure, intersection summary, feature-membership tables, and reproducible plotting script.
    

#### Interpretation notes

A non-classical Venn diagram changes the geometry of the visualization, not the biological meaning of the intersections. A region still represents the features belonging to the exact set combination indicated by its boundaries.

Region size is generally not proportional to the number of features. Users should not infer that a visually large triangle, rectangle, or polygon contains more genes or taxa than a smaller region unless the layout explicitly supports area-proportional representation.

The exact intersection counts and exported membership tables should be used for quantitative interpretation.

A mathematically complete Venn diagram may display zero-valued intersections because it reserves a region for every theoretically possible set combination. This differs from an Euler diagram, which may omit empty intersections.

As the number of sets increases, the number of possible regions grows exponentially. A diagram may therefore be mathematically correct but visually difficult to interpret. Showing every possible intersection is not always the same as communicating the data effectively.

Different layouts may emphasize different visual patterns even when they represent identical membership data. Users should avoid selecting a layout solely because it appears more symmetric or visually attractive. The selected figure should make the biologically important intersections easy to identify and should retain readable numerical labels.

Apparent set-specific features may result from inconsistent identifiers, annotation differences, detection thresholds, sequencing depth, missing values, statistical cutoffs, or preprocessing choices.

For microbial datasets, set membership depends on the selected taxonomic level and abundance or prevalence thresholds. For transcriptomic, proteomic, metabolomic, and epigenomic datasets, membership depends on normalization, detection thresholds, significance criteria, missing-value handling, and database mapping.

Shared features may represent conserved, reproducible, core, or commonly detected biological components. Unique features may indicate condition-specific candidates, method-specific detections, biological specialization, or technical differences. These alternatives require further evaluation.

A non-classical Venn diagram does not establish statistical enrichment, functional importance, biological causality, or molecular mechanism. Important intersections should be examined using quantitative measurements, appropriate statistical tests, functional annotation, external datasets, and experimental validation.

#### Required R packages and versions

| Package      |                Version |
| ------------ | ---------------------: |
| `ImageGP`    |                `0.2.1` |
| `Vennerable` | `3.1.0.9000` |

#### Original peer-reviewed paper(s)

- [Lex et al. (2014), UpSet: visualization of intersecting sets](https://doi.org/10.1109/TVCG.2014.2346248)
- [Yang et al. (2024), Visualizing set relationships: EVenn's comprehensive approach to Venn diagrams]([https://doi.org/10.1002/imt2.184](https://doi.org/10.1002/imt2.184).)
- [Chen et al. (2024), ImageGP 2 for enhanced data visualization and reproducible analysis in biomedical research](https://doi.org/10.1002/imt2.5)



### PCA analysis

#### Official access link

<https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MzM='>

#### Core function description

PCA and PCoA analysis is an ImageGP tool for dimensionality reduction, sample-level quality assessment, and exploration of dominant variation in high-dimensional biological data.

High-throughput biological datasets commonly contain hundreds to millions of correlated variables. Examples include gene-expression matrices, protein-abundance tables, metabolite profiles, microbial taxon or OTU/ASV abundance tables, epigenomic measurements, phenotypic traits, and quantitative experimental results. Direct visualization of these high-dimensional matrices is difficult because each sample is described by many partially redundant features.

Principal Component Analysis (PCA) transforms the original correlated variables into a smaller number of mutually orthogonal principal components. Each principal component is a linear combination of the original features. The first principal component, PC1, explains the largest possible amount of variation in the processed data; PC2 explains the largest remaining variation while remaining orthogonal to PC1; subsequent components explain progressively smaller proportions of the remaining variance.

The first several principal components can therefore provide a compact representation of the dominant structure in the original matrix. This representation may be used for:

- exploratory visualization of sample relationships;
- detection of outlying or potentially mislabeled samples;
- assessment of biological replicate consistency;
- identification of treatment-, tissue-, genotype-, phenotype-, or disease-associated variation;
- evaluation of batch effects and other technical structure;
- visualization of global omics profiles;
- removal of redundant linear information;
- feature extraction before clustering, classification, regression, or other machine-learning analyses.

PCA is sometimes described as a noise-reduction method. More precisely, PCA orders variation from larger to smaller components. Retaining only the leading components can reduce low-variance technical noise and redundant information when the biologically relevant structure is concentrated in those components. However, PCA does not automatically distinguish biological signal from noise. A batch effect may dominate PC1, while a biologically important but subtle signal may occur in a later component. Component selection should therefore be based on explained variance, sample metadata, loading patterns, validation performance, and the downstream objective rather than on component order alone.

In omics analysis, PCA is commonly used to determine whether samples with similar molecular profiles cluster together in the reduced-dimensional space. Each point usually represents one sample, while its position is determined by its scores on selected principal components, commonly PC1 and PC2.

Sample metadata can be mapped to point color, shape, size, label, or confidence ellipse. This allows users to investigate whether sample distribution is associated with:

- treatment or control status;
- tissue or organ;
- developmental stage;
- disease state;
- genotype or variety;
- sex, age, or phenotype;
- sequencing batch;
- experimental platform;
- sampling site;
- time point;
- environmental condition;
- other biological or technical variables.

For example, 
* if samples primarily separate by sequencing batch rather than treatment, batch-related variation may be stronger than the biological contrast of interest. 
* If biological replicates from the same condition are widely dispersed, users should examine sample quality, heterogeneity, metadata accuracy, normalization, and possible outliers. 
* If treatment groups separate along PC1 or PC2, this suggests that the treatment is associated with a major source of global variation, but the plot alone does not establish statistical significance or causality.

PCA can be applied to many types of quantitative biological matrices, including:

- gene or transcript expression;
- protein or peptide abundance;
- metabolite or lipid abundance;
- microbial species, genus, ASV, OTU, gene-family, or pathway abundance;
- DNA methylation;
- chromatin accessibility;
- copy-number variation;
- morphological and agronomic traits;
- biochemical and physiological measurements;
- enzyme activity and fermentation parameters;
- clinical and experimental measurements.

For microbial community and ecological data, users often calculate sample-to-sample dissimilarities such as Bray–Curtis, Jaccard, UniFrac, or other non-Euclidean measures. Ordination of such a distance matrix is Principal Coordinates Analysis (PCoA), not classical PCA. 

#### Statistical model or algorithmic principle

##### Principal Component Analysis

Let the processed biological data matrix be:



$$
X \in \mathbb{R}^{n \times p}
$$
where:

- (n) is the number of samples;
- (p) is the number of genes, proteins, metabolites, taxa, or other features;
- each row represents one sample;
- each column represents one quantitative biological feature.

The variables are first centered:


$$
X_c = X-\mathbf{1}\boldsymbol{\mu}^{T} 
$$
where ($\boldsymbol{\mu}$) contains the feature means.

When feature scales differ substantially, the columns may additionally be standardized:


$$
z_{ij} = 
\frac{x_{ij}-\mu_j}{s_j}  
$$
where ($s_j$) is the standard deviation of feature ($j$).

PCA identifies orthogonal loading vectors:



$$
\mathbf{v}_1,\mathbf{v}_2,\ldots,\mathbf{v}_k  
$$
that maximize the variance of the projected data.

The score of sample ($i$) on principal component ($k$) is:

  

$$
t_{ik}=X_{c,i}\mathbf{v}_k  
$$
The first loading vector is selected to maximize:



$$
\operatorname{Var}(X_c\mathbf{v}_1)  
$$
subject to:



$$
|\mathbf{v}_1|=1 
$$
Subsequent loading vectors maximize the remaining variance while being orthogonal to the preceding vectors.

PCA is commonly calculated using singular value decomposition:

 

$$
X_c=U\Sigma V^T
$$
where:

- the columns of (V) are feature loading vectors;
- ($U\Sigma$) contains sample scores;
- squared singular values are related to the variance explained by each component.

The proportion of variance explained by component (k) is:



$$
R_k^2 = 
\frac{\lambda_k}  
{\sum_{j=1}^{r}\lambda_j}  
$$
where ($\lambda_k$) is the eigenvalue associated with component ($k$).

The cumulative explained variance of the first ($m$) components is:



$$
R_{\mathrm{cumulative}}^2 = 
\frac{\sum_{k=1}^{m}\lambda_k}  
{\sum_{j=1}^{r}\lambda_j}  
$$
These values should be displayed in axis labels or an accompanying variance table.

##### Principal Coordinates Analysis

PCoA begins with an ($n \times n$) sample dissimilarity matrix rather than directly decomposing the original feature matrix.

Let:



$$
D=(d_{ij})
$$
where ($d_{ij}$) is the selected dissimilarity between samples ($i$) and ($j$).

PCoA transforms the distance matrix into a centered matrix and performs eigendecomposition to identify coordinate axes that best preserve the supplied pairwise distances.

Unlike PCA, PCoA can use many distance or dissimilarity measures, including:

- Euclidean distance;
- Bray–Curtis dissimilarity;
- Jaccard distance;
- binary presence–absence distances;
- Manhattan distance;
- Canberra distance;
- ecological or phylogenetic distances.

When Euclidean distance is calculated from the same centered quantitative matrix, PCA and PCoA can produce closely related sample configurations. With non-Euclidean distances, the interpretation changes: the axes summarize variation in the selected dissimilarity structure rather than variance in the original feature matrix.

Some non-Euclidean distances may produce negative eigenvalues. These indicate that the dissimilarity cannot be represented exactly in an ordinary Euclidean coordinate space. Depending on the implementation, correction methods or an alternative distance may be required.

##### Constrained PCoA

Constrained PCoA (cPCoA), often implemented through distance-based redundancy analysis, extends PCoA by relating the ordination to specified explanatory variables.

The unconstrained PCoA asks:

> What are the dominant patterns in the overall sample dissimilarity?

The constrained analysis asks:

> What part of the sample dissimilarity can be explained by treatment, tissue, environment, phenotype, batch, or another specified variable?

A constrained model may be expressed conceptually as:

 

$$
D \sim Z_1+Z_2+\cdots+Z_q 
$$
where ($D$) represents sample dissimilarity and ($Z_1,\ldots,Z_q$) are explanatory variables.

Constrained axes summarize variation associated with the supplied predictors, whereas residual axes represent unexplained variation. Permutation tests can be used to evaluate the overall constrained model, individual terms, or selected axes.

The abbreviation `cPCoA` should be defined explicitly in the tool documentation because it may be used differently across software. In this workflow, it should refer to constrained analysis of principal coordinates rather than ordinary PCoA.

#### Differences among PCA, PCoA, and cPCoA

##### PCA

PCA operates directly on a rectangular sample-by-feature matrix.

Its main characteristics are:

- input is a quantitative feature matrix;
- components are linear combinations of the original features;
- the method is based on variance and Euclidean geometry;
- feature loadings can be used to identify variables contributing to each component;
- centering and feature scaling strongly affect the result;
- the method is appropriate when linear combinations of quantitative features are meaningful.

Typical applications include transcriptomic, proteomic, metabolomic, phenotypic, and standardized experimental matrices.

##### PCoA

PCoA operates on a symmetric sample-by-sample distance or dissimilarity matrix.

Its main characteristics are:

- input is a distance matrix or a feature matrix from which distances are calculated; 
- the user may choose Euclidean or non-Euclidean distances;
- coordinates summarize relationships defined by the selected distance;
- the axes are not necessarily linear combinations of the original features;
- interpretation depends strongly on the distance measure;
- it is widely used for microbial community and ecological composition data.

PCoA is appropriate when the biological question is naturally expressed through pairwise sample dissimilarity or when Euclidean distance is unsuitable.

##### Constrained PCoA

Constrained PCoA relates a distance matrix to one or more explanatory variables.

Its main characteristics are:

- input includes a distance matrix and sample metadata;
- the ordination is constrained by treatment, phenotype, environment, batch, or other predictors;
- constrained axes represent variation associated with the predictors;
- residual variation is separated from explained variation;
- significance is commonly evaluated using permutation tests;
- covariates can be included to control for confounding factors.

Constrained PCoA is appropriate when the objective is not only to visualize overall sample differences but also to quantify how much of the distance structure is associated with selected variables.

##### Practical selection

Use PCA when:

- the input is a continuous sample-by-feature matrix;
- Euclidean geometry is appropriate;
- linear combinations of features are meaningful;
- feature loadings are important for interpretation or machine-learning feature extraction.

Use PCoA when:

- the analysis is based on a sample distance matrix;
- Bray–Curtis, Jaccard, UniFrac, or another non-Euclidean distance is required;
- the biological focus is sample dissimilarity or community composition.

Use constrained PCoA when:

- explanatory variables are available;
- the objective is to quantify variation associated with treatment, environment, phenotype, or batch;
- covariate adjustment or permutation-based hypothesis testing is required.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to explore dominant sample-level variation, reduce dimensionality, evaluate sample similarity, identify outliers, assess replicate consistency, detect batch effects, or relate sample distributions to biological and technical metadata.

The workflow may accept either:

1. a sample-by-feature quantitative matrix for PCA;
2. a feature-abundance matrix from which a distance matrix is calculated for PCoA;
3. a precomputed sample distance matrix for PCoA;
4. a feature or distance matrix plus sample metadata for constrained analysis.

Accepted input formats:

- **XLSX** — An Excel workbook containing a biological feature matrix, distance matrix, or sample metadata table.
- **TXT/TSV** — A tab-delimited file containing a quantitative feature matrix, abundance matrix, distance matrix, or sample annotation table.

Feature matrices should include stable sample identifiers and numerical measurements. Sample identifiers in the data matrix and metadata table must match exactly.

System demonstration files:

**Demo 1: Dimension reduction based on a sample distance matrix**

[Download `system_file/pcoa/pcoa.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/pcoa/pcoa.txt)

[Download `system_file/pcoa/pcoaphenodata.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/pcoa/pcoaphenodata.txt)

This demonstration represents a PCoA workflow because the input is a sample distance matrix. 

**Demo 2: Ordination of an OTU-abundance table**

[Download `system_file/pcoa/otuabundance.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/pcoa/otuabundance.txt)

[Download `system_file/pcoa/otuabundancephenodata.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/pcoa/otuabundancephenodata.txt)

When Euclidean distance or direct matrix decomposition is used, this analysis may correspond to PCA. When Bray–Curtis, Jaccard, or another dissimilarity is selected, it should be reported as PCoA.

The main outputs include:

- sample coordinates on principal components or principal coordinate axes;
- variance or inertia explained by each axis;
- sample metadata overlays;
- optional confidence ellipses;
- overall and pairwise group-comparison statistics;
- publication-ready figures;
- reproducible analysis scripts.

#### Key biological and analytical parameters

- **Data scaling** — Select the preprocessing or transformation applied before ordination. The appropriate option depends on the data type and whether PCA or distance-based PCoA is being performed.
    
    - `Auto` applies the workflow’s default transformation or scaling strategy.
    - `Total (relative percentage)` divides each sample by its total so that features represent relative composition.
    - `Hellinger` converts relative abundances using a square-root transformation and is often useful for sparse community-composition data before Euclidean analysis.
    - `Scale by rows` rescales values within each sample according to the implemented row-scaling procedure.
    - `Log2` compresses highly skewed measurements and reduces the influence of very large values.
    - `sqrt (square root)` compresses abundance values while retaining zeros.
    - `None` uses the supplied values without an additional transformation.
    
    The selected transformation changes the geometry of the sample space and can  substantially affect the ordination.
    
- **Dissimilarity index** — Select the distance or dissimilarity measure used to quantify differences between samples. For PCA analysis, Euclidean distance is the only choice. This parameter is relevant to PCoA rather than classical PCA. Selecting a non-Euclidean dissimilarity means the result should be labeled as PCoA. The distance measure should match the biological data and analytical objective. For example, Euclidean distance reflects absolute geometric differences, whereas Bray–Curtis emphasizes compositional abundance differences and Jaccard can summarize shared presence or absence.
    
- **Binary distance** — Determine whether the selected distance is calculated from quantitative abundance values or from binary presence–absence data. When set to `TRUE`, nonzero values are typically converted to presence and zeros to absence before calculating an appropriate binary dissimilarity. This can be useful when feature occurrence is more important than abundance. This parameter applies to distance-based PCoA and should not be described as a classical PCA setting.
    
- **Maximum dimension** — Set the maximum number of principal components or principal coordinate axes to calculate or export. Default: `3`. Increasing this value allows later components to be examined when PC1 and PC2 explain only a limited fraction of the total variation.
    
- **Color variable** — Select a sample metadata variable mapped to point color. Typical choices include treatment, tissue, genotype, disease state, sampling site, batch, time point, sex, phenotype, or environmental condition.
    
- **Color variable order** — Specify the order of color categories in the legend and graphical mapping.
    
- **Group variable** — Define the biological or technical grouping variable used for confidence ellipses and statistical comparisons. The group variable should represent a sample-level attribute and must match the intended biological contrast.
    
- **Point size variable** — Select a numerical sample-level variable mapped to point size, such as sequencing depth, biomass, concentration, age, phenotype score, richness, or another quantitative attribute. Point size is an additional visual encoding and does not influence the ordination coordinates unless the variable is also included in the analytical model.
    
- **Point shape variable** — Select a categorical sample attribute mapped to point shape. Shape may distinguish batches, tissues, treatments, platforms, species, or other sample classes.
    
- **Shape variable order** — Specify the ordering of shape categories.
    
- **Label variable** — Select the sample identifier or metadata column used to label points. Labels are useful for detecting outlying samples, potential swaps, or unusual replicates but may become crowded when many samples are displayed.
    
- **Draw ellipse** — Control whether group ellipses are displayed. Ellipses summarize group location and dispersion under the selected geometric assumptions. They do not prove significant separation.
    
    - `Auto` selects the workflow default.
    - `Confidence ellipse` draws an ellipse around each eligible group.
    - `No ellipse` suppresses ellipse drawing.
    
- **Confidence ellipse type** — Select the method used to construct group ellipses. The interpretation depends on the implementation and the number of samples per group.
    
    - `Multivariate t-distribution` provides a t-based ellipse.
    - `Multivariate normal distribution` uses a normal-theory covariance ellipse.
    - `euclid` draws a circle or ellipse based on Euclidean radius.
    
- **Confidence ellipse level** — Set the probability or coverage level used to draw confidence ellipses. Default: `0.85`.This value affects only the ellipse size and should not be confused with a hypothesis-test significance threshold.
    
- **Statistical differences** — Determine whether an overall statistical comparison among predefined groups is performed. For distance-based ordination, this is commonly implemented using a permutation-based multivariate test. The exact statistical method, distance measure, permutation number, model formula, and covariates would be reported. PCA itself does not inherently test group separation.
    
- **Pairwise statistical differences** — Determine whether pairwise comparisons are performed among groups after or alongside the overall multivariate test. Pairwise tests should use multiple-testing correction, and the test should be performed on the appropriate multivariate data or distance matrix rather than only on the displayed PC1 and PC2 coordinates.
    
- **Adjust dimensional ratio** — Determine whether the plot aspect ratio is adjusted according to the relative variation explained by the displayed axes. When enabled, an axis explaining more variation may be allocated proportionally more visual space. This affects the figure geometry but does not alter the sample coordinates or explained-variation values.

#### Complete analysis workflow

1. **Define the biological observation unit**  
    Confirm that each row or column represents the intended sample and that the remaining dimension contains genes, proteins, metabolites, taxa, OTUs, ASVs, pathways, or other quantitative features.
    
2. **Match sample metadata**  
    Ensure that sample identifiers in the feature matrix and metadata table are unique and match exactly.
    
3. **Inspect and filter the data**  
    Examine missing values, invariant features, extreme sparsity, low-abundance features, low-prevalence features, duplicated samples, and obvious technical artifacts.
    
4. **Select PCA or PCoA**  
    Use PCA for direct linear decomposition of a quantitative matrix. Use PCoA when the analysis is based on a selected sample dissimilarity.
    
5. **Apply appropriate preprocessing**  
    Center, standardize, normalize, log-transform, square-root-transform, or apply Hellinger transformation according to the measurement scale and biological objective.
    
6. **Calculate the ordination**  
    For PCA, decompose the processed sample-by-feature matrix. For PCoA, calculate or import a sample distance matrix and perform coordinate analysis.
    
7. **Calculate explained variation**  
    Determine the eigenvalue and percentage of variance or inertia explained by each component or coordinate axis.
    
8. **Inspect more than PC1 and PC2 when necessary**  
    Examine PC3 and later axes when the first two axes explain only a limited proportion of the overall structure.
    
9. **Map sample metadata to graphical properties**  
    Assign treatment, tissue, phenotype, genotype, batch, or other attributes to point color, shape, size, and labels.
    
10. **Draw group ellipses when appropriate**  
    Display ellipses only when groups contain sufficient samples and the geometric summary is meaningful.
    
11. **Evaluate sample distribution**  
    Examine replicate consistency, outliers, global group separation, gradients, batch-associated patterns, and potential sample-label errors.
    
12. **Perform statistical testing when required**  
    Apply an appropriate multivariate model or permutation test to the full matrix or distance structure. Do not infer significance solely from visible separation in PC1–PC2 space.
    
13. **Inspect feature contributions for PCA**  
    Examine component loadings to identify genes, proteins, metabolites, or other variables contributing strongly to the observed axes.
    
14. **Perform constrained analysis when required**  
    Use cPCoA or dbRDA to quantify variation associated with specified explanatory variables and covariates.
    
15. **Export reproducible results**  
    Save sample coordinates, eigenvalues, explained-variation summaries, feature loadings, statistical results, figures, processed input data, and the reproducible script.
    

#### Interpretation notes

##### Explained variation must be reported

The PC1–PC2 plot displays only a projection of the complete high-dimensional data.

If PC1 explains 30% and PC2 explains 20%, the two-dimensional plot summarizes 50% of the processed variation. The remaining 50% is represented by later components and is not visible in the plot.

Strong overlap in PC1–PC2 space does not prove that samples are globally identical when the first two components explain only a small proportion of total variation. Conversely, visible separation along a low-variance component may still reflect a reproducible biological effect.

Users should examine:

- the proportion explained by PC1;
- the proportion explained by PC2;
- their cumulative explained proportion;
- the scree plot;
- later components;
- the stability and biological interpretation of the observed structure.

##### Sample grouping must be interpreted against metadata

The primary interpretation is not simply whether points separate, but **which sample attributes correspond to the separation**.

Users should examine whether samples cluster by:

- biological treatment;
- tissue or cell type;
- genotype;
- phenotype;
- developmental stage;
- collection site;
- disease state;
- experimental batch;
- sequencing platform;
- library-preparation date;
- operator or processing center.

When a technical variable aligns more strongly with the ordination than the biological variable of interest, confounding or batch effects should be investigated.

##### PCA separation is descriptive

PCA maximizes total variance without using group labels. It does not specifically search for treatment separation.

Visible separation may arise from:

- biological differences;
- batch effects;
- unequal variance;
- outliers;
- library-size differences;
- normalization choices;
- sparse features;
- unbalanced study design;
- confounded metadata.

Likewise, overlapping confidence ellipses do not prove the absence of a multivariate group difference, and non-overlapping ellipses do not constitute a formal significance test.

##### Feature scaling changes the question

Without variance scaling, high-abundance or high-variance features contribute more strongly to PCA.

With unit-variance scaling, each feature receives similar initial variance, allowing low-abundance variables to influence the result more strongly.

Neither approach is universally superior. The choice depends on whether absolute biological variance or standardized feature patterns are of primary interest.

##### Feature loadings explain the axes

For PCA, sample scores indicate where samples lie in the reduced space, whereas feature loadings indicate how the original variables contribute to the axes.

A sample located in the positive direction of PC1 is generally associated with features having positive PC1 loadings and lower values of features having strong negative loadings. Loadings should be interpreted with the preprocessing, transformation, and sign convention used by the implementation.

The sign of a principal component is arbitrary: multiplying both scores and loadings by (-1) produces an equivalent solution.

##### Distance selection determines PCoA interpretation

For PCoA, the selected dissimilarity defines what “similar” and “different” mean.

A Bray–Curtis PCoA emphasizes quantitative compositional differences. A binary Jaccard PCoA emphasizes shared and unshared feature occurrence. A Euclidean PCoA reflects straight-line differences in the processed feature space.

Results obtained using different distances may therefore differ substantially without either result being mathematically incorrect.

##### Ordination is not automatic noise removal

Discarding later components may reduce noise, but it may also remove weak biological signals, rare subgroups, or condition-specific effects. When PCA scores are used as machine-learning features, the number of retained components should be selected using explained variance, cross-validation, model performance, and avoidance of information leakage.

PCA, PCoA, and constrained PCoA are effective tools for dimensionality reduction, quality control, sample comparison, confounder assessment, feature extraction, and biological exploration. Their interpretation should be supported by explained-variation summaries, metadata evaluation, feature contributions, appropriate multivariate statistics, and independent biological validation.

#### Required R packages and versions

| Package          |                Version |
| ---------------- | ---------------------: |
| `dplyr`          |                `1.2.1` |
| `ggalt`          | `0.4.0` |
| `ggplot2`        |                `4.0.3` |
| `ggrepel`        | `0.9.6` |
| `htmlwidgets`    |                `1.6.4` |
| `ImageGP`        |                `0.2.1` |
| `pairwiseAdonis` | `0.4.1` |
| `RColorBrewer`   |                `1.1-3` |
| `vegan`          |                `2.7-5` |

#### Original peer-reviewed paper(s)

- [Jolliffe and Cadima (2016), Principal component analysis: a review and recent developments](https://doi.org/10.1098/rsta.2015.0202)
- [Chen et al. (2024), ImageGP 2 for enhanced data visualization and reproducible analysis in biomedical research](https://doi.org/10.1002/imt2.5)



### PcOA analysis

#### Official access link

<https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MzQ='>

#### Core function description

PCA and PCoA analysis is an ImageGP tool for dimensionality reduction, sample-level quality assessment, and exploration of dominant variation in high-dimensional biological data.

High-throughput biological datasets commonly contain hundreds to millions of correlated variables. Examples include gene-expression matrices, protein-abundance tables, metabolite profiles, microbial taxon or OTU/ASV abundance tables, epigenomic measurements, phenotypic traits, and quantitative experimental results. Direct visualization of these high-dimensional matrices is difficult because each sample is described by many partially redundant features.

Principal Component Analysis (PCA) transforms the original correlated variables into a smaller number of mutually orthogonal principal components. Each principal component is a linear combination of the original features. The first principal component, PC1, explains the largest possible amount of variation in the processed data; PC2 explains the largest remaining variation while remaining orthogonal to PC1; subsequent components explain progressively smaller proportions of the remaining variance.

The first several principal components can therefore provide a compact representation of the dominant structure in the original matrix. This representation may be used for:

- exploratory visualization of sample relationships;
- detection of outlying or potentially mislabeled samples;
- assessment of biological replicate consistency;
- identification of treatment-, tissue-, genotype-, phenotype-, or disease-associated variation;
- evaluation of batch effects and other technical structure;
- visualization of global omics profiles;
- removal of redundant linear information;
- feature extraction before clustering, classification, regression, or other machine-learning analyses.

PCA is sometimes described as a noise-reduction method. More precisely, PCA orders variation from larger to smaller components. Retaining only the leading components can reduce low-variance technical noise and redundant information when the biologically relevant structure is concentrated in those components. However, PCA does not automatically distinguish biological signal from noise. A batch effect may dominate PC1, while a biologically important but subtle signal may occur in a later component. Component selection should therefore be based on explained variance, sample metadata, loading patterns, validation performance, and the downstream objective rather than on component order alone.

In omics analysis, PCA is commonly used to determine whether samples with similar molecular profiles cluster together in the reduced-dimensional space. Each point usually represents one sample, while its position is determined by its scores on selected principal components, commonly PC1 and PC2.

Sample metadata can be mapped to point color, shape, size, label, or confidence ellipse. This allows users to investigate whether sample distribution is associated with:

- treatment or control status;
- tissue or organ;
- developmental stage;
- disease state;
- genotype or variety;
- sex, age, or phenotype;
- sequencing batch;
- experimental platform;
- sampling site;
- time point;
- environmental condition;
- other biological or technical variables.

For example, 
* if samples primarily separate by sequencing batch rather than treatment, batch-related variation may be stronger than the biological contrast of interest. 
* If biological replicates from the same condition are widely dispersed, users should examine sample quality, heterogeneity, metadata accuracy, normalization, and possible outliers. 
* If treatment groups separate along PC1 or PC2, this suggests that the treatment is associated with a major source of global variation, but the plot alone does not establish statistical significance or causality.

PCA can be applied to many types of quantitative biological matrices, including:

- gene or transcript expression;
- protein or peptide abundance;
- metabolite or lipid abundance;
- microbial species, genus, ASV, OTU, gene-family, or pathway abundance;
- DNA methylation;
- chromatin accessibility;
- copy-number variation;
- morphological and agronomic traits;
- biochemical and physiological measurements;
- enzyme activity and fermentation parameters;
- clinical and experimental measurements.

For microbial community and ecological data, users often calculate sample-to-sample dissimilarities such as Bray–Curtis, Jaccard, UniFrac, or other non-Euclidean measures. Ordination of such a distance matrix is Principal Coordinates Analysis (PCoA), not classical PCA. 

#### Statistical model or algorithmic principle

##### Principal Component Analysis

Let the processed biological data matrix be:



$$
X \in \mathbb{R}^{n \times p}
$$
where:

- (n) is the number of samples;
- (p) is the number of genes, proteins, metabolites, taxa, or other features;
- each row represents one sample;
- each column represents one quantitative biological feature.

The variables are first centered:


$$
X_c = X-\mathbf{1}\boldsymbol{\mu}^{T} 
$$
where ($\boldsymbol{\mu}$) contains the feature means.

When feature scales differ substantially, the columns may additionally be standardized:


$$
z_{ij} = 
\frac{x_{ij}-\mu_j}{s_j}  
$$
where ($s_j$) is the standard deviation of feature ($j$).

PCA identifies orthogonal loading vectors:



$$
\mathbf{v}_1,\mathbf{v}_2,\ldots,\mathbf{v}_k  
$$
that maximize the variance of the projected data.

The score of sample ($i$) on principal component ($k$) is:

  

$$
t_{ik}=X_{c,i}\mathbf{v}_k  
$$
The first loading vector is selected to maximize:



$$
\operatorname{Var}(X_c\mathbf{v}_1)  
$$
subject to:



$$
|\mathbf{v}_1|=1 
$$
Subsequent loading vectors maximize the remaining variance while being orthogonal to the preceding vectors.

PCA is commonly calculated using singular value decomposition:

 

$$
X_c=U\Sigma V^T
$$
where:

- the columns of (V) are feature loading vectors;
- ($U\Sigma$) contains sample scores;
- squared singular values are related to the variance explained by each component.

The proportion of variance explained by component (k) is:



$$
R_k^2 = 
\frac{\lambda_k}  
{\sum_{j=1}^{r}\lambda_j}  
$$
where ($\lambda_k$) is the eigenvalue associated with component ($k$).

The cumulative explained variance of the first ($m$) components is:



$$
R_{\mathrm{cumulative}}^2 = 
\frac{\sum_{k=1}^{m}\lambda_k}  
{\sum_{j=1}^{r}\lambda_j}  
$$
These values should be displayed in axis labels or an accompanying variance table.

##### Principal Coordinates Analysis

PCoA begins with an ($n \times n$) sample dissimilarity matrix rather than directly decomposing the original feature matrix.

Let:



$$
D=(d_{ij})
$$
where ($d_{ij}$) is the selected dissimilarity between samples ($i$) and ($j$).

PCoA transforms the distance matrix into a centered matrix and performs eigendecomposition to identify coordinate axes that best preserve the supplied pairwise distances.

Unlike PCA, PCoA can use many distance or dissimilarity measures, including:

- Euclidean distance;
- Bray–Curtis dissimilarity;
- Jaccard distance;
- binary presence–absence distances;
- Manhattan distance;
- Canberra distance;
- ecological or phylogenetic distances.

When Euclidean distance is calculated from the same centered quantitative matrix, PCA and PCoA can produce closely related sample configurations. With non-Euclidean distances, the interpretation changes: the axes summarize variation in the selected dissimilarity structure rather than variance in the original feature matrix.

Some non-Euclidean distances may produce negative eigenvalues. These indicate that the dissimilarity cannot be represented exactly in an ordinary Euclidean coordinate space. Depending on the implementation, correction methods or an alternative distance may be required.

##### Constrained PCoA

Constrained PCoA (cPCoA), often implemented through distance-based redundancy analysis, extends PCoA by relating the ordination to specified explanatory variables.

The unconstrained PCoA asks:

> What are the dominant patterns in the overall sample dissimilarity?

The constrained analysis asks:

> What part of the sample dissimilarity can be explained by treatment, tissue, environment, phenotype, batch, or another specified variable?

A constrained model may be expressed conceptually as:

 

$$
D \sim Z_1+Z_2+\cdots+Z_q 
$$
where ($D$) represents sample dissimilarity and ($Z_1,\ldots,Z_q$) are explanatory variables.

Constrained axes summarize variation associated with the supplied predictors, whereas residual axes represent unexplained variation. Permutation tests can be used to evaluate the overall constrained model, individual terms, or selected axes.

The abbreviation `cPCoA` should be defined explicitly in the tool documentation because it may be used differently across software. In this workflow, it should refer to constrained analysis of principal coordinates rather than ordinary PCoA.

#### Differences among PCA, PCoA, and cPCoA

##### PCA

PCA operates directly on a rectangular sample-by-feature matrix.

Its main characteristics are:

- input is a quantitative feature matrix;
- components are linear combinations of the original features;
- the method is based on variance and Euclidean geometry;
- feature loadings can be used to identify variables contributing to each component;
- centering and feature scaling strongly affect the result;
- the method is appropriate when linear combinations of quantitative features are meaningful.

Typical applications include transcriptomic, proteomic, metabolomic, phenotypic, and standardized experimental matrices.

##### PCoA

PCoA operates on a symmetric sample-by-sample distance or dissimilarity matrix.

Its main characteristics are:

- input is a distance matrix or a feature matrix from which distances are calculated; 
- the user may choose Euclidean or non-Euclidean distances;
- coordinates summarize relationships defined by the selected distance;
- the axes are not necessarily linear combinations of the original features;
- interpretation depends strongly on the distance measure;
- it is widely used for microbial community and ecological composition data.

PCoA is appropriate when the biological question is naturally expressed through pairwise sample dissimilarity or when Euclidean distance is unsuitable.

##### Constrained PCoA

Constrained PCoA relates a distance matrix to one or more explanatory variables.

Its main characteristics are:

- input includes a distance matrix and sample metadata;
- the ordination is constrained by treatment, phenotype, environment, batch, or other predictors;
- constrained axes represent variation associated with the predictors;
- residual variation is separated from explained variation;
- significance is commonly evaluated using permutation tests;
- covariates can be included to control for confounding factors.

Constrained PCoA is appropriate when the objective is not only to visualize overall sample differences but also to quantify how much of the distance structure is associated with selected variables.

##### Practical selection

Use PCA when:

- the input is a continuous sample-by-feature matrix;
- Euclidean geometry is appropriate;
- linear combinations of features are meaningful;
- feature loadings are important for interpretation or machine-learning feature extraction.

Use PCoA when:

- the analysis is based on a sample distance matrix;
- Bray–Curtis, Jaccard, UniFrac, or another non-Euclidean distance is required;
- the biological focus is sample dissimilarity or community composition.

Use constrained PCoA when:

- explanatory variables are available;
- the objective is to quantify variation associated with treatment, environment, phenotype, or batch;
- covariate adjustment or permutation-based hypothesis testing is required.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to explore dominant sample-level variation, reduce dimensionality, evaluate sample similarity, identify outliers, assess replicate consistency, detect batch effects, or relate sample distributions to biological and technical metadata.

The workflow may accept either:

1. a sample-by-feature quantitative matrix for PCA;
2. a feature-abundance matrix from which a distance matrix is calculated for PCoA;
3. a precomputed sample distance matrix for PCoA;
4. a feature or distance matrix plus sample metadata for constrained analysis.

Accepted input formats:

- **XLSX** — An Excel workbook containing a biological feature matrix, distance matrix, or sample metadata table.
- **TXT/TSV** — A tab-delimited file containing a quantitative feature matrix, abundance matrix, distance matrix, or sample annotation table.

Feature matrices should include stable sample identifiers and numerical measurements. Sample identifiers in the data matrix and metadata table must match exactly.

System demonstration files:

**Demo 1: Dimension reduction based on a sample distance matrix**

[Download `system_file/pcoa/pcoa.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/pcoa/pcoa.txt)

[Download `system_file/pcoa/pcoaphenodata.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/pcoa/pcoaphenodata.txt)

This demonstration represents a PCoA workflow because the input is a sample distance matrix. 

**Demo 2: Ordination of an OTU-abundance table**

[Download `system_file/pcoa/otuabundance.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/pcoa/otuabundance.txt)

[Download `system_file/pcoa/otuabundancephenodata.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/pcoa/otuabundancephenodata.txt)

When Euclidean distance or direct matrix decomposition is used, this analysis may correspond to PCA. When Bray–Curtis, Jaccard, or another dissimilarity is selected, it should be reported as PCoA.

The main outputs include:

- sample coordinates on principal components or principal coordinate axes;
- variance or inertia explained by each axis;
- sample metadata overlays;
- optional confidence ellipses;
- overall and pairwise group-comparison statistics;
- publication-ready figures;
- reproducible analysis scripts.

#### Key biological and analytical parameters

- **Data scaling** — Select the preprocessing or transformation applied before ordination. The appropriate option depends on the data type and whether PCA or distance-based PCoA is being performed.
    
    - `Auto` applies the workflow’s default transformation or scaling strategy.
    - `Total (relative percentage)` divides each sample by its total so that features represent relative composition.
    - `Hellinger` converts relative abundances using a square-root transformation and is often useful for sparse community-composition data before Euclidean analysis.
    - `Scale by rows` rescales values within each sample according to the implemented row-scaling procedure.
    - `Log2` compresses highly skewed measurements and reduces the influence of very large values.
    - `sqrt (square root)` compresses abundance values while retaining zeros.
    - `None` uses the supplied values without an additional transformation.
    
    The selected transformation changes the geometry of the sample space and can  substantially affect the ordination.
    
- **Dissimilarity index** — Select the distance or dissimilarity measure used to quantify differences between samples. For PCA analysis, Euclidean distance is the only choice. This parameter is relevant to PCoA rather than classical PCA. Selecting a non-Euclidean dissimilarity means the result should be labeled as PCoA. The distance measure should match the biological data and analytical objective. For example, Euclidean distance reflects absolute geometric differences, whereas Bray–Curtis emphasizes compositional abundance differences and Jaccard can summarize shared presence or absence.
    
- **Binary distance** — Determine whether the selected distance is calculated from quantitative abundance values or from binary presence–absence data. When set to `TRUE`, nonzero values are typically converted to presence and zeros to absence before calculating an appropriate binary dissimilarity. This can be useful when feature occurrence is more important than abundance. This parameter applies to distance-based PCoA and should not be described as a classical PCA setting.
    
- **Maximum dimension** — Set the maximum number of principal components or principal coordinate axes to calculate or export. Default: `3`. Increasing this value allows later components to be examined when PC1 and PC2 explain only a limited fraction of the total variation.
    
- **Color variable** — Select a sample metadata variable mapped to point color. Typical choices include treatment, tissue, genotype, disease state, sampling site, batch, time point, sex, phenotype, or environmental condition.
    
- **Color variable order** — Specify the order of color categories in the legend and graphical mapping.
    
- **Group variable** — Define the biological or technical grouping variable used for confidence ellipses and statistical comparisons. The group variable should represent a sample-level attribute and must match the intended biological contrast.
    
- **Point size variable** — Select a numerical sample-level variable mapped to point size, such as sequencing depth, biomass, concentration, age, phenotype score, richness, or another quantitative attribute. Point size is an additional visual encoding and does not influence the ordination coordinates unless the variable is also included in the analytical model.
    
- **Point shape variable** — Select a categorical sample attribute mapped to point shape. Shape may distinguish batches, tissues, treatments, platforms, species, or other sample classes.
    
- **Shape variable order** — Specify the ordering of shape categories.
    
- **Label variable** — Select the sample identifier or metadata column used to label points. Labels are useful for detecting outlying samples, potential swaps, or unusual replicates but may become crowded when many samples are displayed.
    
- **Draw ellipse** — Control whether group ellipses are displayed. Ellipses summarize group location and dispersion under the selected geometric assumptions. They do not prove significant separation.
    
    - `Auto` selects the workflow default.
    - `Confidence ellipse` draws an ellipse around each eligible group.
    - `No ellipse` suppresses ellipse drawing.
    
- **Confidence ellipse type** — Select the method used to construct group ellipses. The interpretation depends on the implementation and the number of samples per group.
    
    - `Multivariate t-distribution` provides a t-based ellipse.
    - `Multivariate normal distribution` uses a normal-theory covariance ellipse.
    - `euclid` draws a circle or ellipse based on Euclidean radius.
    
- **Confidence ellipse level** — Set the probability or coverage level used to draw confidence ellipses. Default: `0.85`.This value affects only the ellipse size and should not be confused with a hypothesis-test significance threshold.
    
- **Statistical differences** — Determine whether an overall statistical comparison among predefined groups is performed. For distance-based ordination, this is commonly implemented using a permutation-based multivariate test. The exact statistical method, distance measure, permutation number, model formula, and covariates would be reported. PCA itself does not inherently test group separation.
    
- **Pairwise statistical differences** — Determine whether pairwise comparisons are performed among groups after or alongside the overall multivariate test. Pairwise tests should use multiple-testing correction, and the test should be performed on the appropriate multivariate data or distance matrix rather than only on the displayed PC1 and PC2 coordinates.
    
- **Adjust dimensional ratio** — Determine whether the plot aspect ratio is adjusted according to the relative variation explained by the displayed axes. When enabled, an axis explaining more variation may be allocated proportionally more visual space. This affects the figure geometry but does not alter the sample coordinates or explained-variation values.

#### Complete analysis workflow

1. **Define the biological observation unit**  
    Confirm that each row or column represents the intended sample and that the remaining dimension contains genes, proteins, metabolites, taxa, OTUs, ASVs, pathways, or other quantitative features.
    
2. **Match sample metadata**  
    Ensure that sample identifiers in the feature matrix and metadata table are unique and match exactly.
    
3. **Inspect and filter the data**  
    Examine missing values, invariant features, extreme sparsity, low-abundance features, low-prevalence features, duplicated samples, and obvious technical artifacts.
    
4. **Select PCA or PCoA**  
    Use PCA for direct linear decomposition of a quantitative matrix. Use PCoA when the analysis is based on a selected sample dissimilarity.
    
5. **Apply appropriate preprocessing**  
    Center, standardize, normalize, log-transform, square-root-transform, or apply Hellinger transformation according to the measurement scale and biological objective.
    
6. **Calculate the ordination**  
    For PCA, decompose the processed sample-by-feature matrix. For PCoA, calculate or import a sample distance matrix and perform coordinate analysis.
    
7. **Calculate explained variation**  
    Determine the eigenvalue and percentage of variance or inertia explained by each component or coordinate axis.
    
8. **Inspect more than PC1 and PC2 when necessary**  
    Examine PC3 and later axes when the first two axes explain only a limited proportion of the overall structure.
    
9. **Map sample metadata to graphical properties**  
    Assign treatment, tissue, phenotype, genotype, batch, or other attributes to point color, shape, size, and labels.
    
10. **Draw group ellipses when appropriate**  
    Display ellipses only when groups contain sufficient samples and the geometric summary is meaningful.
    
11. **Evaluate sample distribution**  
    Examine replicate consistency, outliers, global group separation, gradients, batch-associated patterns, and potential sample-label errors.
    
12. **Perform statistical testing when required**  
    Apply an appropriate multivariate model or permutation test to the full matrix or distance structure. Do not infer significance solely from visible separation in PC1–PC2 space.
    
13. **Inspect feature contributions for PCA**  
    Examine component loadings to identify genes, proteins, metabolites, or other variables contributing strongly to the observed axes.
    
14. **Perform constrained analysis when required**  
    Use cPCoA or dbRDA to quantify variation associated with specified explanatory variables and covariates.
    
15. **Export reproducible results**  
    Save sample coordinates, eigenvalues, explained-variation summaries, feature loadings, statistical results, figures, processed input data, and the reproducible script.
    

#### Interpretation notes

##### Explained variation must be reported

The PC1–PC2 plot displays only a projection of the complete high-dimensional data.

If PC1 explains 30% and PC2 explains 20%, the two-dimensional plot summarizes 50% of the processed variation. The remaining 50% is represented by later components and is not visible in the plot.

Strong overlap in PC1–PC2 space does not prove that samples are globally identical when the first two components explain only a small proportion of total variation. Conversely, visible separation along a low-variance component may still reflect a reproducible biological effect.

Users should examine:

- the proportion explained by PC1;
- the proportion explained by PC2;
- their cumulative explained proportion;
- the scree plot;
- later components;
- the stability and biological interpretation of the observed structure.

##### Sample grouping must be interpreted against metadata

The primary interpretation is not simply whether points separate, but **which sample attributes correspond to the separation**.

Users should examine whether samples cluster by:

- biological treatment;
- tissue or cell type;
- genotype;
- phenotype;
- developmental stage;
- collection site;
- disease state;
- experimental batch;
- sequencing platform;
- library-preparation date;
- operator or processing center.

When a technical variable aligns more strongly with the ordination than the biological variable of interest, confounding or batch effects should be investigated.

##### PCA separation is descriptive

PCA maximizes total variance without using group labels. It does not specifically search for treatment separation.

Visible separation may arise from:

- biological differences;
- batch effects;
- unequal variance;
- outliers;
- library-size differences;
- normalization choices;
- sparse features;
- unbalanced study design;
- confounded metadata.

Likewise, overlapping confidence ellipses do not prove the absence of a multivariate group difference, and non-overlapping ellipses do not constitute a formal significance test.

##### Feature scaling changes the question

Without variance scaling, high-abundance or high-variance features contribute more strongly to PCA.

With unit-variance scaling, each feature receives similar initial variance, allowing low-abundance variables to influence the result more strongly.

Neither approach is universally superior. The choice depends on whether absolute biological variance or standardized feature patterns are of primary interest.

##### Feature loadings explain the axes

For PCA, sample scores indicate where samples lie in the reduced space, whereas feature loadings indicate how the original variables contribute to the axes.

A sample located in the positive direction of PC1 is generally associated with features having positive PC1 loadings and lower values of features having strong negative loadings. Loadings should be interpreted with the preprocessing, transformation, and sign convention used by the implementation.

The sign of a principal component is arbitrary: multiplying both scores and loadings by (-1) produces an equivalent solution.

##### Distance selection determines PCoA interpretation

For PCoA, the selected dissimilarity defines what “similar” and “different” mean.

A Bray–Curtis PCoA emphasizes quantitative compositional differences. A binary Jaccard PCoA emphasizes shared and unshared feature occurrence. A Euclidean PCoA reflects straight-line differences in the processed feature space.

Results obtained using different distances may therefore differ substantially without either result being mathematically incorrect.

##### Ordination is not automatic noise removal

Discarding later components may reduce noise, but it may also remove weak biological signals, rare subgroups, or condition-specific effects. When PCA scores are used as machine-learning features, the number of retained components should be selected using explained variance, cross-validation, model performance, and avoidance of information leakage.

PCA, PCoA, and constrained PCoA are effective tools for dimensionality reduction, quality control, sample comparison, confounder assessment, feature extraction, and biological exploration. Their interpretation should be supported by explained-variation summaries, metadata evaluation, feature contributions, appropriate multivariate statistics, and independent biological validation.


#### Required R packages and versions

| Package          |                Version |
| ---------------- | ---------------------: |
| `dplyr`          |                `1.2.1` |
| `ggalt`          | `0.4.0` |
| `ggplot2`        |                `4.0.3` |
| `ggrepel`        | `0.9.6` |
| `htmlwidgets`    |                `1.6.4` |
| `ImageGP`        |                `0.2.1` |
| `pairwiseAdonis` | `0.4.1` |
| `RColorBrewer`   |                `1.1-3` |
| `vegan`          |                `2.7-5` |

#### Original peer-reviewed paper(s)

- [Gower (1966), Some distance properties of latent root and vector methods used in multivariate analysis](https://doi.org/10.1093/biomet/53.3-4.325)
- [Jolliffe and Cadima (2016), Principal component analysis: a review and recent developments](https://doi.org/10.1098/rsta.2015.0202)
- [Chen et al. (2024), ImageGP 2 for enhanced data visualization and reproducible analysis in biomedical research](https://doi.org/10.1002/imt2.5)



### cPcOA analysis

#### Official access link

[https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MzU='](https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MzU=')

#### Core function description

PCA and PCoA analysis is an ImageGP tool for dimensionality reduction, sample-level quality assessment, and exploration of dominant variation in high-dimensional biological data.

High-throughput biological datasets commonly contain hundreds to millions of correlated variables. Examples include gene-expression matrices, protein-abundance tables, metabolite profiles, microbial taxon or OTU/ASV abundance tables, epigenomic measurements, phenotypic traits, and quantitative experimental results. Direct visualization of these high-dimensional matrices is difficult because each sample is described by many partially redundant features.

Principal Component Analysis (PCA) transforms the original correlated variables into a smaller number of mutually orthogonal principal components. Each principal component is a linear combination of the original features. The first principal component, PC1, explains the largest possible amount of variation in the processed data; PC2 explains the largest remaining variation while remaining orthogonal to PC1; subsequent components explain progressively smaller proportions of the remaining variance.

The first several principal components can therefore provide a compact representation of the dominant structure in the original matrix. This representation may be used for:

- exploratory visualization of sample relationships;
- detection of outlying or potentially mislabeled samples;
- assessment of biological replicate consistency;
- identification of treatment-, tissue-, genotype-, phenotype-, or disease-associated variation;
- evaluation of batch effects and other technical structure;
- visualization of global omics profiles;
- removal of redundant linear information;
- feature extraction before clustering, classification, regression, or other machine-learning analyses.

PCA is sometimes described as a noise-reduction method. More precisely, PCA orders variation from larger to smaller components. Retaining only the leading components can reduce low-variance technical noise and redundant information when the biologically relevant structure is concentrated in those components. However, PCA does not automatically distinguish biological signal from noise. A batch effect may dominate PC1, while a biologically important but subtle signal may occur in a later component. Component selection should therefore be based on explained variance, sample metadata, loading patterns, validation performance, and the downstream objective rather than on component order alone.

In omics analysis, PCA is commonly used to determine whether samples with similar molecular profiles cluster together in the reduced-dimensional space. Each point usually represents one sample, while its position is determined by its scores on selected principal components, commonly PC1 and PC2.

Sample metadata can be mapped to point color, shape, size, label, or confidence ellipse. This allows users to investigate whether sample distribution is associated with:

- treatment or control status;
- tissue or organ;
- developmental stage;
- disease state;
- genotype or variety;
- sex, age, or phenotype;
- sequencing batch;
- experimental platform;
- sampling site;
- time point;
- environmental condition;
- other biological or technical variables.

For example, 
* if samples primarily separate by sequencing batch rather than treatment, batch-related variation may be stronger than the biological contrast of interest. 
* If biological replicates from the same condition are widely dispersed, users should examine sample quality, heterogeneity, metadata accuracy, normalization, and possible outliers. 
* If treatment groups separate along PC1 or PC2, this suggests that the treatment is associated with a major source of global variation, but the plot alone does not establish statistical significance or causality.

PCA can be applied to many types of quantitative biological matrices, including:

- gene or transcript expression;
- protein or peptide abundance;
- metabolite or lipid abundance;
- microbial species, genus, ASV, OTU, gene-family, or pathway abundance;
- DNA methylation;
- chromatin accessibility;
- copy-number variation;
- morphological and agronomic traits;
- biochemical and physiological measurements;
- enzyme activity and fermentation parameters;
- clinical and experimental measurements.

For microbial community and ecological data, users often calculate sample-to-sample dissimilarities such as Bray–Curtis, Jaccard, UniFrac, or other non-Euclidean measures. Ordination of such a distance matrix is Principal Coordinates Analysis (PCoA), not classical PCA. 

#### Statistical model or algorithmic principle

##### Principal Component Analysis

Let the processed biological data matrix be:



$$
X \in \mathbb{R}^{n \times p}
$$
where:

- (n) is the number of samples;
- (p) is the number of genes, proteins, metabolites, taxa, or other features;
- each row represents one sample;
- each column represents one quantitative biological feature.

The variables are first centered:


$$
X_c = X-\mathbf{1}\boldsymbol{\mu}^{T} 
$$
where ($\boldsymbol{\mu}$) contains the feature means.

When feature scales differ substantially, the columns may additionally be standardized:


$$
z_{ij} = 
\frac{x_{ij}-\mu_j}{s_j}  
$$
where ($s_j$) is the standard deviation of feature ($j$).

PCA identifies orthogonal loading vectors:



$$
\mathbf{v}_1,\mathbf{v}_2,\ldots,\mathbf{v}_k  
$$
that maximize the variance of the projected data.

The score of sample ($i$) on principal component ($k$) is:

  

$$
t_{ik}=X_{c,i}\mathbf{v}_k  
$$
The first loading vector is selected to maximize:



$$
\operatorname{Var}(X_c\mathbf{v}_1)  
$$
subject to:



$$
|\mathbf{v}_1|=1 
$$
Subsequent loading vectors maximize the remaining variance while being orthogonal to the preceding vectors.

PCA is commonly calculated using singular value decomposition:

 

$$
X_c=U\Sigma V^T
$$
where:

- the columns of (V) are feature loading vectors;
- ($U\Sigma$) contains sample scores;
- squared singular values are related to the variance explained by each component.

The proportion of variance explained by component (k) is:



$$
R_k^2 = 
\frac{\lambda_k}  
{\sum_{j=1}^{r}\lambda_j}  
$$
where ($\lambda_k$) is the eigenvalue associated with component ($k$).

The cumulative explained variance of the first ($m$) components is:



$$
R_{\mathrm{cumulative}}^2 = 
\frac{\sum_{k=1}^{m}\lambda_k}  
{\sum_{j=1}^{r}\lambda_j}  
$$
These values should be displayed in axis labels or an accompanying variance table.

##### Principal Coordinates Analysis

PCoA begins with an ($n \times n$) sample dissimilarity matrix rather than directly decomposing the original feature matrix.

Let:



$$
D=(d_{ij})
$$
where ($d_{ij}$) is the selected dissimilarity between samples ($i$) and ($j$).

PCoA transforms the distance matrix into a centered matrix and performs eigendecomposition to identify coordinate axes that best preserve the supplied pairwise distances.

Unlike PCA, PCoA can use many distance or dissimilarity measures, including:

- Euclidean distance;
- Bray–Curtis dissimilarity;
- Jaccard distance;
- binary presence–absence distances;
- Manhattan distance;
- Canberra distance;
- ecological or phylogenetic distances.

When Euclidean distance is calculated from the same centered quantitative matrix, PCA and PCoA can produce closely related sample configurations. With non-Euclidean distances, the interpretation changes: the axes summarize variation in the selected dissimilarity structure rather than variance in the original feature matrix.

Some non-Euclidean distances may produce negative eigenvalues. These indicate that the dissimilarity cannot be represented exactly in an ordinary Euclidean coordinate space. Depending on the implementation, correction methods or an alternative distance may be required.

##### Constrained PCoA

Constrained PCoA (cPCoA), often implemented through distance-based redundancy analysis, extends PCoA by relating the ordination to specified explanatory variables.

The unconstrained PCoA asks:

> What are the dominant patterns in the overall sample dissimilarity?

The constrained analysis asks:

> What part of the sample dissimilarity can be explained by treatment, tissue, environment, phenotype, batch, or another specified variable?

A constrained model may be expressed conceptually as:

 

$$
D \sim Z_1+Z_2+\cdots+Z_q 
$$
where ($D$) represents sample dissimilarity and ($Z_1,\ldots,Z_q$) are explanatory variables.

Constrained axes summarize variation associated with the supplied predictors, whereas residual axes represent unexplained variation. Permutation tests can be used to evaluate the overall constrained model, individual terms, or selected axes.

The abbreviation `cPCoA` should be defined explicitly in the tool documentation because it may be used differently across software. In this workflow, it should refer to constrained analysis of principal coordinates rather than ordinary PCoA.

#### Differences among PCA, PCoA, and cPCoA

##### PCA

PCA operates directly on a rectangular sample-by-feature matrix.

Its main characteristics are:

- input is a quantitative feature matrix;
- components are linear combinations of the original features;
- the method is based on variance and Euclidean geometry;
- feature loadings can be used to identify variables contributing to each component;
- centering and feature scaling strongly affect the result;
- the method is appropriate when linear combinations of quantitative features are meaningful.

Typical applications include transcriptomic, proteomic, metabolomic, phenotypic, and standardized experimental matrices.

##### PCoA

PCoA operates on a symmetric sample-by-sample distance or dissimilarity matrix.

Its main characteristics are:

- input is a distance matrix or a feature matrix from which distances are calculated; 
- the user may choose Euclidean or non-Euclidean distances;
- coordinates summarize relationships defined by the selected distance;
- the axes are not necessarily linear combinations of the original features;
- interpretation depends strongly on the distance measure;
- it is widely used for microbial community and ecological composition data.

PCoA is appropriate when the biological question is naturally expressed through pairwise sample dissimilarity or when Euclidean distance is unsuitable.

##### Constrained PCoA

Constrained PCoA relates a distance matrix to one or more explanatory variables.

Its main characteristics are:

- input includes a distance matrix and sample metadata;
- the ordination is constrained by treatment, phenotype, environment, batch, or other predictors;
- constrained axes represent variation associated with the predictors;
- residual variation is separated from explained variation;
- significance is commonly evaluated using permutation tests;
- covariates can be included to control for confounding factors.

Constrained PCoA is appropriate when the objective is not only to visualize overall sample differences but also to quantify how much of the distance structure is associated with selected variables.

##### Practical selection

Use PCA when:

- the input is a continuous sample-by-feature matrix;
- Euclidean geometry is appropriate;
- linear combinations of features are meaningful;
- feature loadings are important for interpretation or machine-learning feature extraction.

Use PCoA when:

- the analysis is based on a sample distance matrix;
- Bray–Curtis, Jaccard, UniFrac, or another non-Euclidean distance is required;
- the biological focus is sample dissimilarity or community composition.

Use constrained PCoA when:

- explanatory variables are available;
- the objective is to quantify variation associated with treatment, environment, phenotype, or batch;
- covariate adjustment or permutation-based hypothesis testing is required.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to explore dominant sample-level variation, reduce dimensionality, evaluate sample similarity, identify outliers, assess replicate consistency, detect batch effects, or relate sample distributions to biological and technical metadata.

The workflow may accept either:

1. a sample-by-feature quantitative matrix for PCA;
2. a feature-abundance matrix from which a distance matrix is calculated for PCoA;
3. a precomputed sample distance matrix for PCoA;
4. a feature or distance matrix plus sample metadata for constrained analysis.

Accepted input formats:

- **XLSX** — An Excel workbook containing a biological feature matrix, distance matrix, or sample metadata table.
- **TXT/TSV** — A tab-delimited file containing a quantitative feature matrix, abundance matrix, distance matrix, or sample annotation table.

Feature matrices should include stable sample identifiers and numerical measurements. Sample identifiers in the data matrix and metadata table must match exactly.

**Demo1: Ordination of an OTU-abundance table**

- [Download `system_file/cpcoa/cpcoa.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/cpcoa/cpcoa.txt)
- [Download `system_file/cpcoa/cpcoaphenodata.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/cpcoa/cpcoaphenodata.txt)

The main outputs include:

- sample coordinates on principal components or principal coordinate axes;
- variance or inertia explained by each axis;
- sample metadata overlays;
- optional confidence ellipses;
- overall and pairwise group-comparison statistics;
- publication-ready figures;
- reproducible analysis scripts.

Key biological parameters:

- **Distance** — Select the distance or dissimilarity measure used to quantify differences between samples. For PCA analysis, Euclidean distance is the only choice. This parameter is relevant to PCoA rather than classical PCA. Selecting a non-Euclidean dissimilarity means the result should be labeled as PCoA. The distance measure should match the biological data and analytical objective. For example, Euclidean distance reflects absolute geometric differences, whereas Bray–Curtis emphasizes compositional abundance differences and Jaccard can summarize shared presence or absence.
    
- **Color variable** — Select a sample metadata variable mapped to point color. Typical choices include treatment, tissue, genotype, disease state, sampling site, batch, time point, sex, phenotype, or environmental condition.
    
- **Color variable order** — Specify the order of color categories in the legend and graphical mapping.
    
- **Group variable** — Define the biological or technical grouping variable used for confidence ellipses and statistical comparisons. The group variable should represent a sample-level attribute and must match the intended biological contrast.
    
- **Point size variable** — Select a numerical sample-level variable mapped to point size, such as sequencing depth, biomass, concentration, age, phenotype score, richness, or another quantitative attribute. Point size is an additional visual encoding and does not influence the ordination coordinates unless the variable is also included in the analytical model.
    
- **Point shape variable** — Select a categorical sample attribute mapped to point shape. Shape may distinguish batches, tissues, treatments, platforms, species, or other sample classes.

#### Complete analysis workflow

1. **Define the biological observation unit**  
    Confirm that each row or column represents the intended sample and that the remaining dimension contains genes, proteins, metabolites, taxa, OTUs, ASVs, pathways, or other quantitative features.
    
2. **Match sample metadata**  
    Ensure that sample identifiers in the feature matrix and metadata table are unique and match exactly.
    
3. **Inspect and filter the data**  
    Examine missing values, invariant features, extreme sparsity, low-abundance features, low-prevalence features, duplicated samples, and obvious technical artifacts.
    
4. **Select PCA or PCoA**  
    Use PCA for direct linear decomposition of a quantitative matrix. Use PCoA when the analysis is based on a selected sample dissimilarity.
    
5. **Apply appropriate preprocessing**  
    Center, standardize, normalize, log-transform, square-root-transform, or apply Hellinger transformation according to the measurement scale and biological objective.
    
6. **Calculate the ordination**  
    For PCA, decompose the processed sample-by-feature matrix. For PCoA, calculate or import a sample distance matrix and perform coordinate analysis.
    
7. **Calculate explained variation**  
    Determine the eigenvalue and percentage of variance or inertia explained by each component or coordinate axis.
    
8. **Inspect more than PC1 and PC2 when necessary**  
    Examine PC3 and later axes when the first two axes explain only a limited proportion of the overall structure.
    
9. **Map sample metadata to graphical properties**  
    Assign treatment, tissue, phenotype, genotype, batch, or other attributes to point color, shape, size, and labels.
    
10. **Draw group ellipses when appropriate**  
    Display ellipses only when groups contain sufficient samples and the geometric summary is meaningful.
    
11. **Evaluate sample distribution**  
    Examine replicate consistency, outliers, global group separation, gradients, batch-associated patterns, and potential sample-label errors.
    
12. **Perform statistical testing when required**  
    Apply an appropriate multivariate model or permutation test to the full matrix or distance structure. Do not infer significance solely from visible separation in PC1–PC2 space.
    
13. **Inspect feature contributions for PCA**  
    Examine component loadings to identify genes, proteins, metabolites, or other variables contributing strongly to the observed axes.
    
14. **Perform constrained analysis when required**  
    Use cPCoA or dbRDA to quantify variation associated with specified explanatory variables and covariates.
    
15. **Export reproducible results**  
    Save sample coordinates, eigenvalues, explained-variation summaries, feature loadings, statistical results, figures, processed input data, and the reproducible script.

#### Interpretation notes

##### Explained variation must be reported

The PC1–PC2 plot displays only a projection of the complete high-dimensional data.

If PC1 explains 30% and PC2 explains 20%, the two-dimensional plot summarizes 50% of the processed variation. The remaining 50% is represented by later components and is not visible in the plot.

Strong overlap in PC1–PC2 space does not prove that samples are globally identical when the first two components explain only a small proportion of total variation. Conversely, visible separation along a low-variance component may still reflect a reproducible biological effect.

Users should examine:

- the proportion explained by PC1;
- the proportion explained by PC2;
- their cumulative explained proportion;
- the scree plot;
- later components;
- the stability and biological interpretation of the observed structure.

##### Sample grouping must be interpreted against metadata

The primary interpretation is not simply whether points separate, but **which sample attributes correspond to the separation**.

Users should examine whether samples cluster by:

- biological treatment;
- tissue or cell type;
- genotype;
- phenotype;
- developmental stage;
- collection site;
- disease state;
- experimental batch;
- sequencing platform;
- library-preparation date;
- operator or processing center.

When a technical variable aligns more strongly with the ordination than the biological variable of interest, confounding or batch effects should be investigated.

##### PCA separation is descriptive

PCA maximizes total variance without using group labels. It does not specifically search for treatment separation.

Visible separation may arise from:

- biological differences;
- batch effects;
- unequal variance;
- outliers;
- library-size differences;
- normalization choices;
- sparse features;
- unbalanced study design;
- confounded metadata.

Likewise, overlapping confidence ellipses do not prove the absence of a multivariate group difference, and non-overlapping ellipses do not constitute a formal significance test.

##### Feature scaling changes the question

Without variance scaling, high-abundance or high-variance features contribute more strongly to PCA.

With unit-variance scaling, each feature receives similar initial variance, allowing low-abundance variables to influence the result more strongly.

Neither approach is universally superior. The choice depends on whether absolute biological variance or standardized feature patterns are of primary interest.

##### Feature loadings explain the axes

For PCA, sample scores indicate where samples lie in the reduced space, whereas feature loadings indicate how the original variables contribute to the axes.

A sample located in the positive direction of PC1 is generally associated with features having positive PC1 loadings and lower values of features having strong negative loadings. Loadings should be interpreted with the preprocessing, transformation, and sign convention used by the implementation.

The sign of a principal component is arbitrary: multiplying both scores and loadings by (-1) produces an equivalent solution.

##### Distance selection determines PCoA interpretation

For PCoA, the selected dissimilarity defines what “similar” and “different” mean.

A Bray–Curtis PCoA emphasizes quantitative compositional differences. A binary Jaccard PCoA emphasizes shared and unshared feature occurrence. A Euclidean PCoA reflects straight-line differences in the processed feature space.

Results obtained using different distances may therefore differ substantially without either result being mathematically incorrect.

##### Ordination is not automatic noise removal

Discarding later components may reduce noise, but it may also remove weak biological signals, rare subgroups, or condition-specific effects. When PCA scores are used as machine-learning features, the number of retained components should be selected using explained variance, cross-validation, model performance, and avoidance of information leakage.

PCA, PCoA, and constrained PCoA are effective tools for dimensionality reduction, quality control, sample comparison, confounder assessment, feature extraction, and biological exploration. Their interpretation should be supported by explained-variation summaries, metadata evaluation, feature contributions, appropriate multivariate statistics, and independent biological validation.


#### Required R packages and versions

| Package    |                Version |
| ---------- | ---------------------: |
| `digest`   |               `0.6.39` |
| `ggplot2`  |                `4.0.3` |
| `ggpubr`   | `0.6.1` |
| `ggrepel`  | `0.9.6` |
| `reshape2` |                `1.4.5` |
| `vegan`    |                `2.7-5` |

#### Original peer-reviewed paper(s)

- [Gower (1966), Some distance properties of latent root and vector methods used in multivariate analysis](https://doi.org/10.1093/biomet/53.3-4.325)
- [Jolliffe and Cadima (2016), Principal component analysis: a review and recent developments](https://doi.org/10.1098/rsta.2015.0202)
- [Chen et al. (2024), ImageGP 2 for enhanced data visualization and reproducible analysis in biomedical research](https://doi.org/10.1002/imt2.5)




## Data transform and extraction

### Long to wide matrix

#### Official access link

<https://bic.ac.cn/BIC/#/analysis?page=b%27NA%3D%3D%27&tool_type=tool>

#### Core function description

Long to wide matrix is an ImageGP tool for converting biological data from long format into wide matrix format.

Long-format tables usually contain one observation per row. A typical input contains three essential columns:

- a row-identifier column;
- a column-identifier column;
- a numerical measurement column.

The workflow uses the first identifier to define the rows of the output matrix, the second identifier to define the columns, and the selected numerical variable to fill the corresponding matrix cells.

For example, a long-format gene-expression table may contain:

- sample name;
- gene identifier;
- expression value.

After conversion, the output becomes a sample-by-gene or gene-by-sample matrix, depending on which identifier is assigned to rows and which is assigned to columns.

The same operation can be applied to many types of biological data, including:

- gene or transcript expression;
- protein or peptide abundance;
- metabolite or lipid abundance;
- microbial taxon, species, ASV, or OTU abundance;
- pathway or functional-profile abundance;
- DNA methylation measurements;
- chromatin-accessibility values;
- variant or genotype measurements;
- phenotype and experimental measurements;
- enzyme activity, fluorescence, concentration, or yield data.

This transformation is commonly required because many statistical, visualization, clustering, machine-learning, and omics-analysis tools expect a rectangular feature matrix rather than a long table.

A typical output is an orthogonal two-dimensional matrix in which:

- each row represents one biological entity, sample, or experimental unit;
- each column represents one feature, condition, time point, or measurement category;
- each cell contains the value observed for the corresponding row–column combination.

For example:



$$
\text{sample} \times \text{gene} 
$$
or:



$$
\text{gene} \times \text{sample}
$$
The tool changes only the table layout. It does not normalize, scale, average, test, or biologically reinterpret the supplied measurements unless an aggregation rule is explicitly configured.

Users should ensure that the selected row and column identifiers uniquely define each measurement. If the same row–column combination occurs more than once, the output cell is ambiguous unless duplicate values are resolved using a defined aggregation strategy such as mean, median, sum, minimum, maximum, or first occurrence.

Missing row–column combinations usually produce empty or missing cells. These should not automatically be interpreted as biological zeros. A missing value may indicate that the feature was not measured, not detected, filtered out, or absent from the input table.

The transformed matrix can be used as input for downstream ImageGP tools such as heatmaps, PCA, PCoA, clustering, correlation analysis, boxplots, scatter plots, bar plots, machine learning, differential analysis, or other matrix-based procedures.

#### Statistical model or algorithmic principle

The workflow performs a deterministic pivot or reshape operation.

Suppose the long-format table contains three selected variables:



$$
(r_i,c_i,v_i)  
$$
where:

- ($r_i$) is the row identifier for observation ($i$);
- ($c_i$) is the column identifier;
- ($v_i$) is the numerical value.

The output matrix (M) is defined as:

  

$$
M_{r,c}=v
$$
for the observation whose row identifier is ($r$), column identifier is ($c$), and value is ($v$).

For example, the following long-format table:

|Sample|Gene|Expression|
|---|---|--:|
|S1|GeneA|5.2|
|S1|GeneB|3.1|
|S2|GeneA|6.4|
|S2|GeneB|2.8|

can be converted into:

|Sample|GeneA|GeneB|
|---|--:|--:|
|S1|5.2|3.1|
|S2|6.4|2.8|

Alternatively, reversing the row and column assignments produces:

|Gene|S1|S2|
|---|--:|--:|
|GeneA|5.2|6.4|
|GeneB|3.1|2.8|

The transformation preserves the supplied values and changes only their arrangement.

If multiple observations share the same pair of identifiers:



$$
(r_i,c_i)=(r_j,c_j)  
$$
then more than one value would be assigned to the same output cell. The tool only keep the first occurrence  value.


The workflow does not inherently perform:

- normalization;    
- standardization;
- imputation;
- statistical testing;
- batch correction;
- logarithmic transformation;
- biological feature filtering;
- differential analysis.


#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this workflow when the biological objective is to convert a long-format observation table into a rectangular matrix suitable for downstream analysis.

Typical applications include:

- converting sample–gene–expression records into a sample-by-gene matrix;
- converting sample–protein–abundance records into a protein-abundance matrix;
- converting sample–metabolite–intensity records into a metabolite matrix;
- converting sample–taxon–abundance records into a microbial abundance matrix;
- converting sample–ASV–count records into an ASV count table;
- converting sample–OTU–relative-abundance records into an OTU matrix;
- converting treatment–time–measurement records into an experimental matrix;
- converting subject–phenotype–value records into a phenotype matrix;
- converting feature–condition–score records into a feature-by-condition matrix;
- preparing input for heatmaps, PCA, clustering, machine learning, correlation analysis, or differential analysis.

The input table should normally contain at least three columns:

1. a column defining the output rows;
2. a column defining the output columns;
3. a column containing the values used to fill the matrix.

Additional annotation columns may be present, but only the selected row identifier, column identifier, and value column are required for the matrix conversion.

Accepted input format:

- **XLSX** — An Excel workbook containing a long-format biological data table in a single worksheet.
- - **TXT/TSV** — A tab-delimited file containing a long-format biological data table in a single worksheet.

System demonstration file:

**Demo 1: Transform a long-format table into a wide matrix**

[Download `system_file/long_to_wide/text_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/long_to_wide/text_Demo1.txt)

The main output is a wide rectangular matrix in which:

- unique values from one identifier column become row names;
- unique values from another identifier column become column names;
- values from the selected numerical column fill the matrix cells.

#### Key biological and table parameters

- **Row identifier column** — Select the variable whose unique values will define the rows of the output matrix.
    
    Typical choices include:
    
    - sample ID;
    - gene ID;
    - protein accession;
    - metabolite ID;
    - taxon name;
    - ASV or OTU ID;
    - treatment;
    - time point;
    - subject or individual ID.
    
- **Column identifier column** — Select the variable whose unique values will define the columns of the output matrix.
    
    Typical choices include:
    
    - gene;
    - sample;
    - protein;
    - metabolite;
    - taxon;
    - treatment;
    - condition;
    - time point;
    - phenotype;
    - experimental replicate.
    
- **Column used as numeric values** — Select the numerical measurement used to fill each row–column cell.
    
    Typical choices include:
    
    - expression;
    - abundance;
    - read count;
    - normalized count;
    - relative abundance;
    - intensity;
    - concentration;
    - activity;
    - score;
    - percentage;
    - fold change;
    - phenotype value.
    
    This parameter identifies the value column rather than the biological feature itself.
    


#### Complete analysis workflow

1. **Read the long-format input table**  
    The workflow imports the Excel worksheet and checks column names, data types, missing values, and table structure.
    
2. **Identify the three matrix components**  
    Select or infer:
    
    - the row-identifier column;
    - the column-identifier column;
    - the numerical value column.
    
3. **Validate biological identifiers**  
    Check that row and column identifiers are non-empty, consistently formatted, and biologically meaningful.
    
4. **Validate the numerical value column**  
    Confirm that the selected measurement column contains valid numerical values and consistent units.
    
5. **Check duplicated row–column combinations**  
    Determine whether more than one record exists for the same row and column identifiers.
    
6. **Determine unique row and column levels**  
    Extract the unique values from the selected identifier columns.
    
7. **Construct the wide matrix**  
    Create one row for each unique row identifier and one column for each unique column identifier.
    
8. **Fill matrix cells**  
    Place each selected numerical value into the cell defined by its row and column identifiers.
    
9. **Handle missing combinations**  
    Leave unavailable combinations as missing values or apply a user-defined replacement only when biologically justified.
    
10. **Export the transformed matrix**  
    Save the wide-format table for use in downstream visualization, statistical analysis, or machine-learning workflows.
    
11. **Export reproducible information**  
    Record the selected identifier columns, value column, duplicate-handling rule, missing-value treatment, and transformation script.
    

#### Interpretation notes

Long-to-wide conversion changes the organization of the data but should not change the underlying biological measurements.

The orientation of the output matrix matters. Some downstream tools expect:

- samples in rows and features in columns;
- features in rows and samples in columns.

Users should confirm the required orientation before analysis.

A missing output cell is not necessarily equivalent to zero. Zero indicates a measured or defined value of zero, whereas a missing value may indicate absence of measurement, failed detection, filtering, or incomplete data.

The value column should use consistent units and preprocessing. Raw counts, normalized expression, percentages, concentrations, and transformed values should not be mixed in the same output matrix without an explicit rationale.

For compositional data such as microbial relative abundance, converting the table to wide format does not remove compositional constraints. For omics data, matrix conversion does not perform normalization, batch correction, or missing-value imputation.

The resulting wide matrix is a data-preparation product rather than a biological conclusion. Its correctness depends on accurate identifier mapping, duplicate handling, missing-value treatment, and orientation.

#### Required R packages and versions

Pure python scripts.

#### Original peer-reviewed paper(s)

- [Chen et al. (2022), ImageGP: An easy-to-use data visualization web server for scientific researchers](https://doi.org/10.1002/imt2.5)



### Merge matrixes

#### Official access link

<https://bic.ac.cn/BIC/#/analysis?page=b%27NQ%3D%3D%27&tool_type=tool>

#### Core function description

Merge matrices is an ImageGP tool for combining two biological data tables or matrices into a single structured dataset.

The workflow aligns the left and right matrices using user-selected identifier columns and then combines their records according to a specified merge strategy. The selected identifiers may represent sample IDs, gene IDs, transcript IDs, protein accessions, metabolite identifiers, microbial taxa, species, ASVs, OTUs, pathway names, variant IDs, subject IDs, or other stable biological entities.

Matrix merging is commonly required when biological measurements, annotations, sample metadata, statistical results, or outputs from different analysis steps are stored in separate files. Typical examples include:

- combining a gene-expression matrix with gene annotations;
- adding sample metadata to an abundance table;
- integrating transcriptomic and proteomic results using shared gene IDs;
- combining differential-analysis results from two contrasts;
- attaching taxonomic annotations to ASV or OTU abundance data;
- merging metabolite measurements with pathway annotations;
- combining predicted and experimentally measured values;
- integrating feature statistics with functional annotations;
- aligning two datasets containing partially overlapping samples or features;
- extracting records shared by two biological tables.

The workflow supports several common merge types:

- **Inner merge** retains only identifiers present in both matrices.
- **Outer merge** retains all identifiers present in either matrix.
- **Left merge** retains all identifiers from the left matrix and adds matching information from the right matrix.
- **Right merge** retains all identifiers from the right matrix and adds matching information from the left matrix.
- **Horizontal stacking (`hstack`)** appends the columns of the second matrix directly to the first matrix according to row order rather than matching identifier values.

An inner merge can also be interpreted as a data-extraction operation. Because only records with identifiers shared by both matrices are retained, it can be used to extract:

- genes measured in two omics datasets;
- samples present in both a feature table and a metadata table;
- proteins with available functional annotations;
- metabolites detected in two analytical platforms;
- ASVs or OTUs retained in both an abundance table and a taxonomy table;
- candidate features supported by two independent analyses.

The workflow performs deterministic table integration and does not modify the biological values themselves. However, the structure and number of output records depend on the selected merge columns, merge type, duplicate identifiers, missing values, and column-name conflicts.

Users should verify that the selected identifier columns refer to the same biological entities and use compatible naming systems. For example, gene symbols should not be merged directly with Ensembl IDs unless an explicit mapping has already been performed.

#### Statistical model or algorithmic principle

The workflow performs a deterministic relational join or horizontal concatenation.

Let the left matrix be: $L$
and the right matrix be: $R$

Let the selected merge keys be:
  

$$
k_L 
$$
for the left matrix and:



$$
k_R  
$$
for the right matrix.

Records are matched when:

  

$$
k_L = k_R
$$
The output depends on the selected merge type.

##### Inner merge

An inner merge retains only identifiers found in both matrices:


$$
K_{\mathrm{inner}} = 
K_L \cap K_R  
$$
where ($K_L$) and ($K_R$) are the sets of identifiers in the left and right matrices.

The resulting table contains only matched records.

Example:

Left matrix:

|Gene|Expression|
|---|--:|
|GeneA|5.2|
|GeneB|3.1|
|GeneC|7.4|

Right matrix:

|GeneID|Annotation|
|---|---|
|GeneB|Kinase|
|GeneC|Transporter|
|GeneD|Enzyme|

Inner merge result:

|Gene|Expression|Annotation|
|---|--:|---|
|GeneB|3.1|Kinase|
|GeneC|7.4|Transporter|

Because GeneA and GeneD are not shared, they are removed. The operation therefore performs both table integration and intersection-based record extraction.

##### Outer merge

An outer merge retains every identifier present in either matrix:


$$
K_{\mathrm{outer}} = 
K_L \cup K_R  
$$
Records without a matching identifier in the other matrix contain missing values in the corresponding columns.

Outer merge result:

|Gene|Expression|Annotation|
|---|--:|---|
|GeneA|5.2|missing|
|GeneB|3.1|Kinase|
|GeneC|7.4|Transporter|
|GeneD|missing|Enzyme|

This strategy is useful when the goal is to preserve the complete union of both datasets.

##### Left merge

A left merge retains every record from the left matrix:


$$
K_{\mathrm{left}} = 
K_L  
$$
Matching columns from the right matrix are added where available. Identifiers found only in the right matrix are discarded.

Left merge result:

|Gene|Expression|Annotation|
|---|--:|---|
|GeneA|5.2|missing|
|GeneB|3.1|Kinase|
|GeneC|7.4|Transporter|

This strategy is suitable when the left matrix is the primary analysis table and the right matrix supplies supplementary annotations or metadata.

##### Right merge

A right merge retains every record from the right matrix:


$$
K_{\mathrm{right}} = 
K_R  
$$
Matching columns from the left matrix are added where available. Identifiers found only in the left matrix are discarded.

Right merge result:

|GeneID|Annotation|Expression|
|---|---|--:|
|GeneB|Kinase|3.1|
|GeneC|Transporter|7.4|
|GeneD|Enzyme|missing|

This strategy is appropriate when the right matrix defines the primary set of biological records.

##### Horizontal stacking

Horizontal stacking appends columns from the right matrix to the left matrix according to row position:



$$
H_i = [L_i ; R_i]  
$$
where ($L_i$) and ($R_i$) are the ($i$)-th rows of the two matrices.

Unlike relational merges, `hstack` does not necessarily compare identifier values. The first row of the left matrix is combined with the first row of the right matrix, the second row with the second row, and so forth.

For example:

Left matrix:

|Sample|GeneA|
|---|--:|
|S1|5.2|
|S2|6.1|

Right matrix:

|GeneB|GeneC|
|--:|--:|
|3.4|8.1|
|2.9|7.5|

Horizontal stack result:

|Sample|GeneA|GeneB|GeneC|
|---|--:|--:|--:|
|S1|5.2|3.4|8.1|
|S2|6.1|2.9|7.5|

This operation is valid only when the row order and row number of the two matrices correspond exactly. If the rows represent different samples or are ordered differently, horizontal stacking can silently associate unrelated biological records.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this workflow when the biological objective is to integrate, align, annotate, filter, or horizontally combine two structured biological tables.

Typical applications include:

- adding gene annotations to expression data;
- adding sample phenotypes to an abundance matrix;
- merging differential-expression results with pathway annotations;
- integrating transcript and protein measurements using common identifiers;
- combining taxonomic classification with ASV or OTU abundance;
- attaching metabolite class or pathway information to metabolomics results;
- merging variant statistics with genomic annotations;
- combining prediction results from multiple algorithms;
- extracting features detected in two independent datasets;
- retaining the union of features from two experiments;
- preserving one primary table while adding information from another;
- horizontally combining matrices that contain exactly aligned rows.

The two input matrices should contain:

- at least one compatible identifier column for relational merging; or
- the same number and order of rows for horizontal stacking.

Accepted input format:

- **XLSX** — Excel workbooks containing one biological data table per input file.
* **TSV/TXT** -  A tab-delimited file containing one biological data table.

System demonstration files:

**Demo 1: Two example matrices for merging**

[Download `system_file/matrix_combined/text_1_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/matrix_combined/text_1_Demo1.txt)

[Download `system_file/matrix_combined/text_2_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/matrix_combined/text_2_Demo1.txt)

The main output is a merged biological table whose records and columns depend on the selected merge strategy.


#### Key biological and table parameters

- **Column used for merging in left matrix** — Select the identifier column in the left matrix used to match records with the right matrix.
    
    Typical values include:
    
    - sample ID;
    - gene ID;
    - transcript ID;
    - protein accession;
    - metabolite ID;
    - taxon name;
    - ASV or OTU ID;
    - pathway ID;
    - variant ID;
    - subject ID.
    
    The selected column should contain stable identifiers and should represent the same type of biological entity as the merge column selected from the right matrix.
    
- **Column used for merging in right matrix** — Select the identifier column in the right matrix used to match records with the left matrix. The column name does not need to be identical to that in the left matrix, but the identifier values must use a compatible system. For example, a column named `Gene` can be merged with a column named `GeneID` when both contain the same gene identifiers.
    
- **Combined type** — Select the strategy used to combine the two matrices.
    
    - `Inner` retains only identifiers shared by both matrices.
    - `Outer` retains the union of identifiers from both matrices.
    - `Left` retains all records from the left matrix.
    - `Right` retains all records from the right matrix.
    - `Hstack` combines columns according to row position without requiring identifier matching.
    
    Default: `Outer`.
    
- **Whether to keep index** — Determine whether the original row index is retained in the exported result.
    
    - `True` preserves the current index as an output column or row label.
    - `False` exports the merged table without retaining the original index.
    
    Default: `False`.
    
    The index should be retained only when it contains meaningful identifiers or is needed to trace records back to the input matrices. Automatically generated row numbers usually do not need to be preserved.
    

#### Choosing the appropriate merge type

##### Use Inner when:

- only common genes, samples, proteins, metabolites, or taxa are required;
- two omics matrices need to be restricted to shared features;
- only annotated features should be retained;
- a feature list needs to be filtered against a reference list;
- records supported by two analyses need to be extracted.

Inner merge functions as both a merge and an intersection-based extraction.

##### Use Outer when:

- all records from both matrices should be preserved;
- the union of two feature lists is required;
- datasets contain partially overlapping features;
- missing measurements should remain visible;
- downstream processing will handle missing values explicitly.

##### Use Left when:

- the left matrix is the primary dataset;
- annotations or metadata need to be appended;
- all left-side genes, samples, or features must be preserved;
- unmatched records in the right matrix can be ignored.

##### Use Right when:

- the right matrix is the primary dataset;
- all right-side records must be retained;
- information from the left matrix is supplementary;
- the output should follow the feature universe of the right matrix.

##### Use Hstack when:

- both matrices contain exactly the same observations in exactly the same row order;
- columns represent different measurements for the same samples or features;
- identifier-based matching is unnecessary;
- row alignment has already been verified.

`Hstack` should not be used merely because two tables contain the same number of rows. Equal row count does not guarantee biological correspondence.

#### Duplicate identifiers and many-to-many merging

A merge key should ideally occur once in each matrix.

If a key occurs multiple times in one or both matrices, the merge may produce duplicated or expanded output rows.

For example:

Left matrix:

|Gene|Sample|
|---|---|
|GeneA|S1|
|GeneA|S2|

Right matrix:

|Gene|Pathway|
|---|---|
|GeneA|P1|
|GeneA|P2|

Merging by `Gene` produces four combinations:

|Gene|Sample|Pathway|
|---|---|---|
|GeneA|S1|P1|
|GeneA|S1|P2|
|GeneA|S2|P1|
|GeneA|S2|P2|

This is a valid many-to-many relational join, but it may be unintended.


#### Complete analysis workflow

1. **Define the biological integration objective**  
    Determine whether the goal is to retain shared records, retain all records, preserve one primary matrix, or append aligned columns.
    
2. **Load the two input matrices**  
    Read and validate the left and right Excel tables.
    
3. **Inspect matrix structure**  
    Check column names, row numbers, identifier types, missing values, duplicated records, and measurement units.
    
4. **Select merge columns**  
    Choose compatible identifier columns from the left and right matrices.
    
5. **Standardize identifiers**  
    Harmonize capitalization, prefixes, accession versions, taxonomic levels, data types, whitespace, and naming conventions.
    
6. **Check merge-key uniqueness**  
    Determine whether each identifier occurs once or multiple times in either matrix.
    
7. **Select the merge strategy**  
    Choose `Inner`, `Outer`, `Left`, `Right`, or `Hstack` according to the biological objective.
    
8. **Validate row alignment for Hstack**  
    Confirm that both matrices have identical row numbers, order, and biological observation units.
    
9. **Perform the matrix merge**  
    Combine the records according to identifier matches or row positions.
    
10. **Resolve duplicated column names**  
    Distinguish columns with the same name using clear suffixes or rename them before merging.
    
11. **Inspect unmatched identifiers**  
    Review records present only in the left or right matrix.
    
12. **Inspect missing values**  
    Determine whether missing cells represent absent matches, unavailable measurements, failed annotations, or true biological absence.
    
13. **Check output dimensions**  
    Compare the number of rows and columns before and after merging to detect unexpected duplication or record loss.
    
14. **Decide whether to retain the index**  
    Preserve the index only when it has biological or traceability value.
    
15. **Export the merged matrix**  
    Save the combined table for downstream statistical analysis, visualization, annotation, or machine learning.
    

#### Interpretation notes

Matrix merging is a data-management operation rather than a statistical analysis. It changes which records and columns appear together but does not establish a biological relationship between them.

An inner merge can substantially reduce the number of records because it retains only identifiers shared by both matrices. This may be desirable for extracting common features, but it can also introduce selection bias if unmatched features are biologically meaningful.

An outer merge preserves all identifiers but may create many missing values. Missing cells should not automatically be replaced with zero because “not matched” and “measured as zero” have different meanings.

Left and right merges are asymmetric. The choice determines which matrix defines the retained biological universe.

Horizontal stacking is especially sensitive to row order. If the two matrices are misaligned, the resulting table may associate measurements with the wrong samples or features without producing an obvious software error.

Identifier compatibility must be verified before merging. Common problems include:

- gene symbols mixed with Ensembl identifiers;
- protein accessions with and without version suffixes;
- uppercase and lowercase differences;
- leading or trailing spaces;
- numeric identifiers imported as different data types;
- taxonomic names compared at different classification levels;
- duplicate metabolite names referring to different chemical entities;
- sample names containing inconsistent prefixes or separators.

Column-name conflicts should also be examined. If both matrices contain columns such as `Expression`, `Group`, or `Pvalue`, the output should make their origins clear.

After merging, users should always inspect:

- output row count;
- output column count;
- number of matched identifiers;
- number of left-only identifiers;
- number of right-only identifiers;
- duplicate-key expansion;
- missing-value distribution;
- consistency of sample and feature labels.

The merged table is suitable for downstream analysis only when biological identifiers, row correspondence, measurement units, and missing values have been handled correctly.
#### Required R packages and versions

Pure python script.

#### Original peer-reviewed paper(s)

- [Chen et al. (2022), ImageGP: An easy-to-use data visualization web server for scientific researchers](https://doi.org/10.1002/imt2.5)



### Wide to long matrix

#### Official access link


<https://bic.ac.cn/BIC/#/analysis?page=b%27OA%3D%3D%27&tool_type=tool>

#### Core function description

Wide to long matrix is an ImageGP tool for converting a wide biological matrix into a long-format table.

In a wide matrix, one row usually represents a sample, gene, protein, metabolite, microbial taxon, individual, or another biological entity, while multiple columns contain measurements for different samples, features, conditions, time points, or experimental variables.

The workflow retains one or more identifier columns and converts the remaining measurement columns into two new columns:

- a variable column containing the original column names;
- a value column containing the corresponding numerical or categorical values.

For example, a wide gene-expression matrix may contain one gene identifier column followed by expression columns for several samples:

|Gene|Sample1|Sample2|Sample3|
|---|--:|--:|--:|
|GeneA|5.2|6.1|4.8|
|GeneB|3.4|2.9|3.7|

After conversion, the long-format table becomes:

|Gene|Sample|Expression|
|---|---|--:|
|GeneA|Sample1|5.2|
|GeneA|Sample2|6.1|
|GeneA|Sample3|4.8|
|GeneB|Sample1|3.4|
|GeneB|Sample2|2.9|
|GeneB|Sample3|3.7|

In this example, `Gene` is retained as the ID variable, the original sample-column names are stored in a new `Sample` column, and the expression measurements are stored in a value column.

The workflow can be applied to many biological data types, including:

- gene or transcript expression matrices;
- protein or peptide abundance matrices;
- metabolite or lipid intensity matrices;
- microbial taxon, species, ASV, or OTU abundance tables;
- pathway or functional-profile matrices;
- DNA methylation or chromatin-accessibility matrices;
- genotype or variant matrices;
- phenotype and clinical measurement tables;
- enzyme activity, fluorescence, concentration, growth, or yield data;
- time-course and dose-response matrices.

Long-format data are commonly required by statistical and visualization systems because each row represents one observation and each variable is stored in a separate column. This structure is suitable for bar plots, boxplots, violin plots, scatter plots, line plots, histograms, faceting, grouped summaries, mixed models, and many other downstream analyses.

The transformation changes only the organization of the data. It does not normalize, aggregate, scale, filter, average, or statistically analyze the supplied values.

Wide-to-long conversion is the inverse of long-to-wide conversion. However, the two operations are fully reversible only when identifiers are preserved and each identifier–variable combination corresponds to one unambiguous value.

#### Statistical model or algorithmic principle

The workflow performs a deterministic unpivot, melt, or reshape operation.

Suppose the wide matrix contains:

- one or more identifier columns;
- (m) measurement columns.

Let the identifier for row (i) be:



$$
r_i  
$$
and let the measurement columns be:



$$
c_1,c_2,\ldots,c_m  
$$
with corresponding values:



$$
x_{i1},x_{i2},\ldots,x_{im}  
$$
The workflow converts each original row into ($m$) long-format records:



$$
(r_i,c_j,x_{ij}), \quad j=1,2,\ldots,m  
$$
The original measurement-column name ($c_j$) is stored in the new variable column, and the corresponding cell value ($x_{ij}$) is stored in the value column.

For example:



$$
\begin{array}{c|ccc}  
\text{Gene} & S1 & S2 & S3\  
\hline  
G1 & 2 & 5 & 7  
\end{array} 
$$
is transformed into:



$$
\begin{array}{c|c|c}  
\text{Gene} & \text{Sample} & \text{Value}\  
\hline  
G1 & S1 & 2\  
G1 & S2 & 5\  
G1 & S3 & 7  
\end{array} 
$$
If the input contains (n) rows and (m) measurement columns, the output generally contains:



$$
n \times m  
$$
rows, excluding measurement cells that are intentionally omitted by the implementation.

The tool preserves the supplied values. Missing values remain missing unless a separate missing-value operation is applied.

No statistical inference is performed.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to convert a wide biological matrix into a long-format observation table for downstream visualization, statistical analysis, annotation, grouping, or data integration.

Typical applications include:

- converting a gene-by-sample expression matrix into gene–sample–expression records;
- converting a protein-abundance matrix into protein–sample–abundance records;
- converting a metabolite matrix into metabolite–sample–intensity records;
- converting a taxon-abundance table into taxon–sample–abundance records;
- converting an ASV or OTU matrix into long-format microbial abundance data;
- converting a time-course matrix into subject–time–measurement records;
- converting a dose-response matrix into sample–dose–response records;
- preparing data for grouped bar plots or stacked bar plots;
- preparing matrices for boxplots, violin plots, scatter plots, or line plots;
- combining measurements with sample metadata;
- applying grouped summaries or statistical models;
- preparing tidy data for R, Python, or other analysis software.

The input should usually contain:

1. one or more identifier columns;
2. two or more measurement or variable columns to be converted into long format.
    

Accepted input format:

- **XLSX** — An Excel workbook containing a wide biological matrix in a single worksheet.
- **TSV/TXT** —  A tab-delimited file containing a wide biological matrix.    

System demonstration file:

**Demo 1: Transform a wide matrix into a long-format table**

[Download `system_file/wide_to_long/text_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/wide_to_long/text_Demo1.txt)

The main output is a long-format table containing:

- the retained identifier column or columns;
- a variable column containing the original wide-matrix column names;
- a value column containing the corresponding cell values.


#### Key biological and table parameters

- **ID variable** — Select the column that should remain unchanged as the identifier for each biological entity during conversion.
    
    Typical choices include:
    
    - sample ID;
    - gene ID;
    - transcript ID;
    - protein accession;
    - metabolite ID;
    - taxon name;
    - ASV or OTU ID;
    - pathway ID;
    - subject ID;
    - treatment ID;
    - experimental replicate.
    
    The selected ID variable is repeated across the corresponding long-format rows so that every transformed observation remains linked to its original biological entity.
    
    The identifier should be stable, non-empty, and unique where appropriate. If one column is insufficient to identify each row, multiple identifier columns or a combined identifier may be required.
    
- **Column name in long matrix for saving all variables** — Specify the name of the new column used to store the original wide-matrix measurement-column names.
    
    For example, original columns such as:
    
    - `Sample1`, `Sample2`, and `Sample3`;
    - `Control`, `Treatment1`, and `Treatment2`;
    - `Day0`, `Day3`, and `Day7`;
    - `GeneA`, `GeneB`, and `GeneC`;
    
    may be stored under a new column named:
    
    - `Sample`;
    - `Condition`;
    - `Time`;
    - `Feature`;
    - `variable`.
    
    Default: `variable`.
    
    The selected name should reflect the biological meaning of the original columns whenever possible. For example, `Sample` is more informative than `variable` when the original columns represent samples.
    

- **Column name for values** — Specify the name of the new column used to store the original cell values, such as `Expression`, `Abundance`, `Intensity`, or `value`.
    

#### Complete analysis workflow

1. **Read the wide-format input matrix**  
    The workflow imports the Excel worksheet and checks column names, data types, missing values, and table structure.
    
2. **Identify the biological observation unit**  
    Determine whether each input row represents a sample, gene, protein, metabolite, taxon, subject, or another biological entity.
    
3. **Select the ID variable**  
    Choose the column that will remain fixed and identify the original rows after conversion.
    
4. **Identify measurement columns**  
    Treat the remaining selected columns as variables to be converted from wide format into long format.
    
5. **Define the variable-column name**  
    Specify the output column name used to store the original measurement-column names.
    
6. **Define the value-column name**  
    Store the corresponding cell values in a suitable value column, such as `value`, `Expression`, `Abundance`, or `Intensity`.
    
7. **Validate identifiers**  
    Check missing identifiers, duplicated identifiers, inconsistent formatting, and whether one or more columns are required to uniquely define each input row.
    
8. **Validate measurement values**  
    Check numerical types, missing values, incompatible units, and mixed data types across the columns to be transformed.
    
9. **Reshape each matrix row**  
    Convert every selected measurement column into a separate long-format record.
    
10. **Repeat identifier values**  
    Copy the relevant ID value into each long-format record derived from the same original row.
    
11. **Preserve missing values appropriately**  
    Retain missing cells as missing observations unless there is an explicit reason to remove or replace them.
    
12. **Check output dimensions**  
    Confirm that the number of output rows is consistent with the number of input rows and transformed measurement columns.
    
13. **Inspect variable names**  
    Verify that original column names were transferred correctly into the new variable column.
    
14. **Export the long-format table**  
    Save the transformed data for downstream plotting, statistical analysis, annotation, or integration.
    

#### Common biological conversion patterns

**Gene-by-sample matrix**

Input:

- rows: genes;
- columns: samples;
- cells: gene-expression values.

Output:

- gene;
- sample;
- expression.

This structure is suitable for comparing gene expression across samples, tissues, treatments, or groups.

**Sample-by-feature matrix**

Input:

- rows: samples;
- columns: genes, proteins, metabolites, or taxa;
- cells: abundance values.

Output:

- sample;
- feature;
- abundance.

This structure is suitable for stacked bar plots, grouped summaries, feature-level filtering, and integration with metadata.

**Time-course matrix**

Input:

- rows: samples or subjects;
- columns: time points;
- cells: measurements.

Output:

- sample or subject;
- time point;
- measurement.

This structure is suitable for line plots, repeated-measure analyses, and time-dependent comparisons.

**Treatment-response matrix**

Input:

- rows: genes, compounds, strains, or experimental units;
- columns: treatments or doses;
- cells: response values.

Output:

- feature;
- treatment or dose;
- response.

This structure supports dose-response visualization, treatment comparison, and grouped statistical analysis.

**Microbial abundance matrix**

Input:

- rows: taxa, ASVs, or OTUs;
- columns: samples;
- cells: counts or relative abundances.

Output:

- taxon, ASV, or OTU;
- sample;
- abundance.

The long-format table can then be merged with sample metadata or taxonomic annotations and used for stacked bar plots, boxplots, prevalence summaries, or differential-abundance workflows.

#### Relationship to long-to-wide conversion

Wide-to-long and long-to-wide transformations reorganize the same conceptual data in opposite directions.

Wide to long:



$$
\text{matrix}  
\rightarrow  
\text{identifier}+\text{variable}+\text{value}  
$$
Long to wide:



$$
\text{identifier}+\text{variable}+\text{value}  
\rightarrow  
\text{matrix}  
$$
The transformations are reversible when:

- all identifiers are retained;
- variable names remain unique;
- each identifier–variable combination has one value;
- missing values are preserved consistently;
- no aggregation or filtering is performed.

They may not be fully reversible when:

- identifiers are duplicated or removed;
- several values are aggregated into one cell;
- missing values are replaced or discarded;
- variable names are modified inconsistently;
- different measurement types are mixed in the same value column.

#### Interpretation notes

Wide-to-long conversion changes table structure, not biological meaning.

The new variable column contains the original column names. Users should ensure that those names represent one consistent biological dimension, such as samples, time points, treatments, genes, or proteins.

Columns representing fundamentally different types of information should not usually be collapsed into the same variable and value columns. For example, gene expression, sample age, treatment group, and sequencing depth should not be melted together unless this structure is explicitly required.

The output value column should contain compatible data types and units. Combining raw counts, normalized values, percentages, and concentrations into one value column can make downstream analysis invalid or ambiguous.

Missing values should not automatically be converted to zero. A missing measurement and a measured value of zero have different biological meanings.

When an ID variable is not unique, repeated output rows may still be valid, but additional identifiers may be needed to distinguish samples, replicates, time points, or features.

The number of rows typically increases substantially after conversion. This is expected because each original matrix cell becomes a separate observation in the long-format table.

Long format is particularly suitable for plotting and grouped analysis, but wide format may remain preferable for matrix algebra, PCA, clustering, heatmaps, correlation analysis, and machine-learning input.

The transformed table should be checked for:

- correct identifier repetition;
- correct variable names;
- correct value mapping;
- expected output dimensions;
- missing-value preservation;
- consistent units;
- duplicated identifier–variable combinations.

The output is a data-preparation result rather than a biological conclusion. Its reliability depends on correct identification of the fixed ID variables and the measurement columns to be transformed.
#### Required R packages and versions

Pure python scripts.

#### Original peer-reviewed paper(s)

- [Chen et al. (2022), ImageGP: An easy-to-use data visualization web server for scientific researchers](https://doi.org/10.1002/imt2.5)





### Explode matrix

#### Official access link

<https://bic.ac.cn/BIC/#/analysis?page=b%27NDI%3D%27&tool_type=tool>

#### Core function description

Explode matrix is an ImageGP tool for converting multiple values stored in a single table cell into separate rows.

In many biological result tables, one record may be associated with several genes, proteins, metabolites, pathways, functional terms, microbial taxa, diseases, compounds, samples, or other attributes. These multiple elements are often stored together in one cell and separated by symbols such as `/`, `;`, `,`, or `|`.

The tool splits the selected multi-value column according to a user-defined separator and creates one output row for each individual element. Values in the other columns are repeated so that every output row represents one explicit one-to-one relationship.

For example, an enrichment-result table may contain one pathway and several associated genes:

|Pathway|Genes|P value|
|---|---|--:|
|Terpenoid biosynthesis|GeneA/GeneB/GeneC|0.001|

After exploding the `Genes` column using `/` as the separator, the output becomes:

|Pathway|Genes|P value|
|---|---|--:|
|Terpenoid biosynthesis|GeneA|0.001|
|Terpenoid biosynthesis|GeneB|0.001|
|Terpenoid biosynthesis|GeneC|0.001|

The original one-to-many relationship is therefore transformed into multiple one-to-one records:


$$
\text{Pathway}  
\rightarrow  
\text{GeneA}  
$$
$$
\text{Pathway}  
\rightarrow  
\text{GeneB}  
$$
$$
\text{Pathway}  
\rightarrow  
\text{GeneC}  
$$
This representation is particularly useful for constructing biological networks. The unchanged column can serve as a source node, and each exploded element can serve as a target node. The resulting table can be used directly or after minor formatting as an edge list for gene–pathway, protein–function, compound–target, taxon–sample, disease–gene, or other biological networks.

Exploding a multi-value column is also useful for data-property analysis. Once combined values are separated into individual records, users can count element occurrence, calculate frequencies, merge annotations, compare groups, construct contingency tables, perform enrichment summaries, or examine how individual attributes are distributed across biological entities.

Typical applications include:

- expanding gene lists associated with GO terms or KEGG pathways;
- converting pathway–gene relationships into network edges;
- splitting multiple functional annotations assigned to one protein;
- expanding compound–target or drug–disease associations;
- separating multiple taxa, species, or ecological annotations;
- expanding sample-associated metadata or categorical labels;
- separating transcript, isoform, domain, motif, or ortholog lists;
- preparing multi-valued annotations for counting, grouping, filtering, or merging;
- converting database records into normalized relational tables.

The tool changes only the table structure. It does not infer new biological relationships, modify measurements, perform statistical testing, or determine whether the listed associations are functionally important.

#### Statistical model or algorithmic principle

The workflow performs a deterministic split-and-expand operation.

Suppose an input row contains:


$$
(x_i, a_{i1}/a_{i2}/\cdots/a_{ik})  
$$
where:

- ($x_i$) represents the values in columns that remain unchanged;
- ($a_{i1},a_{i2},\ldots,a_{ik}$) are multiple elements stored in the selected column;
- `/` is the chosen separator.

The row is transformed into:


$$
(x_i,a_{i1}) 
$$
$$
(x_i,a_{i2})  
$$
$$
\vdots  
$$
$$
(x_i,a_{ik})  
$$
Thus, one input row produces (k) output rows.

More generally, if the value in the selected column is:



$$
s_i=a_{i1}\delta a_{i2}\delta\cdots\delta a_{ik}  
$$
where (\delta) is the selected separator, then the workflow applies:



$$
\operatorname{split}(s_i,\delta) = 
{a_{i1},a_{i2},\ldots,a_{ik}}  
$$
and creates one row for each resulting element.

All values from the non-exploded columns are copied to every derived row.

If the input table contains (n) rows and row (i) contains ($k_i$) separated elements, the output contains approximately:

$$
\sum_{i=1}^{n} k_i 
$$
rows, excluding empty or invalid elements according to the implementation.

The workflow does not perform:

- statistical inference;
- normalization;
- aggregation;
- deduplication;
- identifier mapping;
- network centrality analysis;
- enrichment analysis;
- biological validation.

These operations should be performed separately when required.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this workflow when the biological objective is to convert a multi-value column into individual records so that each row represents one explicit biological relationship or attribute assignment.

Typical applications include:

- converting GO-term–gene lists into GO-term–gene pairs;
- converting KEGG-pathway–gene lists into pathway–gene network edges;
- expanding protein–domain or protein–function annotations;
- separating multiple genes associated with one disease;
- expanding compound–target relationships;
- separating several pathways assigned to one metabolite;
- expanding taxon–sample or taxon–environment associations;
- separating ortholog, paralog, transcript, isoform, or motif lists;
- converting multi-valued metadata into normalized table records;
- counting the occurrence of individual annotations;
- preparing data for network visualization;
- preparing data for relational merging or grouped summaries;
- converting enrichment results into gene–term bipartite networks.

The input table should contain:

1. one column with multiple elements stored in each cell;
2. one or more columns describing the corresponding biological entity, measurement, group, or annotation;
3. a consistent separator between elements in the multi-value column.

Accepted input format:

- **XLSX** — An Excel workbook containing a structured biological table in a single worksheet.
- **TSV/TXT** — A TAB delimited file containing a structured biological table.

System demonstration file:

**Demo 1: Convert GO-enrichment gene lists into multiple rows for pathway–gene network visualization**

[Download `system_file/explodeMatrix/text_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/explodeMatrix/text_Demo1.txt)

The main output is an expanded long-format table in which each row contains one element from the original multi-value cell.

#### Key biological and table parameters

- **Column for exploding** — Select the column containing multiple elements that should be separated into individual rows.
    
    Typical examples include:
    
    - gene lists;
    - protein lists;
    - metabolite lists;
    - pathway lists;
    - GO terms;
    - KEGG pathways;
    - taxonomic annotations;
    - disease terms;
    - compound targets;
    - orthologs or paralogs;
    - domains or motifs;
    - sample attributes;
    - database accessions.
    
    The selected column should contain values separated using a consistent delimiter.
    
    This parameter identifies the multi-value column to be expanded. It does not identify a single biological feature represented by the whole input table.
    
- **Item separator in exploding column** — Specify the character or string used to separate multiple elements within the selected column.
    
    Common separators include:
    
    - `/`;
    - `;`;
    - `,`;
    - `|`;
    - tab;
    - another user-defined delimiter.
    
    Default: `/`.
    
    The separator should match the actual format of the input data. An incorrect separator may leave the values unsplit or divide identifiers incorrectly.
    
    For example, if the input contains:
    
    ```text
    GeneA;GeneB;GeneC
    ```
    
    the separator should be `;`.
    

#### Common biological use cases

**Pathway–gene network construction**

An enrichment table may contain one pathway per row and a delimited list of associated genes. Exploding the gene-list column generates one pathway–gene pair per row.

The output can be interpreted as an edge list:

|Source|Target|
|---|---|
|Pathway1|GeneA|
|Pathway1|GeneB|
|Pathway2|GeneB|

This table can be used to construct a bipartite pathway–gene network.

**Protein–function annotation expansion**

One protein may contain several GO terms, domains, motifs, or functional annotations in one cell. Exploding the annotation column creates one protein–annotation record per row.

The expanded table supports:

- annotation-frequency counting;
- functional grouping;
- protein–function network construction;
- merging with external annotation tables.

**Compound–target or disease–gene relationships**

A compound or disease record may contain several target genes. Exploding the target column generates explicit compound–gene or disease–gene relationships.

These relationships can be used for:

- knowledge-graph construction;
- network visualization;
- target-frequency analysis;
- pathway annotation;
- cross-dataset integration.

**Microbial and ecological annotations**

One sample, taxon, or sequence may be associated with several habitats, functions, hosts, or taxonomic labels. Exploding these values converts them into individual relationship records suitable for counting and network analysis.

**Data-property analysis**

After exploding a column, individual elements can be grouped and counted.

For example, users can calculate:

- how many pathways contain each gene;
- how many proteins contain each domain;
- how many compounds target each protein;
- how frequently each annotation occurs;
- which attributes are shared across groups;
- which nodes have many relationships.

The explode operation itself does not calculate these statistics, but it prepares the data for such analyses.

#### Complete analysis workflow

1. **Read the input table**  
    The workflow imports the Excel worksheet and checks the table structure, column names, missing values, and data types.
    
2. **Identify the multi-value column**  
    Select the column containing several elements within one cell.
    
3. **Specify the separator**  
    Define the delimiter used to separate the elements, such as `/`, `;`, `,`, or `|`.
    
4. **Validate separator consistency**  
    Inspect whether the selected separator is used consistently across the column.
    
5. **Split cell contents**  
    Divide each non-empty cell into a list of individual elements according to the separator.
    
6. **Trim unnecessary whitespace**  
    Remove leading and trailing spaces from the separated values where supported.
    
7. **Create one row per element**  
    Expand each input row into multiple output rows so that the exploded column contains only one value per row.
    
8. **Repeat unchanged columns**  
    Copy identifiers, groups, measurements, P values, annotations, and other columns from the original row into each derived row.
    
9. **Handle empty elements**  
    Detect empty strings caused by consecutive or trailing separators and remove or report them according to the workflow settings.
    
10. **Inspect duplicated relationships**  
    Determine whether the same entity–attribute pair occurs more than once after expansion.
    
11. **Validate output dimensions**  
    Compare the number of input and output rows and confirm that the expansion is consistent with the number of separated elements.
    
12. **Export the exploded matrix**  
    Save the expanded table for network construction, property analysis, merging, filtering, counting, or visualization.
    

#### Interpretation notes

The explode operation converts one-to-many relationships stored in one cell into multiple one-to-one table records. It does not create new associations; it only makes existing associations explicit.

All non-exploded columns are repeated in the generated rows. A *P value*, fold change, abundance, pathway description, or group label repeated after expansion still belongs to the original record unless it was originally calculated for each individual exploded element.

For example, if a pathway-level *P value* is repeated across several pathway–gene rows, it should not be interpreted as a gene-level *P value*.

The selected separator must be chosen carefully. Some biological identifiers may themselves contain commas, semicolons, slashes, or vertical bars. Splitting such identifiers using the same character can corrupt the data.

Whitespace should usually be removed after splitting. Otherwise, `GeneA` and `GeneA` may be treated as different identifiers.

Empty elements may be generated when a cell contains:

- repeated separators;
- a separator at the beginning or end;
- missing content between separators.

These records should be inspected before downstream analysis.

Duplicate entity–attribute pairs may arise because:

- the original table contains repeated rows;
- the same element appears more than once in a cell;
- several source records produce the same relationship;
- annotations are duplicated across databases.

Whether duplicates should be retained, counted, or removed depends on the biological objective.

For network construction, each exploded row can represent one edge. However, repeated edges may affect edge weights, degree statistics, and network topology. Users should decide whether repeated relationships represent independent evidence or redundant records.

For attribute-frequency analysis, exploding a table changes the unit of counting. Counts after expansion represent the occurrence of individual relationships, not necessarily the number of unique biological entities. Distinct counting may be required when one entity contains the same annotation multiple times.

Missing values should not automatically be interpreted as absence of a biological relationship. They may indicate incomplete annotation, unavailable data, parsing problems, or genuinely empty associations.

The resulting table should be checked for:

- correct separator recognition;
- one element per exploded row;
- preservation of original identifiers;
- correct repetition of other columns;
- removal of unintended whitespace;
- empty elements;
- duplicated relationships;
- expected output row number.

The output is a normalized relationship table suitable for network construction, annotation analysis, grouped counting, matrix merging, and downstream visualization. Its biological reliability depends on the correctness and consistency of the original multi-value annotations.
#### Required R packages and versions

Pure Python script.

#### Original peer-reviewed paper(s)

- [Chen et al. (2022), ImageGP: An easy-to-use data visualization web server for scientific researchers](https://doi.org/10.1002/imt2.5)



## Bioinformatics analysis


### Batch correction

#### Official access link

[https://bic.ac.cn/BIC/#/analysis?page=b%27MTQy%27&tool_type=tool](https://bic.ac.cn/BIC/#/analysis?page=b%27MTQy%27&tool_type=tool)

#### Core function description

Batch correction is an ImageGP tool for detecting, evaluating, and reducing unwanted technical variation or other confounding effects in high-dimensional biological data.

Batch effects are systematic differences among samples that arise from technical or experimental factors rather than the biological process of primary interest. Common sources include:

* sequencing batch;
* library-preparation batch;
* experimental date;
* laboratory;
* sequencing platform;
* microarray platform;
* sample-processing batch;
* reagent lot;
* experimental operator;
* study or project source;
* other known or unknown technical factors.

These effects can obscure true biological patterns or create artificial separation among samples.

Conceptually:

$$
\text{Observed data} =

\text{biological variation}
+
\text{batch/confounding variation}
+
\text{residual variation}
$$


The objective of batch correction is to reduce unwanted variation while preserving biological variation that should remain in the dataset.

The ImageGP tool supports two major scenarios:

1. **Known batch or confounding factors** — users specify batch or covariate columns from the sample metadata;
2. **Unknown hidden factors** — the workflow can use Surrogate Variable Analysis (SVA) to estimate latent sources of unwanted variation.

The workflow supports different input data types. Processing depends on whether the input represents sequencing read counts or an already quantitative/normalized data matrix.

For **reads count data**, the workflow first performs library-size normalization and converts counts to log-CPM values before evaluating or removing batch effects:

$$
\text{raw counts}
\rightarrow
\text{edgeR normalization}
\rightarrow
\log_2\text{-CPM}
\rightarrow
\text{batch assessment/correction}
$$

In the current implementation, reads counts are converted to an edgeR `DGEList`, zero-only features are removed, normalization factors are estimated using `calcNormFactors()`, and normalized expression values are generated using `cpm(..., log=TRUE)`. When the workflow is used specifically for batch correction, the script does not apply the differential-expression-oriented `filterByExpr()` filtering step.

For **other quantitative data**, such as:

* normalized expression values;
* TPM;
* CPM;
* RPM;
* FPKM;
* microarray expression;
* DNA methylation measurements;
* other continuous omics matrices;

the workflow uses the supplied matrix directly for batch assessment and correction, with automatic log2 transformation when the numerical distribution indicates that the data are likely still on a non-logarithmic scale. The script determines this from distributional quantiles and, when required, applies:

$$
x'=\log_2(x+1)
$$

before subsequent processing.

Optional quantile normalization can also be applied to suitable continuous data using `limma::normalizeBetweenArrays(..., method="quantile")`.

Batch correction can then be performed using:

* **ComBat** for a known categorical batch variable;
* **limma::removeBatchEffect** for known batch factors and/or numerical covariates;
* **SVA** for automatically detecting hidden surrogate variables;
* an **automatic strategy** that selects among available correction approaches according to the supplied batch information, design-matrix structure, and correction quality.

The workflow can additionally generate quality-assessment plots before and after correction to help users determine whether technical structure has been reduced while biologically meaningful sample relationships remain visible.

Typical outputs include:

* normalized data matrix;
* batch-corrected data matrix;
* detected surrogate variables;
* PCA coordinates and plots;
* MDS plots;
* sample correlation matrix and heatmap;
* sample distribution plots;
* correction-quality summaries;
* reproducible analysis settings.

This tool performs preprocessing and unwanted-variation correction. It does **not** imply that every source of non-biological variation can be completely removed, and batch correction should not be used to compensate for fundamentally confounded experimental designs.

#### Statistical model or algorithmic principle

Suppose the observed value for feature $i$ in sample $j$ is:

$$
Y_{ij}
$$

A simplified model can be written as:

$$
Y_{ij} = 

\mu_i
+
X_j\beta_i
+
B_j\gamma_i
+
Z_j\alpha_i
+
\epsilon_{ij}
$$

where:

* $\mu_i$ is the baseline value for feature $i$;
* $X_j$ represents biological variables that should be preserved;
* $B_j$ represents known batch factors;
* $Z_j$ represents measured covariates or latent surrogate variables;
* $\epsilon_{ij}$ represents residual variation.

Batch correction attempts to estimate and remove the unwanted terms associated with:

$$
B_j\gamma_i
$$

and/or:

$$
Z_j\alpha_i
$$

while retaining variation associated with biological variables of interest.

The exact strategy depends on the information available to the user.

#### 1. Reads-count normalization

Raw sequencing counts are affected by differences in sequencing depth and library composition.

For reads-count input, the workflow therefore does not apply batch correction directly to raw counts.

Instead:

$$
\text{raw reads count}
\rightarrow
\text{normalization factors}
\rightarrow
\text{log-CPM matrix}
$$

The script uses edgeR to create a `DGEList`, estimates normalization factors using:

```text
calcNormFactors()
```

and generates log-transformed counts per million using:

```text
cpm(..., log=TRUE)
```

before downstream batch-effect assessment or correction.

This step reduces library-size and compositional differences among sequencing samples before technical batch effects are evaluated.

The normalized matrix is also exported for inspection.

#### 2. Known categorical batch effects: ComBat

When a categorical batch variable is known, such as:

```text
Batch1
Batch2
Batch3
```

or metadata such as:

```text
Sequencing_Run
Laboratory
Project_ID
Plate
```

the workflow can use ComBat from the `sva` package.

Conceptually, ComBat models feature-specific batch effects and adjusts the data so that systematic location and scale differences associated with batches are reduced.

For feature $i$ and sample $j$, a simplified representation is:

$$
Y_{ij} = 

\alpha_i
+
X_j\beta_i
+
\gamma_{ib(j)}
+
\delta_{ib(j)}\epsilon_{ij}
$$

where:

* $X_j\beta_i$ represents biological effects to preserve;
* $\gamma_{ib(j)}$ represents additive batch effects;
* $\delta_{ib(j)}$ represents batch-specific scale effects.

ComBat uses empirical-Bayes shrinkage to stabilize batch-effect estimates across features.

In the implemented script, ComBat is applied as:

```text
ComBat(
    dat = expression_matrix,
    batch = batch,
    mod = biological_design
)
```

when an appropriate biological design can be retained. The workflow checks whether the design containing biological group and batch variables is full rank before deciding how batch information can be modeled.

This is important because batch correction should ideally remove technical differences while retaining the biological variation specified by the user.

#### 3. Known numerical confounding factors

Not all unwanted effects are categorical.

Continuous covariates may include:

* age;
* RNA integrity number;
* sequencing depth-related technical variables;
* processing time;
* storage duration;
* other measured continuous technical factors.

The workflow allows one or more numerical covariates to be specified from the metadata.

Multiple covariates can be incorporated together and removed using:

```text
limma::removeBatchEffect()
```

The script combines user-specified numerical covariates with any SVA-derived surrogate variables before performing the correction.

Conceptually:

$$
Y
=

X\beta
+
Z\alpha
+
\epsilon
$$

and the contribution associated with $Z$ is removed while the biological design represented by $X$ is retained when the design permits.

#### 4. Hidden batch effects: Surrogate Variable Analysis

Sometimes the main source of unwanted variation is unknown or was not recorded in the metadata.

Examples include:

* unrecorded processing dates;
* reagent differences;
* operator effects;
* sample degradation;
* unknown laboratory conditions;
* combinations of multiple weak technical factors.

In this situation, ImageGP can use Surrogate Variable Analysis (SVA).

Conceptually:

$$
\text{expression matrix}
\rightarrow
\text{latent-factor estimation}
\rightarrow
SV_1,SV_2,\ldots,SV_k
$$

where each $SV$ represents an estimated source of systematic variation that is not fully explained by the specified biological model.

The script first estimates the number of surrogate variables using:

```text
num.sv(..., method="be")
```

and then estimates the surrogate-variable matrix with:

```text
sva()
```

The resulting variables are named:

```text
SV1
SV2
...
SVk
```

and can be exported together with the original metadata.

These surrogate variables can then be passed to `limma::removeBatchEffect()` as covariates.

Thus:

$$
\text{unknown unwanted variation}
\rightarrow
\text{SVA}
\rightarrow
\text{surrogate variables}
\rightarrow
\text{batch-corrected matrix}
$$

SVA is particularly useful when obvious batch structure exists but no reliable batch label is available.

#### 5. limma removeBatchEffect

`limma::removeBatchEffect()` is used when batch factors, continuous covariates, or SVA-derived surrogate variables need to be removed from the matrix.

In the script, correction may include:

* categorical batch;
* surrogate variables;
* user-specified numerical covariates;
* a biological design matrix to preserve biological group effects.

When the design is full rank, the workflow uses the biological design during correction:

```text
removeBatchEffect(
    expression_matrix,
    batch = batch,
    covariates = surrogate_or_covariate_matrix,
    design = biological_design
)
```

When the design is confounded and cannot be represented as a full-rank matrix, the correction is performed without that biological design term.

#### 6. Automatic correction strategy

The workflow can automatically select an appropriate batch-correction path.

The implemented logic can use the following strategy:

$$
\text{known batch}
\rightarrow
\text{attempt ComBat}
$$

If this is inappropriate or unsuccessful:

$$
\text{detect hidden variables with SVA}
\rightarrow
\text{remove with limma}
$$

and, when necessary, the workflow can attempt ComBat again using a simplified model.

This automatic mode is useful for routine analyses, but users with detailed knowledge of the experimental design should generally specify known batch and confounding variables explicitly.

#### Batch-effect assessment

Batch correction should not be treated as a blind transformation.

The tool can generate several diagnostic views to evaluate sample structure before and after preprocessing or correction.

##### Sample distribution

Box plots and density curves summarize the distribution of measurements within each sample.

Strong systematic shifts among batches may indicate:

* normalization differences;
* platform effects;
* technical intensity differences.

The script can generate these plots for:

* the original matrix;
* normalized reads-count data;
* quantile-normalized data;
* ComBat-corrected data;
* limma-corrected data.

##### MDS visualization

Multidimensional scaling is used to summarize sample-to-sample distances in a low-dimensional space.

Samples can be colored by:

* biological group;
* batch.

If samples separate primarily by batch rather than biological condition, this may indicate substantial technical structure.

After successful correction, separation attributable specifically to batch should generally be reduced, while biologically meaningful structure should ideally remain.

##### PCA

The script calculates PCA using the most variable features after ranking features by median absolute deviation.

PCA can reveal dominant sources of global variation and is useful for checking whether:

* samples cluster by batch before correction;
* batch-associated separation decreases after correction;
* biological groups remain distinguishable.

##### Sample correlation

The workflow calculates pairwise Pearson correlation among samples and generates:

* a correlation matrix;
* hierarchical sample clustering;
* a correlation heatmap.

The script uses the corrected matrix to calculate Pearson correlations and exports the corresponding correlation table and visualization.

These plots are diagnostic summaries rather than formal proof that all batch effects have been removed.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

It used same demo data as limma analysis.

Use this workflow when the biological objective is to identify and reduce technical or other unwanted variation in a high-dimensional quantitative dataset before downstream visualization, clustering, correlation analysis, machine learning, or other biological interpretation.

The workflow generally requires two files.

##### 1. Data matrix

A tab-delimited matrix with:

* rows representing genes, transcripts, proteins, metabolites, CpG sites, microbial features, or other measured features;
* columns representing samples.

For example:

```text
ID      Sample1   Sample2   Sample3   Sample4
GeneA   125       98        215       184
GeneB   512       433       625       590
GeneC   21        18        42        36
```

##### 2. Sample metadata

A sample-by-attribute table.

For example:

```text
Sample    Group      Batch      Age
Sample1   Control    Batch1     35
Sample2   Control    Batch2     42
Sample3   Treatment  Batch1     37
Sample4   Treatment  Batch2     40
```

Sample IDs in the metadata must match the column names of the data matrix. The script explicitly intersects the two sample sets and reorders the matrix and metadata so that their sample order is consistent.

System demonstration files:

**Demo 1: RNA-seq raw read-count matrix**

[Download `system_file/limma/ehbio_trans.Count_matrix.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/limma/ehbio_trans.Count_matrix.txt)

[Download `system_file/limma/sampleFile2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/limma/sampleFile2.txt)

**Demo 2: Normalized microarray gene-expression matrix**

[Download `system_file/limma/Microarray_normalzied_log2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/limma/Microarray_normalzied_log2.txt)

[Download `system_file/limma/Microarray_metadata.tsv`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/limma/Microarray_metadata.tsv)

[Download `system_file/limma/Microarray_compare.tsv`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/limma/Microarray_compare.tsv)


The main outputs can include:

* normalized data matrix;
* batch-corrected data matrix;
* metadata containing estimated surrogate variables;
* sample distribution plots;
* MDS plots;
* PCA coordinates;
* PCA figures;
* Pearson correlation matrix;
* Pearson correlation heatmap;
* correction-quality plots;
* reproducible parameters.

#### Key biological and analytical parameters

* **Data type** — Specify the type of input matrix.

  Typical choices include:

  * `Reads count`
  * `TPM/CPM/RPM/FPKM`
  * `Microarray`
  * other continuous quantitative data

  This parameter is critical because reads counts require normalization before batch correction.

##### Reads count

Processing:

$$
\text{Counts}
\rightarrow
\text{edgeR normalization}
\rightarrow
\log\text{-CPM}
\rightarrow
\text{batch correction}
$$

##### Other data

Processing:

$$
\text{Quantitative matrix}
\rightarrow
\text{scale assessment}
\rightarrow
\text{optional log}_2\text{ transform}
\rightarrow
\text{batch correction}
$$

* **Biological group** — Identify the biological grouping variable whose signal should be preserved during batch correction when the experimental design permits.

  Examples:

  * Control/Treatment;
  * Healthy/Disease;
  * genotype;
  * tissue;
  * developmental stage.

  This variable is **not** the batch factor.

* **Batch variable** — Select a categorical metadata column representing a known technical batch.

  Examples:

  * sequencing run;
  * project;
  * platform;
  * plate;
  * laboratory;
  * processing date.

  When a valid batch column contains more than one level, it can be used for ComBat or `removeBatchEffect()` correction.

* **Covariates** — Select one or more numerical variables representing measured confounding factors.

  Multiple covariates can be supplied and jointly adjusted. The script accepts multiple column names and incorporates them into the covariate matrix used by `removeBatchEffect()`.

* **Automatically detect surrogate variables** — Use SVA to identify latent sources of unwanted variation when the batch factor is unknown or incompletely recorded.

  The workflow estimates both:

  * the number of surrogate variables;
  * their sample-level values.

* **Maximum number of surrogate variables** — Limit the maximum number of latent factors retained from SVA.

  The script estimates the number automatically and then caps it at the user-defined maximum when necessary.

* **Batch correction method** — Determine how unwanted variation is removed.

  Supported strategies include:

  * ComBat;
  * SVA + limma;
  * limma `removeBatchEffect`;
  * automatic method selection.

* **Quantile normalization** — Optionally perform between-sample quantile normalization before batch correction.

  This is most relevant to appropriate continuous expression-like datasets and should not be applied automatically to every omics data type.

* **Batch correction quality assessment** — Generate additional diagnostic figures and matrices before and/or after correction.

  These can include:

  * box plots;
  * density plots;
  * MDS;
  * PCA;
  * Pearson correlation;
  * sample clustering.

#### Complete analysis workflow

1. **Read the data matrix and metadata**
   Import the feature-by-sample quantitative matrix and sample-by-attribute metadata.

2. **Match samples**
   Retain samples present in both inputs and reorder the data matrix to match metadata order.

3. **Determine the input data type**
   Distinguish reads-count data from other continuous quantitative matrices.

4. **Normalize reads-count data**
   For reads counts, construct an edgeR `DGEList`, remove zero-only features, estimate normalization factors using `calcNormFactors()`, and convert the matrix to log-CPM.

5. **Assess the numerical scale of other data types**
   For non-count data, examine the distribution of matrix values and automatically perform $\log_2(x+1)$ transformation when the data appear to require log transformation.

6. **Optionally perform quantile normalization**
   Apply quantile normalization when explicitly selected and appropriate for the input data type.

7. **Assess the original sample structure**
   When quality assessment is enabled, generate sample distribution and MDS plots before correction.

8. **Read known batch information**
   Obtain the selected categorical batch variable from the metadata.

9. **Read known covariates**
   Obtain numerical confounding variables specified by the user.

10. **Check experimental-design compatibility**
    Evaluate whether biological group and batch variables can be simultaneously represented by a full-rank design matrix.

11. **Apply ComBat when appropriate**
    Use the known categorical batch variable and preserve biological group information in the model when possible.

12. **Optionally detect hidden confounding factors**
    Use SVA to estimate surrogate variables when technical variation is unknown or when automatic batch correction requires latent-factor detection.

13. **Combine surrogate variables and measured covariates**
    Construct the unwanted-variation covariate matrix.

14. **Apply limma batch correction when appropriate**
    Use `limma::removeBatchEffect()` to adjust categorical batches, numerical covariates, and/or SVA-derived surrogate variables.

15. **Automatically fall back to an alternative correction strategy when requested**
    If the preferred strategy is unsuitable or does not meet the workflow's internal quality criteria, attempt another supported correction path.

16. **Generate the corrected matrix**
    Preserve feature and sample identifiers and export the corrected quantitative data.

17. **Evaluate the corrected data**
    Generate PCA, MDS, sample correlation, clustering, box-plot, and density summaries when quality assessment is enabled.

18. **Compare biological and batch-associated structure**
    Determine whether technical clustering is reduced while expected biological relationships remain plausible.

19. **Export reproducible results**
    Save normalized/corrected matrices, detected surrogate variables, quality-control results, and the selected processing parameters.

#### Known batch effects versus hidden batch effects

The workflow distinguishes two biologically different situations.

##### Known batch

The technical variable is recorded explicitly:

```text
Sample    Group      Batch
S1        Control    Run1
S2        Control    Run2
S3        Treated    Run1
S4        Treated    Run2
```

In this case:

$$
\text{Batch label}
\rightarrow
\text{ComBat or limma}
\rightarrow
\text{corrected matrix}
$$

This is generally preferable because the unwanted source of variation has an explicit experimental interpretation.

##### Unknown batch

No reliable technical label is available, but systematic unwanted variation may still exist.

In this case:

$$
\text{matrix + biological model}
\rightarrow
\text{SVA}
\rightarrow
SV_1,\ldots,SV_k
\rightarrow
\text{limma correction}
$$

The resulting surrogate variables are mathematical estimates of latent variation and do not automatically identify their physical or experimental cause.

#### Batch effect versus biological effect

This distinction is critical.

Suppose:

```text
Control   → Batch1
Treatment → Batch2
```

with no Control samples in Batch2 and no Treatment samples in Batch1.

Then:

$$
\text{Group}
\equiv
\text{Batch}
$$

and the two effects are completely confounded.

In this situation, a statistical method cannot reliably determine whether a difference originates from:

* treatment;
* batch.

Aggressive batch correction may therefore remove the true biological signal together with the technical effect.

The script explicitly examines whether the design matrix containing biological group and batch variables is full rank before deciding how correction should proceed.

A good experimental design should distribute biological groups across batches whenever possible.

For example:

```text
             Batch1    Batch2
Control         ✓         ✓
Treatment       ✓         ✓
```

is preferable to:

```text
             Batch1    Batch2
Control         ✓
Treatment                  ✓
```

#### Interpretation notes

Batch correction is intended to reduce unwanted technical variation, not to force all samples to become similar.

A successful correction should ideally satisfy:

$$
\text{technical separation}\downarrow
$$

while:

$$
\text{biological structure}
\approx
\text{preserved}
$$

##### Do not remove biological variables as batch effects

Variables such as:

* treatment;
* disease status;
* genotype;
* tissue;
* phenotype;

should generally not be supplied as batch variables when they represent the biological effect being studied.

##### Batch correction cannot repair a fully confounded design

When batch and biological group are perfectly correlated, mathematical correction cannot uniquely separate them.

The appropriate solution is primarily experimental design rather than more aggressive computation.

##### PCA separation alone does not prove a batch effect

PCA summarizes major sources of variation but does not distinguish biological from technical causes automatically.

A cluster associated with batch may also reflect biological imbalance among batches.

Metadata and experimental design must therefore be considered jointly.

##### Complete disappearance of batch clustering is not always the goal

Residual batch-associated structure may remain after correction, especially when batch effects interact with biology or differ among features.

Conversely, excessively strong correction can remove legitimate biological variation.

##### SVA variables are latent factors

A surrogate variable may reflect:

* one technical factor;
* several correlated technical factors;
* biological heterogeneity not represented in the model.

It should therefore be interpreted as an estimated source of variation rather than assigned a specific biological meaning without supporting evidence.

##### Corrected matrices are primarily intended for visualization and downstream exploratory analyses

Batch-corrected matrices are useful for:

* PCA;
* clustering;
* heatmaps;
* correlation analysis;
* visualization;
* machine-learning preprocessing when appropriate.

The correction strategy used for formal statistical modeling should be chosen according to the assumptions of the downstream method rather than automatically reusing a corrected matrix.






### WGCNA

#### Official access link

[https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MTY='](https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MTY=')


#### Core function description

Weighted Gene Co-expression Network Analysis (WGCNA) is an ImageGP tool for identifying modules of coordinately varying biological features and relating these modules to sample traits, experimental conditions, phenotypes, or other external variables.

WGCNA was originally developed for gene-expression analysis, but its correlation-based framework can also be applied to other high-dimensional quantitative matrices when rows and columns have been organized appropriately. The analyzed features may include:

- genes or transcripts;
- proteins or peptides;
- metabolites or lipids;
- microbial taxa, species, genera, ASVs, or OTUs;
- microbial genes or functional pathways;
- DNA methylation or chromatin-accessibility features;
- single-cell-derived pseudobulk or metacell expression profiles;
- integrated genes, proteins, metabolites, or other multi-omics features;
- quantitative phenotypic or experimental measurements.

The input is typically a feature-by-sample abundance matrix. After internal orientation and validation, WGCNA evaluates how similarly each pair of features varies across the same set of samples. Features with highly similar abundance or expression profiles are connected by stronger weighted edges and are grouped into co-expression or co-abundance modules.

Each module represents a set of genes, proteins, metabolites, microbial features, or other variables that show coordinated variation across samples. The module is summarized using a module eigengene, which is usually the first principal component of the standardized profiles of all features assigned to that module.

Module eigengenes can be correlated with sample-level traits, including:

- treatment and control status;
- tissue or organ;
- disease phenotype;
- developmental stage;
- genotype or variety;
- environmental variables;
- clinical indicators;
- metabolite concentration;
- enzyme activity;
- biomass or product yield;
- microbial diversity;
- continuous molecular measurements;
- categorical experimental groups.

The workflow supports two major analytical objectives.

First, WGCNA can be used without an external trait table to identify modules, characterize network structure, calculate module eigengenes, and prioritize highly connected hub features.

Second, when a trait table is supplied, it can identify modules associated with phenotypes or experimental variables and evaluate relationships among individual features, modules, and traits.

Typical biological applications include:

- identifying co-expressed gene modules from transcriptomic data;
- finding protein modules with coordinated abundance;
- detecting metabolite modules across tissues or treatments;
- identifying microbial co-abundance modules;
- discovering communities of ASVs or OTUs that respond similarly across samples;
- relating molecular modules to clinical or agronomic traits;
- integrating gene and metabolite measurements to identify cross-omics modules;
- prioritizing hub genes, hub proteins, hub metabolites, or hub taxa;
- constructing module-level or feature-level networks for Cytoscape;
- reducing thousands of molecular features into a smaller number of biologically interpretable modules.

WGCNA is an unsupervised network-construction method. Sample traits are not used to define the original modules unless a specialized supervised procedure is introduced. Traits are generally related to modules only after network construction. Consequently, a module associated with a treatment or phenotype is discovered from coordinated feature variation rather than being directly defined by the group labels.

WGCNA identifies correlation-based relationships. Co-expression, co-abundance, high connectivity, and module–trait correlation do not establish direct regulation, physical interaction, metabolic conversion, ecological cooperation, or causal mechanism. Important modules and hub features require functional annotation, independent datasets, perturbation experiments, biochemical evidence, or other validation.

#### Suitable biological data and important limitations

WGCNA performs best when the matrix contains a sufficient number of comparable samples and informative features with measurable variation.

For bulk transcriptomic, proteomic, metabolomic, or microbial-abundance data, each column or row should correspond to the same biological samples across all features.

For single-cell RNA sequencing, directly treating thousands of individual sparse cells as independent samples is generally inappropriate because:

- single-cell matrices contain extensive sparsity and dropout;
- cells from the same biological sample are not independent biological replicates;
- technical variation may dominate pairwise correlations;
- very large cell numbers can make conventional WGCNA computationally expensive;
- cell composition can confound apparent co-expression.

Single-cell WGCNA should preferentially use:

- pseudobulk expression aggregated by biological sample and cell type;
- metacells or aggregated cellular neighborhoods;
- sufficiently expressed genes after appropriate filtering;
- biologically independent samples where possible;
- methods specifically adapted for single-cell co-expression.

For microbial taxa, ASVs, and OTUs, abundance data are often sparse and compositional. Relative abundances sum to a constant, so correlations can be induced or distorted by compositional constraints. Appropriate prevalence filtering, abundance transformation, zero handling, and compositional-data methods should be considered before constructing a microbial co-abundance network.

For multi-omics analysis, genes and metabolites can be analyzed together only when all features are measured across the same samples and the different data types have been transformed and scaled appropriately. Otherwise, one omics layer may dominate the network because of differences in variance, measurement scale, sparsity, or noise.


#### Statistical model or algorithmic principle

WGCNA converts pairwise feature correlations into a weighted network using soft-thresholding.

Let:
  

$$
X \in \mathbb{R}^{n \times p}  
$$
represent the processed data matrix, where:

- ($n$) is the number of samples;
- ($p$) is the number of genes, proteins, metabolites, taxa, or other features;
- ($x_i$) is the abundance or expression profile of feature (i) across samples.

##### Pairwise correlation

For each feature pair (i) and (j), the workflow calculates a correlation:
 

$$
s_{ij}=\operatorname{cor}(x_i,x_j)
$$
The correlation may be calculated using Pearson correlation or biweight midcorrelation.

Pearson correlation measures linear association and can be sensitive to extreme observations.

Biweight midcorrelation, commonly abbreviated as `bicor`, is a robust correlation method that reduces the influence of outlying sample values. It is often preferred for heterogeneous biological datasets but still requires adequate sample size and careful quality control.

##### Adjacency matrix and soft thresholding

The correlation similarity is transformed into a weighted adjacency value using a soft-thresholding power ($\beta$).

For an unsigned network: 

$$
a_{ij}=|s_{ij}|^\beta
$$
Strong positive and strong negative correlations both produce high adjacency values.

For a signed network, a common transformation is:  

$$
a_{ij} = 
\left(  
\frac{1+s_{ij}}{2}  
\right)^\beta 
$$
Positive correlations receive high weights, whereas negative correlations receive low weights.

Soft thresholding preserves continuous edge weights rather than converting correlations into binary connected or disconnected states. Increasing ($\beta$) strengthens the contrast between weak and strong correlations.

##### Scale-free topology criterion

Candidate powers are evaluated according to network connectivity and an approximate scale-free topology fit.

The tool generally selects the lowest suitable power that reaches a specified signed ($R^2$) threshold while retaining adequate mean connectivity.

The scale-free fit criterion is a heuristic for selecting a useful network transformation. It does not prove that the biological network is truly scale-free, and the highest possible ($R^2$) should not be selected at the cost of extremely low connectivity.

##### Topological overlap

WGCNA commonly transforms adjacency into a topological overlap measure (TOM). TOM considers both direct connection and the number of shared network neighbors.

A simplified topological overlap between features (i) and (j) is:


$$
\operatorname{TOM}_{ij} = 
\frac{  
\sum_{u}a_{iu}a_{uj}+a_{ij}  
}{  
\min(k_i,k_j)+1-a_{ij}  
}  
$$
where:  

$$
k_i=\sum_u a_{iu}  
$$
is the weighted connectivity of feature (i).

Features may therefore be considered similar not only when they are directly correlated but also when they connect to similar sets of other features.

A TOM-based dissimilarity is commonly defined as:

$$
d_{ij}^{\mathrm{TOM}} = 
1-\operatorname{TOM}_{ij}  
$$
##### Module detection

Hierarchical clustering is performed using TOM-based dissimilarity. Modules are then identified by dynamic tree cutting.

Each module is assigned a label or color. Features not confidently assigned to a biologically coherent module are usually placed in the grey module.

The **grey** module should generally be treated as an unassigned-feature collection rather than a true co-expression module.

##### Module eigengene

For module (q), the module eigengene is the first principal component of the standardized feature profiles:


$$
ME_q = 
\operatorname{PC1}(X_q)  
$$
where ($X_q$) is the expression or abundance matrix containing features assigned to module (q).

The module eigengene provides a single representative profile for the overall behavior of the module across samples.

##### Module merging

Modules with highly similar eigengenes may be merged.

If the eigengene dissimilarity is defined as:


$$
d(ME_q,ME_r) = 
1-\operatorname{cor}(ME_q,ME_r)  
$$
then modules are merged when their eigengene dissimilarity is below the selected merge-cut height.

A lower merge-cut height requires modules to be more similar before merging. A higher value merges more modules and produces fewer, broader modules.

##### Module membership

Module membership, also called eigengene-based connectivity or (kME), measures the correlation between a feature and its module eigengene:


$$
MM_{iq} = 
\operatorname{cor}(x_i,ME_q)  
$$
Features with high absolute module membership closely follow the module’s representative profile and may be considered intramodular hubs.

##### Gene or feature significance

For a sample trait (T), feature significance may be defined as:


$$
GS_i = 
\operatorname{cor}(x_i,T)  
$$
A feature may be prioritized when it has both:

- high module membership in a trait-associated module;
- high feature–trait correlation.

##### Module–trait association

For each module eigengene and trait:


$$
r_{q,t} = 
\operatorname{cor}(ME_q,T_t)  
$$
The tool may calculate corresponding *P values* and display the module–trait relationships in a heatmap.

For categorical traits, the trait is commonly converted to one or more binary indicator variables. The encoding and reference levels should be reported.

Multiple module–trait tests are often performed. Adjusted *P values* or false-discovery-rate control should be considered when many modules and traits are evaluated.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to identify co-expression or co-abundance modules, summarize coordinated biological variation, associate modules with traits, and prioritize highly connected features.

Typical applications include:

- gene-expression co-expression analysis;
- protein co-abundance analysis;
- metabolite correlation-network analysis;
- microbial taxon co-abundance analysis;
- ASV or OTU module detection;
- functional-pathway co-abundance analysis;
- single-cell pseudobulk or metacell co-expression analysis;
- identification of gene–metabolite multi-omics modules;
- module–phenotype association;
- module–environment association;
- module–clinical-trait association;
- hub-feature identification;
- network export and visualization in Cytoscape.

The expression or abundance matrix should contain:

- stable feature identifiers;
- consistent sample identifiers;
- quantitative measurements;
- a sufficient number of informative samples;
- comparable preprocessing across samples.

The optional trait table should contain:

- one row per sample;
- a sample-identifier column matching the expression matrix;
- categorical or continuous sample-level traits;
- no duplicated sample identifiers.

Accepted input formats:

- **XLSX** — An Excel workbook containing a biological feature matrix or sample-trait table.
- **TXT/TSV** — A tab-delimited file containing a biological expression, abundance, or trait matrix.

System demonstration files:

**Demo 1: Gene-expression matrix with a sample-trait matrix**

[Download `system_file/wgcna/exprMat.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/wgcna/exprMat.txt)
[Download `system_file/wgcna/traitData.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/wgcna/traitData.txt)

**Demo 2: Gene-expression matrix without external traits**

[Download `system_file/wgcna/exprMat.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/wgcna/exprMat.txt)

The main outputs include:

- filtered expression or abundance matrices;
- sample quality-control summaries;
- sample-clustering and outlier-detection plots;
- soft-thresholding diagnostic plots;
- selected soft-thresholding power;
- hierarchical feature-clustering trees;
- dynamic tree-cut module assignments;
- merged module assignments;
- module eigengenes;
- module-correlation heatmaps;
- module–trait correlation and significance tables;
- feature–trait correlation results;
- module membership statistics;
- hub-feature lists;
- Cytoscape-compatible node and edge tables;
- optional TOM files;
- publication-ready figures;
- reproducible analysis scripts.

#### Key biological and analytical parameters

- **Correlation algorithms** — Select the correlation method used to estimate pairwise feature relationships and module–trait associations.
    
    - `Bicor` uses biweight midcorrelation and reduces the influence of extreme observations.
    - Pearson correlation, when available, estimates conventional linear correlation.
    
    Default: `Bicor`.
    
    Robust correlation does not replace outlier detection or sample-quality assessment. The same correlation method should preferably be used consistently across network construction, module membership, and module–trait analysis.
    
- **Network type** — Select how positive and negative correlations contribute to network adjacency.
    
    - `Signed` networks preserve the direction of correlation and primarily group positively correlated features.
    - `Unsigned` networks use absolute correlation and may place strongly positively and negatively correlated features in the same module.
    - `Signed hybrid`, when available, typically retains positive associations while setting negative similarities to zero.
    
    Default: `Signed`.
    
    Signed networks are often more biologically interpretable when coordinated activation or repression is the focus. Unsigned networks may be useful when features with opposite profiles are considered part of the same broader response.
    
- **Specify maximum power to check** — Set the largest candidate soft-thresholding power evaluated during network diagnostics. The workflow examines powers from a lower bound to the specified maximum and evaluates scale-free topology fit and connectivity.
    
    Default: `30`.
    
    This parameter defines the search range; it is not automatically the selected power.
    
- **Minimum soft-thresholding power**, when configured — Set a lower bound for the final selected power.
    
    In the supplied script, if the automatically selected power failed, the final power is replaced by `power_min`.
    
- **R square cut** — Set the target scale-free topology fit threshold used during soft-power selection.
    
    Default: `0.85`.
    
    The selected power is typically the smallest candidate that reaches or approaches the threshold while maintaining acceptable connectivity. Failure to reach the threshold does not necessarily invalidate the analysis; sample size, data type, network type, and correlation structure should also be considered.
    
- **Outlier sample detection threshold** — Define the standardized connectivity threshold used to identify potentially anomalous samples.
    
    Default: `-2.5`.
    
    Samples with standardized connectivity below the threshold may be marked as outliers. Removal should not be automatic without reviewing sample quality, metadata, clustering position, technical metrics, and biological plausibility.
    
- **Remove outlier samples** — Determine whether samples identified by the selected outlier criterion are removed before network construction.
    
    Outlier removal changes all subsequent correlations and modules and should therefore be documented explicitly.
    
- **Remove zero-variance features** — Determine whether features with no variation across samples are removed.
    
    Zero-variance features cannot contribute meaningful correlation information and should normally be excluded.
    
- **Minimum MAD** — Retain features whose median absolute deviation reaches a selected minimum.
    
    This filters invariant or weakly varying features before network construction.
    
- **Top MAD number** — Retain a specified number of features with the highest median absolute deviation.
    
    This can reduce computational cost and focus the network on informative features. However, aggressive filtering may remove biologically relevant low-variance features and should be reported.
    
- **Minimum module size for module detection** — Set the minimum number of features allowed in a detected module.
    
    Default: `25`.
    
    Smaller values permit small modules but may increase unstable or fragmented clusters. Larger values produce broader modules and may merge subtle biological programs.
    
- **Deep split** — Control the sensitivity of dynamic tree cutting.
    
    Default: `2`.
    
    Higher values generally identify more and smaller modules. Lower values produce fewer and broader modules.
    
- **Merge cut height** — Set the eigengene-dissimilarity threshold used to merge similar modules.
    
    Default: `0.2`.
    
    With eigengene dissimilarity defined as (1-r), a cut height of 0.2 roughly corresponds to merging modules whose eigengenes correlate above 0.8, subject to the exact implementation.
    
- **Maximum block size** — Set the maximum number of features processed in one network block.
    
    When the feature number exceeds this value, blockwise network construction is used. This reduces memory requirements but may affect how features are divided before module detection.
    
- **Numeric module labels** — Determine whether modules are initially represented using numeric labels before conversion to colors.
    
- **PAM respects dendrogram** — Control whether partitioning-around-medoids reassignment is restricted by the hierarchical clustering structure.
    
- **Save TOMs** — Determine whether topological overlap matrices are saved for reuse.
    
    TOM files can be large but allow later analysis without recalculating the full network.
    
- **Load TOM** — Determine whether an existing TOM file is loaded instead of recalculating the matrix.
    
    Reuse is valid only when the same input features, sample order, preprocessing, correlation settings, network type, and power are used.
    
- **TOM denominator** — Select the denominator convention used in TOM calculation.
    
    This is an advanced network-topology setting and should normally remain consistent across analyses being compared.
    
- **Maximum proportion of outliers** — For robust correlation, control the maximum proportion of observations treated as potential outliers.
    
- **Stability criterion** — Control module stability evaluation when supported by the selected network-construction method.
    
- **Random seed** — Set the random seed for procedures that include stochastic behavior, improving reproducibility.
    
- **Edge weight threshold** — Set the minimum edge weight or topological-overlap value retained for network export.
    
    Default: `0.5`.
    
    This threshold affects the exported Cytoscape network but does not necessarily alter the modules already detected from the full weighted network.
    
    Higher thresholds produce smaller and denser networks. Lower thresholds retain more edges but may create visually crowded networks and increase the number of weak associations.
    
- **Correlation threshold for Cytoscape export** — Retain only feature pairs whose correlation or related network statistic exceeds the selected threshold.
    
- **Top hub number** — Select the number of highest-ranked hub features exported for each module or network. Hub ranking  based on intramodular connectivity.
    

#### Complete analysis workflow

##### 1. Read and orient the input data

`WGCNA_readindata` reads the expression or abundance matrix and optional trait table.

The tool:

- identifies samples and biological features;
- converts values to an appropriate numerical format;
- checks sample names;
- matches samples between the molecular matrix and trait table;
- encodes categorical traits where required;
- generates trait colors for visualization;
- returns the processed expression matrix, trait data, and associated metadata.

The internal `datExpr` object should normally contain samples in rows and biological features in columns, consistent with WGCNA conventions.

##### 2. Check data quality

`WGCNA_dataCheck` evaluates whether the matrix is suitable for network construction.

Typical checks include:

- missing expression or abundance values;
- missing feature or sample identifiers;
- non-numeric values;
- zero-variance features;
- features with excessive missingness;
- samples with excessive missingness;
- inconsistent matrix orientation;
- unusual feature or sample distributions.

The workflow saves a quality-control plot for inspection.

##### 3. Filter uninformative features

`WGCNA_dataFilter` removes unsuitable or weakly informative features.

The script supports:

- removal of zero-variance features;
- filtering by a minimum MAD threshold;
- retention of a specified number of top-MAD features.

MAD filtering reduces computational burden and prevents invariant features from contributing unstable or undefined correlations.

Filtering should be based on variation across biological samples rather than differential-expression significance alone. Restricting WGCNA only to statistically significant differential genes can produce a condition-selected network and may obscure broader co-expression structure.

##### 4. Cluster samples and detect outliers

`WGCNA_sampleClusterDetectOutlier` performs sample-level clustering and calculates sample-connectivity statistics.

The resulting dendrogram and standardized connectivity can reveal:

- mislabeled samples;
- failed libraries;
- unusual expression profiles;
- technical artifacts;
- strongly heterogeneous biological samples;
- possible batch effects.

Samples below the selected standardized-connectivity threshold may be marked as outliers.

Outlier removal should be based on combined evidence rather than the threshold alone. A biologically meaningful rare sample should not be removed merely because it differs from the majority.

##### 5. Select the soft-thresholding power

`WGCNA_softpower` evaluates candidate values of ($\beta$).

For each power, the workflow typically reports:

- scale-free topology fit; 
- signed (R^2);
- slope of the connectivity distribution;
- mean connectivity;
- median or maximum connectivity.

The final power should balance approximate scale-free topology with adequate network connectivity.

##### 6. Construct the weighted co-expression network

`WGCNA_coexprNetwork` constructs the weighted network using:

- the selected correlation algorithm;
- network type;
- soft-thresholding power;
- topological overlap;
- hierarchical clustering;
- dynamic tree cutting;
- blockwise processing when required.

The workflow identifies preliminary modules, optionally applies PAM reassignment, and merges modules whose eigengenes are sufficiently similar.

The optional dynamic-cut plot shows how branches of the feature dendrogram are converted into modules and how modules change after merging.

##### 7. Save module assignments and module eigengenes

`WGCNA_saveModuleAndMe` exports:

- the module assigned to each feature;
- module colors or labels;
- module eigengenes;
- module-correlation plots.

If no modules other than the grey module are detected, the workflow reports that no valid modules were found and stops downstream module analysis.

Failure to identify modules may result from:

- insufficient sample size;
- limited feature variation;
- excessive filtering;
- inappropriate power;
- weak correlation structure;
- strong noise or batch effects;
- unsuitable preprocessing;
- a minimum module size that is too large.

##### 8. Export the network for Cytoscape

`WGCNA_cytoscape` extracts network edges and nodes for external visualization.

The export may include:

- source feature;
- target feature;
- edge weight;
- module assignment;
- feature connectivity;
- node annotations.

The exported network is usually thresholded to remove weak edges and control file size.

The Cytoscape network is a filtered representation of the full weighted network. A missing exported edge does not necessarily mean that the original WGCNA adjacency was exactly zero.

##### 9. Identify hub features

`WGCNA_hubgene` ranks highly connected features and exports a selected number of hubs.

A hub feature should have high intramodular connectivity.

For gene-expression data, these are commonly called hub genes. For other data types, more accurate terms are:

- hub protein;
- hub metabolite;
- hub taxon;
- hub ASV or OTU;
- hub feature.

A hub is a topological property of the constructed network. It does not automatically imply causal importance, essentiality, direct regulation, or experimental validity.

##### 10. Relate modules to sample traits

When trait data are available, `WGCNA_moduleTraitPlot` calculates module–trait associations and generates a heatmap.

The result commonly reports:

- correlation coefficient;
- nominal P value;
- module and trait labels;
- optional adjusted significance.

Positive correlations indicate that the module eigengene tends to increase with the trait value or binary trait encoding. Negative correlations indicate the opposite pattern.

For categorical traits, interpretation depends on how categories were encoded.

##### 11. Calculate feature–trait associations

`WGCNA_ModuleGeneTraitHeatmap` calculates relationships between individual features and sample traits and displays them by module.

This helps determine whether features within a module show consistent or heterogeneous trait associations.

A module may be strongly associated with a trait even when not every feature has the same feature–trait correlation.

##### 12. Integrate feature, module, and trait relationships

`WGCNA_GeneModuleTraitCoorelation` integrates:

- feature expression or abundance;
- module eigengenes;
- feature–trait correlations;
- module–trait correlations;
- module membership;
- trait significance.

This step can prioritize candidate features that simultaneously show:

- strong membership in a coherent module;
- strong association with the trait of interest;
- high network connectivity;
- suitable biological annotation.

##### 13. Manage intermediate TOM files

The script removes the first saved TOM file after successful completion.

This behavior reduces disk use but prevents direct reuse of the removed TOM. If users need to repeat network export, inspect additional edges, or perform module-preservation analysis, TOM files should be retained.

##### 14. Export reproducible results

The workflow exports:

- quality-control reports;
- filtered matrices;
- sample-clustering plots;
- soft-thresholding diagnostics;
- module dendrograms;
- module assignments;
- eigengenes;
- module–trait associations;
- feature–trait associations;
- Cytoscape files;
- hub-feature lists;
- the reproducible R script.

#### Application to different biological data types

##### Gene-expression matrices

WGCNA can identify gene modules representing coordinated biological processes, cell-type composition, developmental programs, stress responses, metabolic pathways, or technical structure.

Counts should be normalized and variance stabilized or suitably transformed before correlation analysis. Raw sequencing counts should generally not be used directly.

##### Protein-abundance matrices

Protein modules can reveal coordinated pathway activity, complexes, cellular compartments, or treatment responses.

Missing-value handling is particularly important because proteomics matrices may contain detection-related missingness.

##### Metabolite-abundance matrices

Metabolite modules may reflect shared pathways, tissue-specific metabolism, precursor–product relationships, or coordinated regulation.

Metabolite concentrations often differ greatly in scale and may require log transformation and feature scaling.

##### Microbial abundance matrices

Co-abundance modules may identify taxa that respond similarly across environments, hosts, treatments, or disease states.

Users should consider:

- prevalence filtering;
- low-abundance filtering;
- zero handling;
- compositional transformation;
- sequencing-depth effects;
- environmental covariates.

A microbial co-abundance edge does not establish direct ecological interaction.

##### Single-cell data

For single-cell data, the preferred input is generally a pseudobulk or metacell matrix rather than the raw cell-by-gene matrix.

Modules may then describe:

- cell-type-specific transcriptional programs;
- activation states;
- differentiation trajectories;
- disease-associated programs;
- treatment-responsive gene groups.

Biological sample replication should be retained when possible.

##### Gene–metabolite or multi-omics analysis

Genes, proteins, and metabolites measured in the same samples may be combined after appropriate normalization and scaling.

Possible strategies include:

- constructing one combined feature network;
- constructing separate networks and correlating their module eigengenes;
- identifying cross-omics module relationships;
- using consensus-module analysis;
- linking gene modules with metabolite traits.

Treating metabolite abundance as an external trait may be preferable when the main objective is to identify gene modules associated with a specific metabolite.

#### Interpretation notes

WGCNA modules summarize correlation structure, not necessarily known pathways. A module may contain several related biological processes, cell-type signals, technical effects, or unannotated features.

Module color names are arbitrary identifiers. A “blue” module in one dataset is unrelated to a “blue” module in another dataset unless module preservation or explicit feature overlap has been evaluated.

Module eigengenes summarize the dominant pattern of a module but do not represent the expression of a physical gene or molecule.

A high module–trait correlation does not establish that the module causes the trait. The trait may influence the module, the module may influence the trait, both may respond to a third factor, or the relationship may arise from confounding.

Sample size strongly affects correlation stability. Networks constructed from very few samples can generate unstable modules and hub rankings. Resampling, module-preservation analysis, independent cohorts, or consensus networks can improve confidence.

Filtering changes the feature universe and network topology. Results obtained after retaining only top-MAD features cannot be interpreted as a complete network of all measured features.

Soft-threshold selection should consider both scale-free fit and connectivity. A high ($R^2$) accompanied by near-zero mean connectivity may produce an excessively sparse and unstable network.

Signed and unsigned networks answer different biological questions. The selected network type should be reported.

Large modules are not automatically more important than small modules. Small modules may represent specific biological processes, whereas large modules may capture broad variation or technical effects.

Hub-feature rankings depend on:

- preprocessing;
- sample composition;
- selected correlation method;
- network type;
- power;
- module definition;
- edge threshold;
- connectivity statistic.

A hub feature in one dataset may not remain a hub in another population or condition.

Module–trait *P values* should be interpreted in the context of multiple testing. Correlation magnitude, confidence intervals, sample size, and biological plausibility should be considered together.

For categorical traits, users should confirm the numerical encoding. A positive correlation with a binary variable depends on which category is encoded as 1.

Confidence in a candidate hub gene or feature is stronger when several criteria agree:

- high module membership;
- high intramodular connectivity;
- strong trait association;
- reproducibility in an independent dataset;
- module preservation;
- relevant functional annotation;
- experimental perturbation support.

WGCNA is most effective as a systems-level hypothesis-generation method. Its outputs provide modules, associations, and candidate hubs for downstream enrichment analysis, network visualization, validation, and mechanistic investigation rather than direct proof of regulatory relationships.
#### Required R packages and versions

| Package        |                Version |
| -------------- | ---------------------: |
| `aplot`        | `0.2.8` |
| `ggplot2`      |                `4.0.3` |
| `ImageGP`      |                `0.2.1` |
| `optparse`     | `1.7.5` |
| `pheatmap`     |               `1.0.13` |
| `RColorBrewer` |                `1.1-3` |
| `reshape2`     |                `1.4.5` |
| `stringr`      |                `1.6.0` |
| `WGCNA`        | `1.73` |

#### Original peer-reviewed paper(s)

- [Langfelder and Horvath (2008), WGCNA: an R package for weighted correlation network analysis](https://doi.org/10.1186/1471-2105-9-559)



### limma DE analysis

#### Official access link

[https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MjU='](https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MjU=')

#### Core function description

limma DE analysis is an ImageGP tool for differential analysis of high-dimensional quantitative biological measurements using the `limma` statistical framework and related Bioconductor methods.

The workflow can be applied to multiple types of molecular data, including:

- RNA-seq raw read counts;
- normalized transcript abundance such as TPM, CPM, RPM, or FPKM (not recommended);
- microarray gene-expression intensities;
- protein or peptide abundance;
- metabolite or lipid abundance when the measurements are suitable for linear modeling;
- methylation or other approximately continuous molecular measurements;
- other feature-by-sample quantitative matrices with an appropriate experimental design.

For RNA-seq raw read-count data, the workflow integrates `edgeR` and `limma`. Lowly expressed genes are filtered using expression-aware criteria, library-size normalization factors are calculated, and differential analysis is performed through the limma framework using `voom` when the original count structure is retained. When the count-derived matrix has already been directly corrected for batch effects, the workflow switches to a `limma-trend` strategy rather than applying `voom` to corrected pseudo-count data.

For microarray data and other continuous expression-like measurements, the workflow fits feature-wise linear models directly to appropriately transformed expression or abundance values and applies empirical Bayes moderation to stabilize variance estimates across thousands of features.

The workflow therefore supports differential analysis of genes, transcripts, proteins, metabolites, or other molecular features according to the quantitative meaning of the input matrix rather than being restricted to one assay platform.

A typical analysis asks whether the abundance of each biological feature differs between two experimental conditions, for example:

- treatment versus control;
- disease versus healthy;
- mutant versus wild type;
- tissue A versus tissue B;
- developmental stage A versus stage B;
- high- versus low-phenotype groups;
- one environmental condition versus another;
- one experimental time point versus another.

When more than two groups are present, the workflow can automatically generate all pairwise comparisons or use a user-supplied comparison table to define specific contrasts.

The linear-model framework also allows biological group effects to be separated from known or inferred technical variation. Depending on the analysis settings and design structure, the workflow can account for:

- known categorical batch variables;
- numerical covariates;
- latent surrogate variables estimated by SVA;
- other terms included in the design matrix.

The workflow contains additional quality-control and preprocessing procedures, including:

- matching samples between the measurement matrix and metadata;
- filtering weakly informative or low-expression features;
- automatic assessment of whether continuous measurements require log2 transformation;
- optional quantile normalization;
- sample outlier detection based on robust sample-network connectivity;
- sample correlation analysis;
- PCA-based sample distribution assessment;
- density and boxplot inspection;
- batch-effect diagnostics and correction;
- differential-feature visualization using volcano plots.

The final objective is not simply to produce a list of statistically significant genes. The workflow estimates both the magnitude and statistical reliability of each biological contrast so that users can identify features showing sufficiently large effect sizes together with controlled false-discovery rates.

Differential features are commonly selected using both:


$$
|\log_2 FC| \geq \text{threshold}
$$
and:



$$
FDR \leq \text{threshold} 
$$
where the default thresholds in the workflow are an absolute log2 fold change of 1 and a Benjamini–Hochberg adjusted P value of 0.05.

The workflow remains an association analysis. A differential gene, protein, metabolite, or other feature is statistically associated with the specified experimental comparison but is not automatically a causal regulator or biological mechanism.

#### Statistical model or algorithmic principle

The central statistical framework is the feature-wise linear model implemented in `limma`.

For feature (g), the measurements across (n) samples can be represented as:


$$
\mathbf{y}_g = 
X\boldsymbol{\beta}_g  
+  
\boldsymbol{\varepsilon}_g  
$$
where:

- ($\mathbf{y}_g$) is the expression or abundance vector for feature (g);
- ($X$) is the experimental design matrix;
- ($\boldsymbol{\beta}_g$) contains the estimated effects of biological groups, batches, covariates, or surrogate variables;
- ($\boldsymbol{\varepsilon}_g$) represents residual variation.

The design matrix may contain multiple experimental groups:
  

$$
X=  
[\text{Group}_1,\text{Group}_2,\ldots,\text{Batch},\text{SV}_1,\ldots]  
$$
The biological comparison is represented by a contrast vector:
  

$$
\mathbf{c}  
$$
and the estimated differential effect is:


$$
\hat{\theta}_g = 
\mathbf{c}^{T}\hat{\boldsymbol{\beta}}_g  
$$
For a simple comparison of treatment against control:



$$
\log_2 FC_g = 
\log_2 \frac{\hat{\mu}_{g,\mathrm{Treatment}}}
{\hat{\mu}_{g,\mathrm{Control}}}  
$$
when measurements are represented on an appropriate log2 scale.

A positive log2 fold change indicates higher abundance in the first group of the contrast, whereas a negative value indicates higher abundance in the second group.

##### Empirical Bayes moderation

A major advantage of limma is its empirical Bayes variance moderation.

Ordinary feature-wise statistical tests estimate a separate residual variance for every gene or feature. With limited biological replicates, these estimates can be unstable.

Limma borrows information across all analyzed features and shrinks individual variance estimates toward a common or trend-dependent prior:



$$
s_{g,\mathrm{post}}^2 = 
\frac{  
d_0s_0^2+d_gs_g^2  
}{  
d_0+d_g  
}  
$$
where:

- ($s_g^2$) is the feature-specific residual variance;
- ($s_0^2$) is the prior variance;
- ($d_g$) and ($d_0$) represent corresponding degrees of freedom.

The moderated variance is then used to calculate moderated t statistics.

This improves inference stability, particularly when:

- sample sizes are small or moderate;
- thousands of features are tested simultaneously;
- individual variance estimates are noisy.

##### RNA-seq raw read counts: edgeR + voom + limma

Raw sequencing counts are not directly treated as normally distributed continuous expression values.

For `reads_count` input, the workflow first creates an `edgeR::DGEList`, removes zero-count features, filters low-expression genes using `filterByExpr`, and estimates normalization factors using `calcNormFactors`.

The count data can then be analyzed with `voom`.

Voom estimates the mean–variance relationship of log-count expression values and assigns an observation-level precision weight:


$$
w_{gi}  = 
\approx  
\frac{1}  
{\operatorname{Var}(y_{gi})}  
$$
Features or observations with lower statistical precision receive smaller weights.

The weighted expression matrix is then analyzed by:

1. `lmFit`;
2. `contrasts.fit`;
3. `eBayes`.

This combines RNA-seq count-aware mean–variance modeling with limma's flexible linear-model framework.

##### limma-trend

If RNA-seq count-derived expression values have already been directly corrected in expression space, the workflow uses limma with trend moderation instead of applying `voom` to the altered count structure.

With limma-trend, empirical Bayes variance shrinkage is allowed to depend on average expression:



$$
s_{0,g}^{2} = 
f(\bar{y}_g)  
$$
This models the dependence of variance on expression intensity while retaining the limma linear-model framework.

##### Continuous expression-like data

For microarray, TPM-like (not recommended), protein-abundance, and other continuous measurement matrices, the workflow applies linear modeling directly after suitable preprocessing and transformation.

For continuous data whose scale appears inconsistent with log-transformed expression, the workflow automatically evaluates the measurement distribution and may apply:


$$
x'=\log_2(x+1)  
$$
before downstream analysis.

##### Multiple-testing correction

Because thousands of genes or other features are tested simultaneously, raw *P values* are adjusted using the Benjamini–Hochberg procedure.

The adjusted value controls the expected false-discovery proportion among declared differential features.

Differential features are selected using:
  

$$
\operatorname{Padj}<\alpha  
$$
together with an effect-size threshold:

  

$$
\log_2FC \geq L  
$$
for features higher in the first group, or:
  

$$
\log_2FC \leq -L  
$$
for features higher in the second group.

Default values are:


$$
\alpha=0.05  
$$
and:  

$$
L=1  
$$
#### Supported input types and analysis strategy

##### RNA-seq raw read counts

Select `reads_count` when the matrix contains untransformed integer sequencing read counts.

The workflow:

1. constructs an edgeR DGE object;
2. removes zero-count features;
3. filters low-expression features using `filterByExpr`;
4. calculates normalization factors;
5. derives log-CPM values for preprocessing and quality control;
6. uses limma-voom when the original count-based design remains suitable;
7. uses limma-trend when direct expression-matrix correction requires a continuous-data analysis strategy.

Raw counts should not be manually converted to TPM or log2 values before selecting this input type.

##### TPM, CPM, RPM, or FPKM

Select `TPM` for already normalized continuous expression measures (when raw reads count is unavailable) such as:

- TPM;
- CPM;
- RPM;
- FPKM.

The workflow treats these as expression-like quantitative values and enables robust empirical Bayes moderation.

These measurements should not be confused with raw sequencing counts because the original integer count sampling process has already been transformed.

##### Microarray

Select `Microarray` for normalized microarray expression intensities.

Microarray measurements are analyzed directly with limma after any required log transformation, normalization, filtering, and batch adjustment.

Quantile normalization can optionally be applied when appropriate for the supplied data.

##### Protein and other quantitative omics measurements

Protein abundance, metabolite abundance, methylation measurements, and similar quantitative matrices can also be analyzed when:

- rows represent biological features;
- columns represent comparable samples;
- measurements are quantitative;
- values have been normalized appropriately;
- the transformed measurements are suitable for approximately linear modeling.

For proteomics, users should additionally consider:

- missing values;
- detection limits;
- intensity normalization;
- log transformation;
- peptide-to-protein summarization;
- batch effects.

The tool performs statistical modeling according to the supplied quantitative matrix; it does not automatically determine whether a particular omics preprocessing strategy is biologically appropriate.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to identify quantitative molecular features that differ between experimental groups while optionally accounting for known or latent technical variation.

Typical applications include:

- RNA-seq differential gene-expression analysis from raw counts;
- differential transcript analysis from normalized abundance;
- microarray differential-expression analysis;
- differential protein-abundance analysis;
- differential metabolite-abundance analysis;
- differential methylation or molecular-feature analysis;
- treatment-versus-control comparisons;
- tissue comparisons;
- disease-versus-healthy comparisons;
- genotype comparisons;
- time-point comparisons;
- multiple pairwise group comparisons;
- differential analysis while controlling for batch effects or covariates.

The primary input matrix should contain:

- feature identifiers in the first column;
- sample measurements in the remaining columns.

The sample metadata should contain:

- one row per sample;
- sample identifiers matching the matrix column names;
- a group column defining the biological comparison;
- optional batch variables;
- optional numerical covariates.

Accepted input formats:

- **XLSX** — Excel workbook containing an expression or abundance matrix or sample metadata.
- **TXT/TSV** — Tab-delimited expression, abundance, metadata, or comparison tables.

System demonstration files:

**Demo 1: RNA-seq raw read-count matrix**

[Download `system_file/limma/ehbio_trans.Count_matrix.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/limma/ehbio_trans.Count_matrix.txt)

[Download `system_file/limma/sampleFile2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/limma/sampleFile2.txt)

**Demo 2: Normalized microarray gene-expression matrix**

[Download `system_file/limma/Microarray_normalzied_log2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/limma/Microarray_normalzied_log2.txt)

[Download `system_file/limma/Microarray_metadata.tsv`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/limma/Microarray_metadata.tsv)

[Download `system_file/limma/Microarray_compare.tsv`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/limma/Microarray_compare.tsv)

The main outputs include:

- normalized or processed feature matrices;
- sample correlation matrices;
- PCA sample coordinates;
- explained PCA variance;
- quality-control plots;
- batch-effect diagnostic plots;
- inferred surrogate variables when SVA is enabled;
- feature-wise log2 fold changes;
- raw P values;
- Benjamini–Hochberg adjusted P values;
- group-level mean expression values;
- complete differential-analysis tables;
- significantly increased feature lists;
- significantly decreased feature lists;
- differential-feature expression matrices;
- volcano plots;
- parameter summaries;
- processed sample metadata;
- reproducible R analysis output.

#### Key biological and analytical parameters

- **Compare groups** — Define the biological contrasts to be tested.
    
    A comparison specifies the direction of differential analysis. For a contrast:  $A-B$ positive log2 fold changes indicate features more abundant in group A, whereas negative values indicate features more abundant in group B.
    
    If no comparison file is supplied, the workflow automatically generates all pairwise comparisons among the groups present in the selected grouping variable.
    
    A separate comparison table may be supplied when only specific contrasts are required.

- **Expression data type** — Specify the type of quantitative input matrix so that the appropriate preprocessing and differential-analysis strategy is selected.
    
    Available biological interpretations include:
    
    - `reads_count` — raw RNA-seq read counts;
    - `TPM` — TPM, CPM, RPM, FPKM, or related normalized continuous abundance;
    - `Microarray` — normalized microarray or similar continuous expression measurements.
    
    The selected type directly affects feature filtering, normalization, transformation, and the  limma strategy used downstream.
    
- **Group** — Select the metadata column containing the primary biological grouping variable.
    
    Examples include:
    
    - treatment;
    - condition;
    - tissue;
    - disease status;
    - genotype;
    - developmental stage;
    - phenotype class.
    
    This variable defines the biological groups represented in the design matrix and contrasts.
    
- **Detect and remove outlier samples** — Determine whether potentially anomalous samples are detected and removed before differential analysis.
    
    The implemented procedure constructs a robust sample similarity network using biweight midcorrelation and calculates sample connectivity. Connectivity values are standardized, and samples with extreme standardized connectivity are classified as potential outliers.
    
    Default: `False`.
    
    Outlier removal changes the effective sample size and statistical model and should therefore be inspected carefully rather than treated as an automatic quality-control step.
    
- **Automatically detect batch effect removing method** — Enable automatic selection among available batch-effect handling strategies.
    
    Default: `False`.
    
    The workflow considers:
    
    - known batch information;
    - whether the biological-group and batch design matrix is full rank;
    - ComBat correction;
    - SVA-derived surrogate variables (`limma::removeBatchEffect`);
    - fallback ComBat correction when other strategies are not considered satisfactory.
    
    Batch correction should preserve the biological effect of interest whenever possible.
    
- **Batch variable** — Select the metadata column representing a known categorical technical batch.
    
    Examples include:
    
    - sequencing batch;
    - experimental plate;
    - library-preparation batch;
    - project;
    - instrument run;
    - processing date.
    
    When the group and batch effects can be estimated simultaneously, the batch term can be incorporated into the limma design matrix instead of requiring direct removal from the expression matrix.
    
- **Covariates** — Specify additional numerical sample-level variables whose effects should be accounted for.
    
    Multiple variables may be supplied.
    
    Examples include:
    
    - age;
    - RNA quality;
    - sequencing-depth-associated metrics;
    - continuous technical covariates;
    - other potential confounders.
    
- **Automatically detect surrogate variables** — Use Surrogate Variable Analysis to estimate hidden sources of variation not explicitly represented in the metadata. Estimated surrogate variables can subsequently be included as covariates in the differential-expression model.
    
- **Maximum number of surrogate variables** — Limit the number of inferred surrogate variables used by the model. The default value of `1000` effectively acts as no practical upper limit for ordinary datasets.
    
- **Quantile normalization** — Apply quantile normalization to continuous expression measurements before downstream analysis.
    
    Default: `False`.
    
    Quantile normalization forces samples to have similar empirical value distributions and is commonly associated with microarray preprocessing. It should not be applied indiscriminately to every omics data type.
    
- **Log2 Fold change** — Set the minimum absolute effect size required for a feature to be classified as differential. The threshold is a feature-selection rule rather than part of the limma hypothesis test itself.

- **False discovery rate** — Set the maximum Benjamini–Hochberg adjusted P value accepted for differential-feature classification. The FDR threshold controls statistical evidence, whereas the log2 fold-change threshold controls effect magnitude. Both should generally be considered together.

#### Complete analysis workflow

##### 1. Read the molecular matrix and sample metadata

The workflow reads the feature-by-sample quantitative matrix and sample metadata.

The first matrix column is treated as the biological feature identifier, while the remaining columns represent samples.

Sample identifiers are intersected between the expression matrix and metadata, and both tables are reordered to ensure exact correspondence.

This matching step prevents expression measurements from being associated with incorrect sample annotations.

##### 2. Define biological groups

The selected metadata column is converted into a categorical grouping variable.

These group levels determine the biological contrasts available for differential analysis.

##### 3. Select input-type-specific preprocessing

For raw `reads_count` data:

- an `edgeR::DGEList` is created;
- zero-count genes are removed;
- low-expression genes are filtered using `filterByExpr`;
- normalization factors are estimated using `calcNormFactors`;
- log-CPM values are generated for downstream preprocessing and diagnostics.

For continuous input types:

- low-information features are filtered using their across-sample expression distribution;
- very small matrices are protected from excessive filtering.

##### 4. Detect whether log2 transformation is required

For continuous measurements, the workflow examines expression-value quantiles and dynamic range.

When the values appear to be on an untransformed abundance scale, it applies:  

$$
x'=\log_2(x+1)  
$$
This automatic transformation is intended to make strongly right-skewed measurements more compatible with linear modeling.

Users should nevertheless provide correctly preprocessed data whenever the measurement scale is known.

##### 5. Detect and optionally remove sample outliers

When enabled, the workflow calculates pairwise sample similarity using biweight midcorrelation.

The correlation matrix is converted into a weighted sample network, and standardized sample connectivity is calculated.

Samples with unusually low or high connectivity relative to the overall sample distribution can be classified as outliers and removed.

A QC figure reports the standardized connectivity of each sample.

##### 6. Inspect global expression distributions

Optional diagnostic plots include:

- sample boxplots;
- expression-density curves;
- classical MDS/PCoA-style sample distributions.

Samples can be colored by biological group or known batch.

These plots allow users to examine whether samples differ substantially before and after normalization or batch correction.

##### 7. Apply optional quantile normalization

When requested, continuous measurements are normalized using quantile normalization.

The resulting sample distributions can be reassessed with the same QC plots.

##### 8. Evaluate known batch structure

When a batch variable is supplied, the workflow checks whether the combined group-plus-batch design matrix is full rank.

If group and batch are not independently estimable, the biological and technical effects are confounded.

This determines whether batch should be modeled directly or whether matrix-level correction is attempted.

##### 9. Perform ComBat correction when selected

The workflow can use `sva::ComBat` to correct a known categorical batch variable.

When possible, the biological group is included in the ComBat model so that the biological effect of interest is protected during correction.

If the design is not full rank, the workflow may use a reduced correction model and subsequently analyze the corrected expression matrix.

##### 10. Estimate latent surrogate variables

When SVA is enabled or automatically selected, the workflow estimates the number of surrogate variables and obtains hidden sample-level covariates.

These variables may capture unmeasured technical or biological variation.

The inferred surrogate variables are appended to the metadata and can be incorporated into the downstream limma model.

##### 11. Apply limma batch-effect correction when required

When known batches, surrogate variables, or numerical covariates are present and direct ComBat correction has not been selected successfully, the workflow can use:

`limma::removeBatchEffect`

The correction can account for:

- categorical batch;
- SVA-derived variables;
- numerical covariates;
- the biological design where estimable.

The corrected expression matrix is used for visualization and, when necessary because of design constraints, for differential analysis.

##### 12. Evaluate batch-correction quality

The workflow can assess the corrected matrix using:

- sample distributions;
- density plots;
- MDS;
- sample correlations;
- PCA;
- a minimum-correlation consistency criterion.

These diagnostics help determine whether correction has improved overall sample comparability.

##### 13. Rank variable features for QC

The processed matrix is ranked by median absolute deviation.

The most variable features are used for sample-level correlation and PCA analysis.

This emphasizes informative features while limiting the influence of invariant measurements on sample QC.

##### 14. Perform sample correlation analysis

Pearson correlations are calculated among samples using the most variable features.

The workflow exports:

- the sample correlation matrix;
- clustered correlation heatmaps.

Strong within-group similarity can support biological replicate consistency, whereas unusually low correlations may indicate outliers, batch effects, or heterogeneous samples.

##### 15. Perform PCA quality assessment

The workflow performs PCA on the most variable nonconstant features after standardization.

Outputs include:

- sample PC coordinates;
- variance explained by each component;
- a PCA plot colored by the selected biological group.

PCA is used for exploratory quality assessment rather than as a significance test for differential expression.

##### 16. Define pairwise comparisons

If a comparison table is supplied, the workflow uses the requested group pairs.

Otherwise, all pairwise combinations of experimental groups are generated automatically.

For groups:


$$
G_1,G_2,\ldots,G_k
$$
the workflow can generate up to:
  

$$
\frac{k(k-1)}{2} 
$$
pairwise contrasts.

##### 17. Construct the limma design matrix

The biological grouping variable is encoded in the linear-model design.

When a known batch can be estimated independently, the design can include:
  

$$
\text{Group}+\text{Batch}  
$$
Surrogate variables are appended to the model when available.

The resulting model therefore separates the desired group effect from selected technical covariates.

##### 18. Construct statistical contrasts

The requested pairwise comparisons are transformed into limma contrast vectors using `makeContrasts`.

For:

  

$$
A-B  
$$
the effect estimate represents group A relative to group B.

More complex contrasts can also be expressed when the comparison strings are compatible with the limma design.

##### 19. Select voom or limma-trend according to input and preprocessing

For raw RNA-seq count data whose original count structure has been retained, the workflow uses:

`voom → lmFit → contrasts.fit → eBayes`

For continuous measurements, including microarray and TPM-like inputs, it uses:

`lmFit → contrasts.fit → eBayes(trend = TRUE)`

For count-derived data that have undergone direct matrix-level batch correction, the workflow also uses a limma-trend strategy.

##### 20. Calculate differential statistics

For every biological feature and contrast, the workflow obtains:

- average abundance;
- log2 fold change;
- moderated t statistic;
- raw P value;
- Benjamini–Hochberg adjusted P value;
- limma B statistic internally.

The exported result table retains the major statistics required for interpretation.

##### 21. Calculate group-level expression summaries

For each contrast, the workflow calculates expression or abundance means for the compared groups and retains individual sample measurements for differential features.

This allows statistical results to be inspected together with the underlying measurement profiles.

##### 22. Select differential features

A feature is classified as significantly increased in the first group when:


$$
padj<FDR_{\mathrm{cutoff}}  
$$
and:
  

$$
\log_2FC\geq FC_{\mathrm{cutoff}} 
$$
A feature is classified as significantly decreased when:

  

$$
padj<FDR_{\mathrm{cutoff}}  
$$
and:
  

$$
\log_2FC\leq -FC_{\mathrm{cutoff}} 
$$
The workflow exports separate increased and decreased feature lists.

##### 23. Generate scaled differential-feature matrices

Expression values of selected differential features are extracted and standardized by feature.

These scaled matrices are suitable for downstream heatmap visualization and inspection of sample-level expression patterns.

##### 24. Generate volcano plots

For each comparison, the workflow plots:
  

$$
x=\log_2FC  
$$
and:
  

$$
y=-\log_{10}(FDR)  
$$
Features are classified according to the selected FDR and fold-change thresholds.

Horizontal and vertical threshold lines indicate the differential-feature selection criteria.

##### 25. Export complete results

The workflow exports:

- complete feature-level differential statistics;
- significantly increased feature tables;
- significantly decreased feature tables;
- feature-ID lists;
- combined differential-feature records;
- scaled differential-expression matrices;
- normalized or batch-corrected matrices;
- sample correlation results;
- PCA results;
- metadata;
- parameter summaries;
- volcano plots;
- QC figures;
- reproducible result files.

#### Batch-effect handling strategy

Batch correction is one of the more extensive components of this workflow.

The preferred principle is to **model batch rather than erase it whenever group and batch are independently estimable**.

If a full-rank design can be constructed:


$$
Y  
\sim  
\text{Biological group}  
+  
\text{Batch}  
+  
\text{Covariates}  
$$
the biological contrast can be estimated while adjusting statistically for batch.

The workflow additionally supports direct expression-matrix correction when required.

Possible strategies include:

**ComBat**

Suitable for known categorical batches. The biological design can be supplied to preserve the group effect during correction.

**SVA**

Useful when important hidden sources of variation are not fully captured by known metadata.

**limma::removeBatchEffect**

Useful for creating batch-adjusted continuous expression matrices for visualization and, under selected conditions, downstream modeling.

**Automatic strategy**

When automatic batch handling is enabled, the script attempts to choose among these approaches according to:

- known batch availability;
- design-matrix rank;
- ComBat performance;
- inferred surrogate variables;
- post-correction sample consistency.

Batch correction should not be interpreted as guaranteed removal of all unwanted variation. Biological group and batch that are perfectly confounded cannot be statistically separated by any computational procedure.

#### Interpretation notes

##### Input data type must be specified correctly

Raw RNA-seq counts and normalized continuous expression values represent different statistical objects.

A raw count matrix should be analyzed using the `reads_count` route so that count-specific filtering, library normalization, and mean–variance modeling are performed.

TPM, FPKM, CPM, RPM, microarray intensities, and protein abundance should not be mislabeled as raw counts.

##### Fold change and statistical significance answer different questions

The adjusted *P value* quantifies statistical evidence against the null hypothesis, whereas log2 fold change represents effect magnitude.

A feature can have:

- a very small P value but a small effect;
- a large effect but insufficient statistical evidence;
- both large effect and strong statistical evidence.

Using both thresholds helps prioritize features that are statistically supported and biologically substantial.

##### The contrast direction must be reported

For:


$$
A-B  
$$
positive log2 fold change means higher abundance in A.

Negative log2 fold change means higher abundance in B.

Descriptions such as “upregulated” are ambiguous unless the reference contrast is stated.

##### Batch correction requires experimental-design awareness

Batch correction cannot rescue a design in which biological condition and batch are perfectly confounded.

For example, if every control sample was measured in batch 1 and every treatment sample in batch 2, there is insufficient information to determine whether observed differences arise from treatment or batch.

##### Outlier removal should not be purely automatic

A statistically unusual sample may represent:

- technical failure;
- contamination;
- mislabeled material;
- biological heterogeneity;
- an authentic rare phenotype.

Sample removal should be supported by QC metrics and experimental information.

##### Quantile normalization is not universally appropriate

Quantile normalization can be useful for selected continuous-expression platforms, particularly microarrays, but forcing identical distributions may remove genuine global biological shifts in other data types.

##### PCA and correlation plots are diagnostic

Group separation in PCA does not prove significant differential expression.

Similarly, high within-group correlation does not guarantee that every feature is reproducible.

These plots support quality assessment but do not replace the feature-wise limma model.

##### Multiple-testing correction is essential

Thousands of simultaneous feature-wise tests generate many small *P values* by chance.

Benjamini–Hochberg adjustment should normally be used to control the false-discovery rate.

##### Differential expression does not imply direct biological regulation

A differential gene may reflect:

- direct transcriptional regulation;
- changing cell composition;
- downstream pathway responses;
- environmental differences;
- developmental state;
- batch or residual confounding;
- secondary effects.

Functional enrichment, pathway analysis, network analysis, independent cohorts, and experimental validation are required to move from statistical association toward mechanism.

##### Protein and metabolite applications require appropriate preprocessing

Limma can model many continuous omics measurements, but statistical validity depends on suitable preprocessing.

For proteomics and metabolomics, users should consider:

- log transformation;
- normalization;
- missing values;
- detection limits;
- batch effects;
- heteroscedasticity;
- replicate structure.

The availability of limma does not make raw measurements from every platform directly comparable.


#### Required R packages and versions

| Package        |                Version | 
| -------------- | ---------------------: | 
| `amap`         | `0.8-20` |
| `edgeR`        | `4.4.2` |
| `factoextra`   | `1.0.7` |
| `ggplot2`      |                `4.0.3` |
| `limma`        | `3.62.2` |
| `optparse`     | `1.7.5` |
| `pheatmap`     |               `1.0.13` |
| `RColorBrewer` |                `1.1-3` |
| `reshape2`     |                `1.4.5` |
| `sva`          | `3.54.0` |
| `WGCNA`        | `1.73` |

#### Original peer-reviewed paper(s)

- [Smyth (2004), Linear models and empirical Bayes methods for assessing differential expression in microarray experiments](https://doi.org/10.2202/1544-6115.1027)



### Reverse Complement Fasta

#### Official access link

[https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MjA='](https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MjA=')

#### Core function description

Reverse Complement Fasta is an ImageGP tool for deterministic transformation of nucleotide sequences in FASTA format.

The workflow supports DNA and RNA sequences and can perform three basic sequence operations:

- **Reverse** — reverses the order of bases without changing the bases themselves.
- **Complementary** — replaces each nucleotide with its complementary base while preserving the original sequence order.
- **Reverse Complementary** — replaces each nucleotide with its complementary base and then reverses the sequence order.

Reverse-complement conversion is commonly used when a nucleotide sequence is located on the opposite strand, when sequences need to be standardized to the same orientation, or when preparing sequences for downstream alignment, primer design, motif analysis, gene annotation, cloning, or comparative analysis.

For DNA sequences, the complementary relationships are:


$$
A \leftrightarrow T  
$$
$$
C \leftrightarrow G  
$$
For RNA sequences:



$$
A \leftrightarrow U  
$$
$$
C \leftrightarrow G
$$
For example, the DNA sequence:

```text
ATGCCGTA
```

has the complementary sequence:

```text
TACGGCAT
```

and the reverse-complement sequence:

```text
TACGGCAT
```

For another example:

```text
ATGCCTA
```

the reverse-complement sequence is:

```text
TAGGCAT
```

Each FASTA record is processed independently, and the original sequence identifier is retained so that the transformed sequence can be traced back to its source.

The workflow does not perform sequence alignment, gene prediction, translation, motif discovery, or biological interpretation. It only applies the selected nucleotide transformation.

#### Statistical model or algorithmic principle

The workflow performs a deterministic character-level sequence transformation.

For a nucleotide sequence:


$$
S=s_1s_2\cdots s_n 
$$
the reverse sequence is:


$$
S_{\mathrm{rev}} = 
s_ns_{n-1}\cdots s_1 
$$
The complementary sequence is:


$$
S_{\mathrm{comp}} = 
c(s_1)c(s_2)\cdots c(s_n)  
$$
where ($c(s)$) is the nucleotide-complement function.

For DNA:


$$
c(A)=T,\quad c(T)=A,\quad c(C)=G,\quad c(G)=C
$$
For RNA:



$$
c(A)=U,\quad c(U)=A,\quad c(C)=G,\quad c(G)=C 
$$
The reverse-complement sequence is:


$$
S_{\mathrm{revcomp}} = 
c(s_n)c(s_{n-1})\cdots c(s_1)  
$$
The operation changes sequence orientation or nucleotide representation only. It does not alter sequence length.

Ambiguous nucleotide symbols, when supported by the implementation, should be complemented according to the corresponding IUPAC nucleotide rules.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to reverse, complement, or reverse-complement nucleotide sequences.

Typical applications include:

- obtaining the reverse complement of a DNA sequence;
- converting sequences from the negative strand to the forward-strand orientation;
- preparing nucleotide sequences for alignment;
- checking primer or probe sequences;
- preparing sequences for cloning or construct design;
- standardizing strand orientation before motif analysis;
- processing genomic or transcript sequences extracted from the reverse strand;
- converting RNA sequences using RNA-specific complement rules.

Accepted input format:

- **FASTA** — DNA or RNA nucleotide sequences with identifier lines beginning with `>`.

System demonstration file:

**Demo 1: Nucleotide FASTA file**

[Download `system_file/reverseComplementFasta/text_Demo1.fasta`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/reverseComplementFasta/text_Demo1.fasta)

The main output is a transformed FASTA file containing:

- the original sequence identifiers;
- the transformed nucleotide sequences;
- the same number of sequence records as the input file.

Sequence length is preserved unless invalid characters are removed by input validation.

#### Key biological parameters

- **Type of base sequences** — Select the nucleotide alphabet used for complementary-base conversion.
    
    - `DNA` uses A–T and C–G complementarity.
    - `RNA` uses A–U and C–G complementarity.
    
    Default: `DNA`.
    
    This parameter affects complementary and reverse-complementary operations. The reverse-only operation does not depend on nucleotide complementarity.
    
- **Operation type** — Select the sequence transformation to perform.
    
    - `Reverse` reverses the sequence order but does not complement the bases.
    - `Complementary` replaces each nucleotide with its complementary base while retaining sequence order.
    - `Reverse Complementary` generates the reverse complement of the input sequence.
    
    Default: `Reverse Complementary`.

#### Complete analysis workflow

1. **Read the FASTA file**  
    The tool imports nucleotide sequences and their FASTA identifiers.
    
2. **Validate sequence type**  
    Check whether the sequence characters are compatible with the selected DNA or RNA alphabet.
    
3. **Process each FASTA record independently**  
    Each input sequence is transformed without combining records.
    
4. **Apply the selected operation**  
    Perform reverse, complementary, or reverse-complementary conversion.
    
5. **Preserve sequence identifiers**  
    Retain the original FASTA headers so that output sequences remain traceable to their source records.
    
6. **Validate transformed sequences**  
    Confirm that the output sequence length and nucleotide alphabet are consistent with the selected operation.
    
7. **Export the transformed FASTA file**  
    Save the processed sequences for downstream alignment, primer design, annotation, cloning, or other sequence analyses.
    

#### Interpretation notes

Reverse, complement, and reverse complement are different sequence operations.

For a sequence:

```text
ATGCC
```

the reverse is:

```text
CCGTA
```

the DNA complement is:

```text
TACGG
```

and the reverse complement is:

```text
GGCAT
```

The reverse complement is the operation most commonly required when converting a sequence from one DNA strand to the equivalent sequence written in the conventional 5′→3′ orientation on the opposite strand.

Users should select `DNA` or `RNA` correctly because adenine pairs with thymine in DNA but with uracil in RNA.

The workflow only changes nucleotide representation and orientation. It does not determine which strand is biologically coding, whether a sequence contains a valid open reading frame, or whether the transformed sequence has a particular function.

FASTA identifiers should be preserved because sequence orientation may be important for downstream annotation, primer design, genomic-coordinate interpretation, and reproducibility.

#### Required R packages and versions

Pure Python script.

#### Original peer-reviewed paper(s)

- [Chen et al. (2022), ImageGP: An easy-to-use data visualization web server for scientific researchers](https://doi.org/10.1002/imt2.5)



### Motif match regular expression mode

#### Official access link

[https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MjE='](https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MjE=')

#### Core function description

Motif match (regular expression) is an ImageGP tool for searching user-defined sequence patterns in FASTA files using regular expressions.

The tool scans each input DNA, RNA, or protein sequence for regions that match the supplied regular-expression pattern. When a match is found, the tool records the source sequence, the matched sequence segment, and its location within the original sequence.

It can also extract a user-defined number of residues or bases upstream and downstream of each matched region, allowing the local sequence context around the motif to be examined.

Typical applications include:

- searching for conserved nucleotide or amino-acid motifs;
- screening sequences for known sequence signatures;
- identifying candidate promoter or regulatory elements;
- detecting protein motifs or conserved residue patterns;
- locating restriction sites or sequence tags;
- screening gene, transcript, promoter, CDS, or protein collections;
- extracting sequences containing a specified motif;
- extracting the exact matched sequence for downstream analysis;
- retrieving flanking sequences around a matched region;
- preparing motif-containing sequences for alignment, annotation, mutagenesis, or experimental validation.

The motif is defined using a regular-expression formula rather than a fixed sequence only. This allows both exact and flexible pattern matching.

For example, a fixed DNA motif can be searched using:

```text
ATGCGT
```

whereas a variable motif can be represented using a regular expression such as:

```text
ATG[AT]GT
```

which matches either:

```text
ATGAGT
```

or:

```text
ATGTGT
```

More complex expressions can describe variable positions, repeated residues, alternative motifs, or constrained sequence patterns.

For every successful match, the workflow can output:

- the identifier of the source FASTA sequence;
- the complete source sequence containing the motif;
- the exact matched sequence;
- the position of the match when supported;
- the specified upstream flanking sequence;
- the specified downstream flanking sequence;
- the combined motif-centered sequence context.

The tool is deterministic. It does not calculate motif enrichment, motif significance, position-weight matrices, binding affinity, transcription-factor specificity, or evolutionary conservation. A matched regular-expression pattern indicates only that the specified sequence pattern is present.

#### Statistical model or algorithmic principle

The workflow applies regular-expression pattern matching independently to each FASTA sequence.

Let the input sequence be:


$$
S=s_1s_2\cdots s_n
$$
and let the user-defined regular expression be:



$$
R  
$$
The workflow searches for sequence intervals:



$$
S[i:j]  
$$
that satisfy:



$$
S[i:j] \sim R  
$$
where ($\sim$) indicates that the sequence segment matches the regular-expression pattern.

For a matched interval beginning at position (i) and ending at position (j), the workflow may additionally extract upstream and downstream sequence context.

If the requested upstream length is (u), the upstream sequence is conceptually:


$$
S[\max(1,i-u):i-1]  
$$
If the requested downstream length is (d), the downstream sequence is:


$$
S[j+1:\min(n,j+d)]  
$$
The complete extracted region may therefore be represented as:


$$
\text{upstream}  
+  
\text{matched motif}  
+  
\text{downstream}  
$$
When a motif occurs near the beginning or end of a sequence, fewer than the requested number of upstream or downstream residues may be available. The workflow should retain only the sequence that exists within the FASTA record rather than extending beyond sequence boundaries.

The procedure performs pattern matching only and does not estimate statistical significance.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to determine whether a user-defined sequence pattern occurs within a collection of nucleotide or protein sequences and to retrieve the corresponding matched sequences.

Typical applications include:

- searching promoter sequences for candidate cis-regulatory motifs;
- searching coding sequences for nucleotide signatures;
- identifying amino-acid motifs in protein families;
- detecting catalytic or binding-site sequence patterns;
- screening sequences for degenerate motifs;
- locating sequence tags or conserved domains represented by simple patterns;
- extracting motif-positive genes or proteins;
- obtaining motif-centered sequence windows;
- preparing matched sequences for subsequent alignment or functional analysis.

Accepted input format:

- **FASTA** — Nucleotide or protein sequences with identifier lines beginning with `>`.

The tool additionally requires a regular-expression motif definition.

System demonstration files:

**Demo 1: FASTA sequence file and regular-expression motif**

[Download `system_file/reSearch/text_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/reSearch/text_Demo1.txt)

[Download `system_file/reSearch/motif_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/reSearch/motif_Demo1.txt)

The main outputs include:

- sequences containing at least one matched motif;
- the corresponding source sequence identifiers;
- the exact matched sequence segments;
- optional upstream sequence;
- optional downstream sequence;

#### Key biological and sequence parameters

- **Motif in regular expression formula** — Specify the sequence motif using regular-expression syntax.
    
    The expression may describe:
    
    - an exact sequence;
    - alternative residues;
    - optional residues;
    - repeated residues;
    - residue ranges;
    - variable-length regions;
    - other sequence constraints supported by the regular-expression engine.
    
    Examples:
    
    Exact sequence:
    
    ```text
    ATGCGT
    ```
    
    Either A or T at one position:
    
    ```text
    ATG[AT]GT
    ```
    
    Any nucleotide at one position:
    
    ```text
    ATG.GT
    ```
    
    Repeated nucleotide pattern:
    
    ```text
    A{3,5}
    ```
    
    Users should ensure that the regular expression is compatible with the alphabet and syntax used by the workflow.
    
- **Also extract upstream sequences of matched part** — Specify the number of bases or amino-acid residues to extract immediately upstream of each matched motif.
    
    Default: `0`.
    
    A value of `0` returns no additional upstream sequence.
    
    For example, if the value is `20`, the workflow attempts to extract up to 20 residues before the beginning of the matched motif.
    
- **Also extract downstream sequences of matched part** — Specify the number of bases or amino-acid residues to extract immediately downstream of each matched motif.
    
    Default: `0`.
    
    A value of `0` returns no additional downstream sequence.
    
    For example, if the value is `20`, the workflow attempts to extract up to 20 residues after the end of the matched motif.
    

#### Common application patterns

**Exact motif search**

A fixed nucleotide or protein sequence is supplied directly.

For example:

```text
TATAAA
```

The workflow returns FASTA records containing this exact sequence and the matched segments.

**Degenerate motif search**

A regular expression allows several possible residues at selected positions.

For example:

```text
TATA[AT]A
```

This can detect several closely related sequence variants using one query.

**Protein motif search**

A protein pattern can be represented using amino-acid characters and regular-expression syntax.

For example:

```text
C..C
```

matches two cysteine residues separated by any two residues.

Such matches are candidate sequence patterns only and should not automatically be interpreted as functional domains.

**Motif-centered sequence extraction**

When upstream and downstream lengths are specified, the workflow extracts the sequence surrounding every matched motif.

This is useful for:

- sequence alignment;
- logo construction;
- examination of motif context;
- primer design;
- mutagenesis design;
- comparison of conserved flanking residues.

**Sequence filtering**

The tool can function as a FASTA filtering tool.

Sequences containing the specified motif are retained, allowing a large sequence collection to be reduced to motif-positive candidates.

#### Complete analysis workflow

1. **Read the FASTA file**  
    The workflow imports sequence identifiers and sequence contents.
    
2. **Read the regular-expression motif**  
    The supplied motif expression is parsed using the regular-expression engine.
    
3. **Validate the motif expression**  
    Confirm that the regular expression is syntactically valid and suitable for the input sequence alphabet.
    
4. **Scan each sequence independently**  
    Search every FASTA record for regions matching the supplied motif.
    
5. **Identify successful matches**  
    Record which sequences contain at least one matched region.
    
6. **Extract the matched sequence**  
    Retrieve the exact substring corresponding to each successful regular-expression match.
    
7. **Record the match location**  
    When supported by the implementation, record the start and end positions of the match within the source sequence.
    
8. **Extract upstream sequence when requested**  
    Retrieve the specified number of residues preceding the matched region, limited by the beginning of the source sequence.
    
9. **Extract downstream sequence when requested**  
    Retrieve the specified number of residues following the matched region, limited by the end of the source sequence.
    
10. **Preserve source identifiers**  
    Maintain the original FASTA identifier for each matched record.
    
11. **Handle multiple matches**  
    When one sequence contains multiple motif occurrences, each match should be recorded separately or explicitly summarized according to the workflow implementation.
    
12. **Export matched sequences**  
    Save the full FASTA records containing the motif.
    
13. **Export matched regions**  
    Save the exact motif matches and optional flanking sequences.
    

#### Interpretation notes

A regular-expression match indicates that the specified sequence pattern exists in the input sequence. It does not establish that the sequence is biologically functional.

For example, detecting a putative transcription-factor binding motif in a promoter does not demonstrate that:

- the transcription factor binds the site;
- the site is accessible in chromatin;
- the motif regulates the corresponding gene;
- the motif is evolutionarily conserved;
- mutation of the site alters transcription.

These questions require additional analyses or experiments.

Similarly, matching a protein sequence pattern does not prove that the corresponding residues form a functional catalytic site, binding motif, or structural domain.

Regular expressions are different from position-weight matrices or probabilistic motif models. A regular expression defines explicit allowed and disallowed sequence patterns, whereas PWM-based approaches assign graded scores to motif similarity.

Users should also consider strand orientation for nucleotide motifs. Searching only the supplied sequence detects the motif in that sequence orientation. If motifs on both DNA strands are biologically relevant, the reverse-complement pattern or reverse-complement sequences may also need to be searched unless the workflow performs this automatically.

The regular-expression syntax should be chosen carefully. Characters such as:

```text
.
*
+
?
[
]
(
)
{
}
|
^
$
```

have special meanings in regular expressions. If these characters are intended to be matched literally, they may require escaping.

Multiple motif occurrences within the same FASTA sequence should be distinguished. A sequence-level result answers whether a motif-positive sequence exists, whereas a match-level result records every individual occurrence.

Flanking-sequence extraction does not change the motif match itself. It only provides additional sequence context around the identified region.

The resulting files are suitable for downstream sequence filtering, alignment, motif-context analysis, network annotation, candidate screening, or experimental design.

#### Required R packages and versions

Pure Python scripts.

#### Original peer-reviewed paper(s)

- [Chen et al. (2022), ImageGP: An easy-to-use data visualization web server for scientific researchers](https://doi.org/10.1002/imt2.5)



### Extract Fasta

#### Official access link

[https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MjI='](https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MjI=')

#### Core function description

Extract Fasta is an ImageGP tool for extracting selected nucleotide or protein sequences from a FASTA file according to sequence identifiers or identifier-matching patterns.

The tool compares FASTA header identifiers against a user-supplied list of target IDs or matching expressions and returns either:

- sequences whose identifiers match the supplied criteria; or
- sequences whose identifiers do not match the supplied criteria.

Two matching strategies are supported:

- **Exact match** — extracts sequences whose FASTA identifiers exactly match the supplied target IDs.
- **Regular-expression match** — extracts sequences whose identifiers satisfy a user-defined regular-expression pattern, allowing flexible or fuzzy pattern-based selection.

This tool is useful when a large FASTA file contains many genes, transcripts, proteins, contigs, scaffolds, chromosomes, isoforms, or other sequence records and only a specific subset is required for downstream analysis.

Typical applications include:

- extracting genes from a genome or transcriptome FASTA file using a gene-ID list;
- extracting proteins corresponding to candidate genes;
- retrieving selected transcripts from a transcriptome;
- extracting sequences belonging to a gene family;
- selecting sequences whose IDs share a common prefix or suffix;
- extracting chromosome-, scaffold-, or contig-specific records;
- obtaining sequences identified by differential-expression or enrichment analysis;
- extracting candidate enzyme or transcription-factor sequences;
- removing unwanted sequences by exporting unmatched records;
- preparing a smaller FASTA file for alignment, BLAST, phylogenetic analysis, motif search, primer design, annotation, or other downstream workflows.

For example, given the FASTA file:

```text
>GeneA
ATGCGT...
>GeneB
ATGGCA...
>GeneC
ATGAAA...
```

and a target-ID list:

```text
GeneA
GeneC
```

exact matching returns:

```text
>GeneA
ATGCGT...
>GeneC
ATGAAA...
```

Alternatively, a regular-expression pattern such as:

```text
Gene[AC]
```

can retrieve the same two records without listing each identifier individually.

The tool only filters FASTA records according to identifiers. It does not align sequences, search sequence motifs, infer homology, modify sequence content, or determine biological function.

#### Statistical model or algorithmic principle

The workflow performs deterministic identifier-based record filtering.

Let the input FASTA file contain records:


$$
F=  
{(h_1,s_1),(h_2,s_2),\ldots,(h_n,s_n)}  
$$
where:

- ($h_i$) is the FASTA header or sequence identifier;
- ($s_i$) is the corresponding nucleotide or protein sequence.

Let the user provide a set of target identifiers:



$$
Q=  
{q_1,q_2,\ldots,q_m}  
$$
or a regular-expression pattern:



$$
R  
$$
##### Exact matching

For exact matching, record (i) is considered matched when:



$$
h_i=q_j  
$$
for at least one target identifier ($q_j$).

The matched output is therefore:



$$
F_{\mathrm{match}} = 
{(h_i,s_i):h_i\in Q}  
$$
The unmatched output is:



$$
F_{\mathrm{unmatch}} = 
F\setminus F_{\mathrm{match}}  
$$
##### Regular-expression matching

For regular-expression matching, record (i) is selected when its identifier satisfies:



$$
h_i \sim R  
$$
where ($\sim$) indicates a successful regular-expression match.

For example:

```text
^CYP
```

matches identifiers beginning with `CYP`, whereas:

```text
CYP71D[0-9]+
```

can match identifiers such as:

```text
CYP71D1
CYP71D12
CYP71D345
```

according to the syntax supported by the regular-expression engine.

The workflow preserves the original sequence associated with each selected FASTA identifier.

No statistical inference is performed.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to retrieve or exclude FASTA records according to sequence identifiers.

Typical applications include:

- extracting a list of target genes;
- extracting proteins corresponding to candidate genes;
- selecting differential genes from a transcriptome FASTA file;
- retrieving sequences belonging to one gene family;
- extracting selected contigs or scaffolds;
- selecting sequences with IDs matching a naming pattern;
- removing contaminant or unwanted sequence records;
- generating a reduced FASTA database;
- preparing sequence subsets for BLAST, alignment, phylogeny, motif search, or annotation.

Accepted input formats:

- **FASTA** — Nucleotide or protein sequence file containing identifiers and sequences.
- **TXT/TSV** — A text file containing target sequence IDs or ID-matching patterns.

System demonstration files:

**Demo 1: Extract FASTA sequences using an ID pattern**

[Download `system_file/extractFasta/text_Dmo1.fasta`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/extractFasta/text_Dmo1.fasta)
[Download `system_file/extractFasta/id_Dmo1.fasta`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/extractFasta/id_Dmo1.fasta)

**Demo 2: Extract FASTA sequences using exact sequence IDs**

[Download `system_file/extractFasta/Human.fa`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/extractFasta/Human.fa)
[Download `system_file/extractFasta/Human.id.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/extractFasta/Human.id.txt)

The main outputs include:

- FASTA records whose IDs match the supplied criteria;
- FASTA records whose IDs do not match the supplied criteria, when requested;
- original FASTA identifiers;
- unchanged nucleotide or protein sequences;
- a filtered FASTA file suitable for downstream analysis.

The workflow may additionally report:

- number of input FASTA records;
- number of matched records;
- number of unmatched records;
- target IDs for which no FASTA record was found;
- reproducible parameter settings.

#### Key biological and sequence parameters

- **Subset sequence IDs or ID patterns** — Supply the sequence identifiers or identifier-matching patterns used to select FASTA records.
    
    In exact-match mode, this input should contain the specific FASTA IDs to retrieve.
    
    Examples:
    
    ```text
    GeneA
    GeneB
    GeneC
    ```
    
    In regular-expression mode, it may contain one or more patterns describing groups of identifiers.
    
    Examples:
    
    ```text
    ^CYP
    ```
    
    for identifiers beginning with `CYP`, or:
    
    ```text
    CYP71D[0-9]+
    ```
    
    for identifiers matching a defined CYP71D naming pattern.
    
    The matching criterion is applied to FASTA identifiers rather than to the nucleotide or protein sequence itself.
    
- **Exact match or fuzzy match** — Select how the supplied identifiers or patterns are compared with FASTA headers.
    
    Available choices:
    
    - `Exact`
    - `Regular Expression`
    
    Default: `Exact`.
    
    **Exact** should be used when the complete target sequence IDs are known.
    
    **Regular Expression** should be used when records should be selected according to a common identifier pattern, prefix, suffix, numbering scheme, or other flexible naming rule.
    
    The term “fuzzy match” should be used cautiously. Regular-expression matching is pattern matching, not approximate string similarity based on edit distance. Therefore, **Exact match or pattern match** would be a more accurate parameter name.
    
- **Output matched or unmatched sequences** — Determine which FASTA records are exported.
    
    Available choices:
    
    - `Match`
    - `Unmatch`
    
    Default: `Match`.
    
    `Match` exports records satisfying the selected ID criteria.
    
    `Unmatch` exports all records that do not satisfy the criteria.
    
    The `Unmatch` option is useful for:
    
    - removing contaminant sequences;
    - excluding selected chromosomes or scaffolds;
    - removing identified candidate sequences from a reference FASTA;
    - generating a complementary sequence dataset.
    
- **Output sequences in one line** — Control the formatting of sequence lines in the output FASTA file.
    
    Available choices:
    
    - `Yes`
    - `No`
    
    Default: `Yes`.
    
    When `Yes` is selected, each complete sequence is written on a single line below its FASTA header.
    
    For example:
    
    ```text
    >GeneA
    ATGCGTACGTTAGC...
    ```
    
    When `No` is selected, sequences may retain or use wrapped multi-line FASTA formatting.
    
    This parameter affects output formatting only and does not change sequence content.
    

#### Exact matching versus regular-expression matching

##### Exact matching

Exact matching is appropriate when a complete list of sequence IDs is available.

For example, given:

```text
>gene001
>gene002
>gene010
```

and target ID:

```text
gene001
```

only:

```text
gene001
```

should be retrieved.

This mode provides the most precise sequence extraction and minimizes accidental matches.

##### Regular-expression matching

Regular-expression matching is useful when several target IDs share a naming pattern.

For example:

```text
^Chr1_
```

may retrieve all sequence IDs beginning with `Chr1_`.

A pattern such as:

```text
isoform[1-3]$
```

may identify records whose IDs end with `isoform1`, `isoform2`, or `isoform3`.

Regular expressions can therefore provide a compact way to extract:

- gene families;
- chromosome-specific records;
- transcript isoforms;
- proteins with common database prefixes;
- sequences from defined identifier categories.

However, broad patterns can unintentionally match unrelated identifiers. Pattern-based extraction should therefore be checked before downstream analysis.

#### Complete analysis workflow

1. **Read the input FASTA file**  
    The workflow parses FASTA headers and corresponding nucleotide or protein sequences.
    
2. **Read target IDs or ID patterns**  
    Import the user-supplied identifier list or regular-expression patterns.
    
3. **Validate FASTA identifiers**  
    Check that each FASTA record contains a valid identifier and associated sequence.
    
4. **Select the matching strategy**  
    Choose exact identifier matching or regular-expression pattern matching.
    
5. **Compare each FASTA identifier**  
    Evaluate every sequence identifier against the supplied target IDs or patterns.
    
6. **Classify each FASTA record**  
    Mark each record as matched or unmatched.
    
7. **Select the requested record class**  
    Retain matched records when `Match` is selected or complementary unmatched records when `Unmatch` is selected.
    
8. **Preserve complete sequence records**  
    Copy the original FASTA identifier and sequence without modifying the biological sequence.
    
9. **Apply output-line formatting**  
    Write each sequence on one line or using wrapped FASTA formatting according to the selected option.
    
10. **Export the filtered FASTA file**  
    Save the selected sequence subset for downstream analysis.
    
11. **Check extraction completeness**  
    Compare requested target IDs with matched FASTA records and identify any requested IDs that were not found when possible.
    
12. **Export reproducible parameters**  
    Record the matching mode, target ID list or pattern, output mode, and FASTA formatting option.
    

#### Interpretation notes

FASTA extraction is based on sequence identifiers, not on sequence similarity.

Exact matching requires the identifier in the query to correspond exactly to the identifier recognized by the workflow.

Users should therefore check whether the FASTA header contains additional descriptions.

For example:

```text
>GeneA description of protein
```

may contain a primary identifier `GeneA` plus additional annotation text. Whether exact matching is performed against the first whitespace-delimited identifier or the entire FASTA header should be defined by the implementation.

Identifier versions are also important. For example:

```text
ENST000001.1
```

and:

```text
ENST000001.2
```

are different identifiers under exact matching.

Regular-expression matching is more flexible but can retrieve unintended records if the expression is too broad.

For example:

```text
Gene1
```

used as a simple pattern could potentially match:

```text
Gene1
Gene10
Gene11
Gene100
```

depending on the implementation.

When an exact identifier is required, anchors can be used in regular-expression mode:

```text
^Gene1$
```

to indicate the beginning and end of the identifier.

Special regular-expression characters such as:

```text
.
*
+
?
[
]
(
)
{
}
|
^
$
```

have specific meanings and may require escaping if they are intended as literal characters.

The `Unmatch` option performs complementary filtering. It is particularly useful for sequence removal, but users should verify the number of excluded and retained records to avoid unintentionally discarding sequences.

Sequence-line formatting has no biological effect. Single-line and wrapped FASTA formats represent the same nucleotide or protein sequence.

The resulting FASTA file should be checked for:

- expected number of extracted sequences;
- correct FASTA identifiers;
- requested IDs that were not found;
- unintended regular-expression matches;
- duplicated identifiers;
- preservation of complete sequence records.

The workflow is a sequence-selection utility rather than a sequence-similarity or annotation method. Its reliability depends primarily on correct FASTA identifiers and appropriate matching rules.

#### Required R packages and versions

Pure python scripts.

#### Original peer-reviewed paper(s)

- [Chen et al. (2022), ImageGP: An easy-to-use data visualization web server for scientific researchers](https://doi.org/10.1002/imt2.5)



### RNA translation

#### Official access link

[https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MjQ='](https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MjQ=')

#### Core function description

RNA translation is an ImageGP tool based on EMBOSS `transeq` for translating nucleotide sequences into amino-acid sequences.

The workflow reads nucleotide sequences in FASTA format and translates them according to the selected:

- sequence strand;
- reading frame;
- genetic code or codon table.

Although the tool is named RNA translation, the input may be nucleotide sequence written using standard DNA or RNA notation. Conceptually, translation converts a nucleotide sequence into a protein sequence by reading consecutive codons and mapping each codon to its corresponding amino acid according to the selected genetic code.

For a nucleotide sequence:

`AUGGCUUAC...`

translation in the first reading frame produces codons:

`AUG | GCU | UAC | ...`

which are translated into amino acids according to the selected codon table.

The workflow is useful for:

- translating transcript or mRNA sequences into proteins;
- translating predicted coding sequences;
- checking candidate open reading frames;
- generating protein sequences from assembled transcripts;
- translating nucleotide sequences before protein-domain analysis;
- preparing protein sequences for BLASTP, HMMER, motif search, structure prediction, or phylogenetic analysis;
- comparing alternative reading frames;
- translating sequences located on the reverse strand;
- applying non-standard genetic codes for mitochondria, plastids, microorganisms, or other biological systems when appropriate.


Translation is completely determined by the sequence, strand, reading frame, and codon table. The tool does not predict the biologically correct coding region, determine the true translation start site, identify exon boundaries, or verify whether the resulting protein is functional.

If the input sequence does not begin at the biological start codon or does not correspond exactly to a coding sequence, different reading-frame choices can produce substantially different proteins.

#### Statistical model or algorithmic principle

Translation is a deterministic codon-to-amino-acid mapping.

Let the nucleotide sequence be:


$$
S=s_1s_2s_3\cdots s_n  
$$
A reading frame determines where codon partitioning begins.

For the first forward reading frame, codons are:


$$
(s_1s_2s_3),  
(s_4s_5s_6),  
(s_7s_8s_9),  
\ldots  
$$
For the second frame:


$$
(s_2s_3s_4),  
(s_5s_6s_7),  
(s_8s_9s_{10}),  
\ldots  
$$
For the third frame:


$$
(s_3s_4s_5),  
(s_6s_7s_8),  
(s_9s_{10}s_{11}),  
\ldots  
$$
Each codon $c_i$ is translated according to a genetic-code function:


$$
a_i = G(c_i)  
$$
where:

- $c_i$ is one nucleotide triplet;
- $G$ is the selected codon table;
- $a_i$ is the resulting amino acid.

The translated protein is:


$$
P=a_1a_2a_3\cdots a_m  
$$
where approximately:


$$
m=\left\lfloor \frac{n-f}{3} \right\rfloor  
$$
and $f$ represents the reading-frame offset.

For sequences on the reverse strand, the workflow first obtains the reverse-complement sequence and then performs translation in the selected reverse reading frame.

A nucleotide sequence therefore has up to six conventional translation frames:

- three frames on the forward strand;
- three frames on the reverse-complement strand.

These are commonly written as:

- `+1`
- `+2`
- `+3`
- `-1`
- `-2`
- `-3`

The selected codon table determines how each triplet is interpreted. Most codons have the same meaning across common genetic codes, but some codons may encode different amino acids or termination signals in mitochondrial, plastid, or microbial genetic codes.

Stop codons are represented according to the behavior of `transeq`, commonly using `*` in translated protein sequences.


#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this workflow when the biological objective is to translate nucleotide sequences into amino-acid sequences using a defined strand, reading frame, and genetic code.

Typical applications include:

- translating mRNA sequences;
- translating CDS sequences;
- translating assembled transcripts;
- translating predicted genes;
- checking alternative open reading frames;
- translating reverse-strand genes;
- generating proteins for BLASTP analysis;
- preparing protein FASTA files for domain annotation;
- preparing sequences for motif analysis;
- generating proteins for phylogenetic analysis;
- evaluating alternative genetic codes.

Accepted input format:

- **FASTA** — Nucleotide sequences with identifier lines beginning with `>`.
    

System demonstration file:

**Demo 1: Nucleotide FASTA file for translation**

[Download `system_file/transeq/nucleotide.fa`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/transeq/nucleotide.fa)

The main outputs include:

- translated amino-acid sequences;
- FASTA identifiers linked to the corresponding input sequences;
- translated products for the selected reading frame or frames;
- protein FASTA files suitable for downstream analysis.


#### Key biological and sequence parameters

- **Frames used for translation** — Select the reading frame or frames used to partition the nucleotide sequence into codons.
    
    Default: `the first frame`.
    
    For a forward nucleotide sequence, the three possible frames begin at nucleotide positions 1, 2, and 3.
    
    For example, given:
    
    `AAATGGCT...`
    
    frame 1 reads:
    
    `AAA | TGG | ...`
    
    frame 2 reads:
    
    `AAT | GGC | ...`
    
    frame 3 reads:
    
    `ATG | GCT | ...`
    
    These can generate completely different amino-acid sequences.
    
    If the sequence is already a validated CDS and begins at the correct coding position, the first reading frame is normally appropriate.
    
    If the correct coding frame is unknown, multiple frames may need to be examined.
    
- **Select sequence strand** — Select whether translation is performed on the supplied sequence or its reverse complement.
    
    Typical choices include:
    
    - `Forward chain`
    - `Reverse chain`
    
    Default: `Forward chain`.
    
    For genes annotated on the forward strand, use the forward sequence.
    
    For sequences derived from the opposite genomic strand, translation may require the reverse-complement orientation.
    
    Strand selection affects both sequence orientation and the resulting reading frame.
    
- **Codon table** — Select the genetic code used to translate nucleotide triplets into amino acids.
    
    Default: `Standard`.
    
    The standard genetic code is suitable for most nuclear protein-coding genes.
    
    Alternative codon tables may be required for:
    
    - mitochondrial genomes;
    - plastid genomes;
    - certain bacteria and archaea;
    - selected protists;
    - specialized organellar or taxonomic systems.
    
    Users should choose the codon table according to the biological origin of the sequence.
    
    An incorrect codon table may introduce false stop codons or incorrect amino-acid substitutions.
    

#### Reading-frame interpretation

A nucleotide sequence may produce different proteins depending on the selected reading frame.

For example:

```text
ATGGCCATTGTA
```

Frame 1:

```text
ATG | GCC | ATT | GTA
```

Frame 2:

```text
TGG | CCA | TTG | ...
```

Frame 3:

```text
GGC | CAT | TGT | ...
```

The three translated products are different because codon boundaries change.

For the reverse strand, the reverse-complement sequence is generated first, and another three possible frames can be evaluated.

Thus, a double-stranded DNA region theoretically permits six-frame translation.

#### Codon table and stop codons

Translation depends on the selected genetic code.

Under the standard genetic code, common stop codons include:

- `UAA`
- `UAG`
- `UGA`

or equivalently in DNA notation:

- `TAA`
- `TAG`
- `TGA`

A translated sequence containing many internal stop codons may indicate:

- an incorrect reading frame;
- incorrect strand selection;
- an incomplete transcript;
- sequencing errors;
- frameshift mutations;
- intronic sequence remaining in the input;
- pseudogene sequence;
- use of an inappropriate codon table.

However, the presence of a stop codon alone does not identify the cause.

#### Complete analysis workflow

1. **Read the nucleotide FASTA file**  
    The workflow imports sequence identifiers and nucleotide sequences.
    
2. **Validate sequence records**  
    Check that FASTA records contain valid nucleotide sequence characters.
    
3. **Select the sequence strand**  
    Use the input sequence directly for the forward strand or generate its reverse complement for reverse-strand translation.
    
4. **Select the reading frame**  
    Determine whether translation starts from nucleotide position 1, 2, or 3 of the selected strand.
    
5. **Select the genetic code**  
    Load the specified codon table for nucleotide-to-amino-acid conversion.
    
6. **Partition the sequence into codons**  
    Divide the selected sequence into consecutive triplets according to the reading-frame offset.
    
7. **Translate each codon**  
    Convert every complete codon to its corresponding amino acid using the selected codon table.
    
8. **Handle stop codons**  
    Represent termination codons according to the EMBOSS `transeq` output convention.
    
9. **Handle incomplete terminal codons**  
    Bases remaining at the end of the sequence that do not form a complete triplet are not translated into a complete amino acid.
    
10. **Preserve sequence identifiers**  
    Maintain a traceable relationship between each translated protein and its original nucleotide FASTA record.
    
11. **Generate translated protein sequences**  
    Produce the amino-acid sequence for the selected frame or frames.
    
12. **Export protein FASTA output**  
    Save translated proteins for downstream sequence analysis.

#### Common application scenarios

**Translation of validated CDS sequences**

When a sequence is already an annotated coding sequence with the correct 5′ coding boundary, translation usually uses:

- forward strand;
- first frame;
- appropriate organism-specific codon table.

This is the most straightforward use case.

**Translation of transcript sequences with unknown ORFs**

If a transcript contains untranslated regions or its coding frame is uncertain, a single first-frame translation may not represent the true protein.

Users may need to:

- inspect several frames;
- identify candidate ORFs;
- compare translated products with known proteins;
- use dedicated ORF-prediction tools.

`transeq` performs translation but does not itself establish which ORF is biologically correct.

**Translation of reverse-strand genomic regions**

If a gene is located on the reverse genomic strand, the corresponding nucleotide region must be reverse-complemented before translation.

The strand parameter allows this orientation to be handled directly.

**Six-frame translation**

When the coding strand and frame are unknown, all six possible frames can be considered:


$$
+1,+2,+3,-1,-2,-3  
$$
Six-frame translation can be useful for:

- searching genomic sequence against protein databases;
- detecting potential coding regions;
- examining unannotated contigs;
- checking frameshift or orientation issues.

However, most resulting translations will not represent true proteins.

#### Interpretation notes

Translation converts nucleotide triplets into amino acids but does not predict biological coding potential.

A translated amino-acid sequence is meaningful only if:

- the correct strand is used;
- the correct reading frame is selected;
- the correct genetic code is applied;
- the input sequence corresponds to an appropriate coding region.

A long amino-acid sequence without stop codons may suggest a plausible ORF but is not sufficient evidence of a functional protein.

Similarly, an early stop codon does not automatically mean that the gene is nonfunctional. It may result from:

- incorrect strand orientation;
- incorrect frame;
- incomplete sequence;
- sequencing error;
- intron retention;
- frameshift;
- non-standard genetic code.

For transcriptome assemblies, users should distinguish complete CDS sequences from full transcripts containing 5′ and 3′ untranslated regions. Direct first-frame translation of a full transcript may not recover the correct protein unless the CDS starts at the first nucleotide.

For genomic DNA, introns must generally be removed before conventional translation of eukaryotic protein-coding genes. Directly translating an unspliced genomic region will usually produce incorrect amino-acid sequences.

For organellar sequences or unusual organisms, the appropriate codon table should be selected carefully.

The workflow does not perform:

- ORF prediction;
- start-codon prediction;
- splice-site prediction;
- CDS annotation;
- protein-function prediction;
- sequence alignment;
- domain annotation.

Its output is a deterministic translation of the supplied nucleotide sequence under the user-selected translation rules.

#### Required R packages and versions

EMBOSS `transeq` (EMBOSS:6.6.0.0)

#### Original peer-reviewed paper(s)

- [Chen et al. (2022), ImageGP: An easy-to-use data visualization web server for scientific researchers](https://doi.org/10.1002/imt2.5)




### LEfSe

#### Official access link

[https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MzY='](https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MzY=')

#### Core function description

LEfSe (Linear Discriminant Analysis Effect Size) is an ImageGP tool for identifying biological features that differ consistently among two or more predefined groups and for ranking those features according to their discriminatory effect size.

It is most commonly used in microbiome studies, including:

- amplicon sequencing;
- 16S rRNA sequencing;
- ITS sequencing;
- shotgun metagenomics;
- microbial taxonomic profiling;
- microbial functional profiling.

Typical input features include:

- phyla;
- classes;
- orders;
- families;
- genera;
- species;
- ASVs;
- OTUs;
- metagenomic genes;
- gene families;
- KEGG orthologs;
- pathways;
- functional modules.

However, LEfSe is not intrinsically restricted to microbial data. Any appropriately organized quantitative feature matrix can in principle be analyzed, including:

- gene-expression data;
- transcript abundance;
- protein abundance;
- metabolite abundance;
- pathway activity;
- other continuous or abundance-like molecular measurements.

Its main strength is support for **multi-group biomarker discovery**. Rather than requiring only a simple two-group comparison, LEfSe can screen several biological classes simultaneously and identify features whose distributions differ among groups and whose differences are sufficiently consistent and large to discriminate one class from the others.

For example, given three groups:

- Healthy;
- Disease A;
- Disease B;

LEfSe can identify features preferentially enriched in each group within a single analysis framework.

A typical LEfSe workflow combines:

1. a non-parametric test across biological classes;
2. optional consistency testing across subclasses;
3. linear discriminant analysis to estimate the magnitude of class-associated differences.

The result is a ranked list of candidate biomarkers characterized by both statistical evidence and LDA effect size.

The ImageGP implementation supports two major usage modes.

**Mode 1: Perform LEfSe analysis from an abundance matrix**

Users provide a feature-abundance matrix with group information, and the workflow performs normalization, statistical testing, LDA effect-size estimation, biomarker selection, and visualization.

**Mode 2: Re-plot an existing LEfSe result**

Users may upload a previously generated LEfSe result table, manually edit or filter the result, and regenerate publication-ready LEfSe figures without rerunning the statistical analysis.

This second mode is particularly useful for:

- manually selecting biologically relevant biomarkers;
- removing redundant taxonomic levels;
- changing displayed taxonomy depth;
- adjusting feature labels;
- changing colors;
- controlling which biomarkers are shown;
- preparing cleaner publication figures.

The main outputs may include:

- differential-feature tables;
- class-associated biomarker lists;
- LDA effect-size rankings;
- LDA score bar plots;
- taxonomic cladograms when hierarchical taxonomy is available;
- per-feature abundance plots;
- processed result tables;
- reproducible analysis output.

LEfSe should be interpreted as a biomarker-discovery and prioritization method. A feature identified as a group-associated biomarker is not automatically causal, mechanistically important, or independently validated.

#### Statistical model or algorithmic principle

LEfSe combines non-parametric hypothesis testing with linear discriminant analysis.

The classical workflow contains three major steps.

##### 1. Kruskal–Wallis test across classes

For each biological feature $f$, LEfSe first evaluates whether its distribution differs among the predefined classes.

Suppose there are $K$ groups:


$$
G_1,G_2,\ldots,G_K  
$$
The null hypothesis is:


$$
H_0:  
F_{G_1}
= F_{G_2}
= \cdots
= F_{G_K}  
$$
where $F_{G_k}$ represents the distribution of the feature in group $k$.

The Kruskal–Wallis test is rank based and does not require the measurements to follow a normal distribution.

Features passing the selected class-level *P-value* threshold are retained for subsequent analysis.

This step is particularly useful for multi-group comparisons because it tests whether at least one group differs from the others.

##### 2. Wilcoxon test across subclasses

When a subclass variable is supplied, LEfSe evaluates whether the class-associated difference is consistent across subclasses.

For example:

- class: Disease status;
- subclass: Sex;

or:

- class: Treatment;
- subclass: Experimental batch.

The pairwise Wilcoxon rank-sum test is used to assess whether the direction of the feature difference remains consistent across relevant subclass comparisons.

This step can reduce biomarkers driven only by one narrow subgroup.

If no subclass variable is supplied, this stage may be skipped.

##### 3. Linear discriminant analysis effect size

Features passing the non-parametric tests are then evaluated using linear discriminant analysis.

LDA identifies combinations of features that separate predefined classes and provides an effect-size score for each candidate biomarker.

Conceptually, LDA searches for a projection:


$$
z=\mathbf{w}^{T}\mathbf{x}  
$$
that maximizes separation among group means relative to within-group variation.

The resulting LEfSe LDA score is commonly reported on a logarithmic scale and is used to rank candidate biomarkers.

A larger absolute LDA score indicates a stronger discriminatory contribution under the LEfSe model.

The LDA threshold is therefore an **effect-size filter**, not a *P-value* threshold.

For example:


$$
LDA \geq 2  
$$
retains features whose discriminative effect reaches the selected minimum.

#### Why LEfSe is useful for multi-group analysis

Many differential-analysis methods are naturally framed around pairwise comparisons.

LEfSe can instead analyze several classes simultaneously.

For example, with four groups:


$$
A,\ B,\ C,\ D  
$$
LEfSe can identify features preferentially associated with each class without requiring users to manually combine six independent pairwise comparisons.

This is useful for:

- multiple disease states;
- several treatment groups;
- multiple habitats;
- different body sites;
- several developmental stages;
- multiple varieties or genotypes;
- different ecological environments.

The identified feature is associated with a class relative to the overall multi-group structure rather than being defined solely by one pairwise comparison.

However, if users need exact pairwise effect estimates between every group, dedicated pairwise differential-analysis methods may still be preferable.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to identify candidate biomarkers or discriminatory features among predefined sample groups.

Typical applications include:

- identifying microbial taxa enriched in disease and healthy groups;
- detecting microbiome biomarkers across multiple treatments;
- comparing microbial communities among several habitats;
- identifying differential ASVs or OTUs;
- detecting differential microbial pathways;
- screening metagenomic functional biomarkers;
- identifying genes with group-specific expression patterns;
- screening proteins or metabolites associated with multiple phenotypes;
- ranking class-associated features by effect size.

The input abundance matrix should contain:

- biological features;
- samples;
- quantitative abundance or expression measurements;
- group information;
- optional subclass information;
- optional hierarchical taxonomic annotation.

Accepted input format:

- **TXT/TSV** — Tab-delimited feature-abundance matrix or previously generated LEfSe result table.


System demonstration files:

**Demo 1: LEfSe analysis based on an OTU-abundance table**

[Download `system_file/lefse/LEfSe2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/lefse/LEfSe2.txt)

**Demo 2: Re-plot a previously generated LEfSe result**

[Download `system_file/lefse/LEfSe_res.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/lefse/LEfSe_res.txt)

The main outputs include:

- class-comparison statistics;
- subclass-consistency results when applicable;
- LDA effect-size scores;
- class-associated biomarker tables;
- LDA score bar plots;
- taxonomic cladograms;
- feature-abundance plots;
- processed LEfSe result tables;
- manually adjustable re-plot results.

#### Key biological and analytical parameters

- **Group feature row** — Specify the row containing the primary biological class information. The class is the main grouping variable used for biomarker discovery.
    
    Typical examples include:    
    - healthy versus disease;
    - treatment groups;
    - tissue types;
    - habitats;
    - developmental stages;
    - genotypes;
    - environmental conditions.
    
    Default: `1`. For a multi-group dataset, this row may contain more than two class levels.
    
- **Per-sample normalization abundance** — Specify the total abundance to which each sample is normalized before LEfSe analysis.
    
    Default: 1,000,000.

Conceptually, for feature $i$ in sample $j$:
 
$$
x'_{ij} = 
\frac{x_{ij}}  
{\sum_i x_{ij}}  
\times N  
$$
where $N$ is the selected normalization abundance.

This places samples on a comparable total-abundance scale.

For relative-abundance data that have already been normalized appropriately, users should avoid unnecessary repeated normalization.

- **Sub-group feature row** — Specify the optional subclass variable. The subclass represents a secondary grouping factor used to test whether the class-associated difference is consistent across subgroups.
    
    Examples include:
    
    - sex within disease groups;
    - sampling site within treatment groups;
    - batch within phenotype groups;
    - population within disease categories.
    
    If no meaningful subclass structure exists, this parameter can be left unspecified.
    
- **P-value threshold for class comparison** — Set the significance threshold for the Kruskal–Wallis test across primary classes. Default: $P < 0.05$ . Features not passing this threshold are excluded from subsequent biomarker ranking.

- **P-value threshold for sub-class comparison** — Set the significance threshold for the Wilcoxon subclass consistency test. Default: $P < 0.05$. This parameter is relevant only when subclass information is provided.

- **LDA threshold** — Set the minimum LDA effect-size score required for a feature to be reported as a candidate biomarker. Default: $LDA \geq 2$. Increasing the threshold produces a smaller set of stronger discriminatory features. Common choices may include: $2,\ 3,\ 4$ depending on the required stringency and dataset. The LDA score should be interpreted as an effect-size ranking rather than a direct measure of fold change.

- **The last taxonomy level to be shown** — Specify the deepest taxonomic rank displayed in taxonomic visualization. Available choices include:
    
    - `Phylum`
    - `Class`
    - `Order`
    - `Family`
    - `Genus`
    - `Species`
    
    Default: `Family`.
    
    This parameter primarily affects taxonomy-based visualization such as cladograms.
    
    A deeper level provides more detailed information but may increase figure complexity and label crowding.
    
- **Generate bar-plots for all features (slow)** — Determine whether individual abundance plots are generated for all candidate biomarkers. Default: `False`. When enabled, the workflow produces additional feature-level abundance visualizations across groups. This may substantially increase computation time and output size when many biomarkers are detected.
    
- **Manual color vector** — Specify colors assigned to biological classes in the LEfSe figures. The color order should match the group-level order so that the same biological group is represented consistently across all outputs.
    

#### Two analysis modes

##### Mode 1: Complete LEfSe analysis from an abundance table

Use this mode when starting from microbial, gene, protein, metabolite, or other feature-abundance data.

The workflow performs:

1. data parsing;
2. sample normalization;
3. class-level Kruskal–Wallis testing;
4. optional subclass-level Wilcoxon testing;
5. LDA effect-size estimation;
6. biomarker filtering;
7. visualization.

This mode produces both statistical results and figures.

##### Mode 2: Re-plot existing LEfSe results

Use this mode when statistical analysis has already been completed.

Users can manually edit the result table before uploading it.

Possible modifications include:

- retaining only selected biomarkers;
- removing redundant taxa;
- changing feature labels;
- correcting taxonomy names;
- reordering features;
- selecting a subset of significant biomarkers;
- manually adjusting class assignments.

The workflow then regenerates the corresponding figures without repeating the original statistical test.

This mode is useful when the full LEfSe result contains too many features for clear publication-quality visualization.

Users should clearly distinguish manually filtered plots from the complete statistical output.

#### Complete analysis workflow

1. **Read the abundance matrix or LEfSe result table**  
    Determine whether the input represents raw feature abundance for complete analysis or an existing LEfSe result for re-plotting.
    
2. **Validate sample and feature structure**  
    Confirm that feature identifiers, sample names, group labels, and optional subclass labels are correctly formatted.
    
3. **Identify the primary class**  
    Read the selected group-information row and assign samples to biological classes.
    
4. **Identify the optional subclass**  
    When supplied, assign samples to secondary subgroup levels.
    
5. **Normalize sample abundance**  
    Scale each sample to the selected total abundance when required.
    
6. **Filter invalid or unsuitable features**  
    Remove features with insufficient information or invalid measurements according to the workflow implementation.
    
7. **Perform the Kruskal–Wallis test**  
    Test each feature for differences across the primary biological classes.
    
8. **Apply the class-level P-value threshold**  
    Retain candidate features passing the selected significance threshold.
    
9. **Perform subclass consistency testing**  
    When subclass information is available, apply Wilcoxon tests to evaluate whether the class-associated pattern is consistent across subclasses.
    
10. **Apply the subclass P-value threshold**  
    Remove features failing the selected consistency criterion.
    
11. **Perform LDA effect-size analysis**  
    Estimate the discriminative effect of each retained feature.
    
12. **Apply the LDA threshold**  
    Retain biomarkers whose LDA score reaches the selected minimum.
    
13. **Assign biomarkers to classes**  
    Determine which biological group is characterized by higher abundance or discriminatory contribution for each retained feature.
    
14. **Generate the LDA score plot**  
    Display biomarkers ranked by LDA effect size and colored according to their associated class.
    
15. **Generate the taxonomic cladogram when applicable**  
    Map differential taxa onto their hierarchical taxonomic relationships and display class-associated branches.
    
16. **Generate feature-level abundance plots when requested**  
    Show the distribution of individual biomarkers across groups.
    
17. **Support manual result re-plotting**  
    When a precomputed LEfSe result is supplied, bypass statistical testing and directly reconstruct the selected visualizations.
    
18. **Export complete results**  
    Save biomarker tables, LDA scores, group assignments, plots, processed data, and reproducible analysis parameters.
    

#### Interpretation of LEfSe outputs

##### LDA score bar plot

The LDA bar plot ranks biomarkers according to their estimated discriminatory effect size.

Each bar usually represents one feature.

- bar length represents LDA score;
- color represents the biological class associated with the feature;
- feature names indicate the corresponding taxon, gene, pathway, or molecular feature.

A larger LDA score indicates stronger discrimination under the LEfSe model.

It should not be interpreted as fold change.

##### Taxonomic cladogram

For taxonomic microbiome data, LEfSe can display differential taxa on a hierarchical cladogram.

The hierarchy may represent:


$$
\text{Phylum}  
\rightarrow  
\text{Class}  
\rightarrow  
\text{Order}  
\rightarrow  
\text{Family}  
\rightarrow  
\text{Genus}  
\rightarrow  
\text{Species}  
$$
Nodes or branches associated with different biological groups are assigned corresponding colors.

This visualization can reveal whether differential signals cluster within particular taxonomic lineages.

However, parent and child taxa are statistically dependent because their abundances are hierarchically related.

##### Per-feature abundance plots

Individual biomarker plots show how each selected feature is distributed across biological groups.

These plots are useful for checking whether an apparently strong biomarker is:

- consistently different across samples;
- driven by a few extreme observations;
- present in most samples;
- highly sparse;
- heterogeneous within groups.

#### Application to microbiome data

LEfSe is especially common in microbiome analysis because it simultaneously supports:

- high-dimensional feature tables;
- non-normal abundance distributions;
- multiple sample groups;
- effect-size ranking;
- hierarchical taxonomy visualization.

Typical inputs include:

- phylum abundance;
- genus abundance;
- species abundance;
- ASV abundance;
- OTU abundance;
- metagenomic pathway abundance.

For microbiome data, users should consider the compositional nature of relative-abundance measurements.

Because all relative abundances within a sample sum to a constant, an apparent increase in one feature may cause apparent decreases in others even when their absolute abundance has not changed.

LEfSe does not inherently solve this compositional-data problem.

Important biomarkers may therefore be confirmed using:

- absolute abundance measurements;
- alternative differential-abundance methods;
- independent cohorts;
- quantitative PCR;
- targeted validation.

#### Application to transcriptomics and other omics

LEfSe can also be applied to appropriately normalized non-microbial feature matrices.

For example:

- genes as features;
- samples as observations;
- gene-expression levels as quantitative measurements.

In a multi-group transcriptomic study, LEfSe can identify genes preferentially associated with specific biological groups.

Similarly, protein or metabolite abundance can be analyzed when the measurements are suitable for rank-based group comparison.

However, for transcriptomics, proteomics, and metabolomics, dedicated differential-analysis frameworks such as limma, DESeq2, edgeR, mixed models, or other assay-specific approaches may provide more appropriate variance modeling and experimental-design control.

LEfSe is particularly useful when the analytical objective is **multi-group feature screening and biomarker ranking**, rather than detailed assay-specific differential modeling.

#### Important statistical considerations

##### LEfSe is primarily a screening and biomarker-discovery method

The workflow identifies candidate class-discriminating features.

It should not be interpreted as providing proof of biological mechanism.

##### Multiple testing requires attention

Large microbiome and omics matrices may contain hundreds or thousands of features.

Classical LEfSe workflows commonly use nominal P-value thresholds during the Kruskal–Wallis and Wilcoxon screening stages.

Users should therefore be aware of the increased false-positive risk when many features are tested.

Independent validation, FDR-controlled complementary analyses, or more stringent thresholds may be appropriate.

##### LDA score is not statistical significance

A large LDA score indicates strong discriminatory effect after the statistical screening steps.

It does not replace the P value and should not be interpreted as a probability of significance.

##### Multi-group differences do not specify every pairwise relationship

A feature that differs significantly among three or more groups does not necessarily differ significantly between every pair of groups.

Feature-level abundance plots or additional pairwise tests may be required for detailed interpretation.

##### Taxonomic redundancy can inflate result complexity

A single biological signal may appear simultaneously at several taxonomic levels.

For example:

- Family X;
- Genus Y;
- Species Z;

may all represent the same underlying abundance change.

Manual re-plotting or taxonomy-level filtering can improve figure readability.

#### Interpretation notes

A LEfSe biomarker is a feature whose abundance distribution differs among the specified biological classes and whose LDA effect size reaches the selected threshold.

The interpretation depends strongly on:

- sample size;
- group balance;
- sequencing depth;
- normalization;
- taxonomic resolution;
- feature prevalence;
- zero abundance;
- outliers;
- subclass definition;
- P-value thresholds;
- LDA threshold.

A feature with a high LDA score but strong within-group heterogeneity should be interpreted cautiously.

Features with very low prevalence may appear strongly discriminatory simply because they occur in a few samples of one group.

For microbiome data, relative abundance does not directly represent absolute microbial load.

For hierarchical taxonomic data, differential parent and child taxa may represent the same underlying signal.

Subclass information should only be used when it reflects a biologically meaningful nested structure. Arbitrary subclass definitions can unnecessarily reduce statistical power.

When re-plotting manually edited LEfSe results, the resulting figure reflects the selected subset of features rather than the complete statistical result. This should be stated when figures are used in publications.

For robust biomarker discovery, LEfSe results can be integrated with:

- prevalence filtering;
- abundance filtering;
- FDR-controlled differential analysis;
- multivariable modeling;
- compositional-data methods;
- external validation;
- experimental confirmation.

#### Required R packages and versions

Python Scripts from <https://github.com/Tong-Chen/lefse>.

#### Original peer-reviewed paper(s)

- [Segata et al. (2011), Metagenomic biomarker discovery and explanation](https://doi.org/10.1186/gb-2011-12-6-r60)



### FAPROTAX

#### Official access link

<https://www.bic.ac.cn/ImageGP/index.php/Home/Index/FAPROTAX.html>

#### Core function description

FAPROTAX is an ImageGP workflow for predicting putative ecological and metabolic functions of prokaryotic communities from taxonomic composition.

FAPROTAX maps bacterial and archaeal taxa to experimentally established or literature-supported metabolic, physiological, and ecologically relevant functions. The method uses a curated taxon-to-function database rather than directly analyzing genes, proteins, pathways, or metabolic reactions.

Typical functional categories include processes related to:

- carbon cycling;
- nitrogen cycling;
- sulfur cycling;
- methane metabolism;
- fermentation;
- respiration;
- phototrophy;
- chemoheterotrophy;
- methylotrophy;
- methanogenesis;
- nitrification;
- denitrification;
- nitrogen fixation;
- sulfate respiration;
- hydrocarbon degradation;
- animal or plant association;
- pathogenicity-related ecological groups;
- other environmentally relevant microbial functions.

The workflow is commonly applied to:

- 16S rRNA amplicon sequencing data;
- OTU abundance tables;
- ASV abundance tables;
- taxonomic profiles from metagenomic data;
- bacterial and archaeal community-composition studies.

The core biological question is:

> Given the observed taxonomic composition of a microbial community, which ecological or metabolic functions are consistent with the known functional characteristics of those taxa?

For example, if an OTU is taxonomically assigned to a microbial lineage known to perform nitrification, FAPROTAX can associate that OTU with a nitrification-related functional group. The abundance of all taxa assigned to the same function can then be aggregated to estimate the relative representation of that functional group across samples.

FAPROTAX therefore converts a taxonomic abundance matrix into a putative functional-profile matrix.

Conceptually:


$$
\text{Taxonomic abundance}  
\rightarrow  
\text{Taxon-to-function mapping}  
\rightarrow  
\text{Functional-group abundance}  
$$
The workflow can be used to compare potential ecological functions among:

- environments;
- treatments;
- host groups;
- habitats;
- disease states;
- sampling sites;
- time points;
- experimental conditions.

FAPROTAX is especially useful when only taxonomic profiles are available and users want a rapid ecological interpretation of microbial community composition.

However, FAPROTAX inference is taxon-based. It assumes that a taxon has the ecological or metabolic functions documented for that taxonomic lineage. It does not confirm that the corresponding functional genes are present in the analyzed sample, that those genes are expressed, or that the metabolic process is active.

The results should therefore be described as:

- predicted functions;
- putative functions;
- taxonomically inferred functions;
- ecological functional groups;

rather than directly measured metabolic activities.

#### Statistical model or algorithmic principle

FAPROTAX applies a curated rule-based mapping between prokaryotic taxonomy and known ecological or metabolic functions.

Let the microbial community contain taxa:


$$
T_1,T_2,\ldots,T_m  
$$
and let the FAPROTAX database define functional groups:


$$
F_1,F_2,\ldots,F_k  
$$
A mapping matrix can be represented conceptually as:

 
$$
M_{ij} = 
\begin{cases}  
1, & \text{if taxon } T_i \text{ is associated with function } F_j \\  
0, & \text{otherwise}  
\end{cases}  
$$
If the abundance of taxon $T_i$ in sample $s$ is:


$$
A_{is}  
$$
then the abundance assigned to function $F_j$ can be calculated by aggregating the abundances of taxa mapped to that function:
 
$$
P_{js} = 
\sum_{i=1}^{m} A_{is}M_{ij}  
$$
where:

- $A_{is}$ is the abundance of taxon $i$ in sample $s$;
- $M_{ij}$ indicates whether taxon $i$ is assigned to functional group $j$;
- $P_{js}$ is the predicted abundance of functional group $j$ in sample $s$.

A single taxon may be associated with multiple functions. Therefore, one OTU or ASV may contribute to several functional categories.

For example, a microbial taxon may simultaneously be assigned to:

- chemoheterotrophy;
- aerobic chemoheterotrophy;
- nitrate reduction.

These categories are not necessarily mutually exclusive.

Likewise, not every taxon has a corresponding FAPROTAX annotation. Taxa lacking curated ecological information remain unassigned and do not contribute to predicted functional categories.

The workflow is therefore a deterministic annotation and aggregation procedure rather than a statistical inference model.

It does not directly perform:

- gene prediction;
- pathway reconstruction;
- metabolic-network modeling;
- differential-abundance testing;
- metagenomic functional annotation;
- transcriptomic activity analysis;
- metabolic flux estimation.

Any statistical comparison among the resulting functional profiles should be performed separately.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this workflow when the biological objective is to infer potential microbial ecological or metabolic functions from prokaryotic taxonomic composition.

Typical applications include:

- predicting functional profiles from 16S rRNA data;
- interpreting bacterial and archaeal community structure;
- comparing ecological functions among environments;
- identifying nitrogen-cycle-related microbial groups;
- estimating carbon-cycle functional groups;
- examining sulfur- and methane-metabolism-associated taxa;
- comparing putative functional profiles across treatments;
- connecting microbial community composition with ecosystem processes;
- screening taxonomic profiles for known ecological guilds.

The workflow typically requires two related inputs:

1. a microbial abundance table;
2. a taxonomy annotation table corresponding to the microbial features.

The abundance table may contain:

- OTUs;
- ASVs;
- microbial species;
- other taxonomically annotated prokaryotic features.

The taxonomy table should provide taxonomic assignments for the same feature identifiers.

Accepted input format:

- **TXT/TSV** — Tab-delimited microbial abundance and taxonomy annotation tables.

System demonstration files:

**Demo 1: OTU abundance table and taxonomy annotation table for taxon-to-function assignment**

[Download `system_file/FAPROTAX/otutab_rare.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/FAPROTAX/otutab_rare.txt)

[Download `system_file/FAPROTAX/taxonomy2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/FAPROTAX/taxonomy2.txt)

The main outputs include:

- taxon-to-function assignments;
- predicted ecological functional groups;
- functional-group abundance tables across samples;
- lists of taxa contributing to individual functions;
- unmapped or unassigned taxa;
- summaries suitable for downstream ecological comparison;
- reproducible analysis output.

#### Key biological and analytical parameter

- **Taxonomy annotation table** — Provide the taxonomy annotation corresponding to the OTUs, ASVs, or other microbial features in the abundance table.
    
    The taxonomy identifiers should correspond exactly to the feature IDs in the abundance matrix.
    
    Typical taxonomic ranks include:
    
    - Kingdom or Domain;
    - Phylum;
    - Class;
    - Order;
    - Family;
    - Genus;
    - Species.
    
    Higher taxonomic resolution generally provides more specific functional mapping when the corresponding lineage is represented in the FAPROTAX database.
    
    However, assigning a function at species or genus level does not guarantee that every strain within that lineage possesses the same functional capability.
    

#### Complete analysis workflow

1. **Read the microbial abundance table**  
    Import the OTU, ASV, species, or other taxonomic abundance matrix.
    
2. **Read the taxonomy annotation table**  
    Import taxonomic assignments corresponding to the microbial feature identifiers.
    
3. **Match abundance features with taxonomy records**  
    Ensure that feature identifiers are consistent between the abundance and taxonomy tables.
    
4. **Validate taxonomy formatting**  
    Check that taxonomy strings contain recognizable and consistently formatted taxonomic ranks.
    
5. **Map taxa to the FAPROTAX database**  
    Compare each taxonomic lineage against curated FAPROTAX taxon-to-function rules.
    
6. **Assign one or more functional groups**  
    Associate each successfully matched taxon with all relevant ecological or metabolic categories.
    
7. **Identify unassigned taxa**  
    Record microbial features that cannot be mapped to any curated functional category.
    
8. **Aggregate abundances by function**  
    Sum the abundances of all taxa assigned to the same functional group within each sample.
    
9. **Generate the functional abundance matrix**  
    Construct a function-by-sample table suitable for downstream analysis.
    
10. **Export taxon-to-function relationships**  
    Save the mapping between microbial taxa and predicted functions for traceability.
    
11. **Export unassigned records**  
    Report taxa that were not mapped to FAPROTAX functions when supported.
    
12. **Export reproducible results**  
    Save the functional abundance table, mapping information, and analysis parameters.
    

#### Common biological applications

##### Carbon cycling

FAPROTAX can identify taxonomic groups associated with processes such as:

- chemoheterotrophy;
- aerobic chemoheterotrophy;
- fermentation;
- methylotrophy;
- methanogenesis;
- methane oxidation;
- hydrocarbon degradation.

These categories can help interpret how microbial community composition may relate to carbon transformation.

##### Nitrogen cycling

Potential nitrogen-cycle-related functions may include:

- nitrogen fixation;
- nitrification;
- aerobic ammonia oxidation;
- nitrite oxidation;
- nitrate reduction;
- denitrification;
- nitrate respiration;
- nitrite respiration.

These predictions are frequently used in soil, aquatic, wastewater, rhizosphere, and environmental microbiome studies.

##### Sulfur cycling

FAPROTAX may identify taxa associated with:

- sulfate respiration;
- sulfur respiration;
- sulfite respiration;
- sulfur oxidation;
- dark sulfur oxidation.

These categories can support ecological interpretation of sulfur-transforming microbial communities.

##### Host-associated ecology

The database also includes ecological categories associated with host relationships, such as selected:

- animal-associated groups;
- plant-associated groups;
- human-associated groups;
- potentially pathogenic ecological categories.

Such assignments indicate known ecological associations of the mapped taxa and should not be interpreted as direct evidence of pathogenicity in the analyzed sample.

#### Relationship to other microbial functional-prediction approaches

FAPROTAX differs fundamentally from gene-content-based functional prediction.

**FAPROTAX**

Uses:


$$
\text{Taxonomy}  
\rightarrow  
\text{Known ecological function}  
$$
Its strength is ecological interpretation based on experimentally characterized microbial lineages.

**Metagenomic functional annotation**

Uses observed genes or proteins:


$$
\text{Sequence}  
\rightarrow  
\text{Gene}  
\rightarrow  
\text{Function or pathway}  
$$
This provides more direct evidence of genetic functional potential.

**Metatranscriptomics**

Uses expressed RNA:


$$
\text{Transcripts}  
\rightarrow  
\text{Expressed functions}  
$$
This provides information about potential functional activity at the transcriptional level.

**Metaproteomics**

Uses detected proteins and provides evidence closer to active molecular function.

**Metabolomics or flux measurements**

Provide more direct evidence of biochemical products or metabolic activity.

FAPROTAX should therefore be considered complementary to, rather than a replacement for, metagenomic, transcriptomic, proteomic, or metabolomic functional analysis.

#### Interpretation notes

FAPROTAX predicts ecological functions from taxonomy rather than from directly measured functional genes.

A taxon-to-function assignment indicates that members of the corresponding taxonomic lineage have been reported to perform that function. It does not guarantee that the exact organism or strain present in the sample has the same metabolic capability.

Functional traits can vary substantially among strains within the same species or genus because of:

- gene loss;
- horizontal gene transfer;
- accessory genomes;
- strain-specific metabolic pathways;
- environmental regulation.

Therefore:


$$
\text{taxonomic identity}  
\neq  
\text{confirmed functional activity}  
$$
The abundance of a predicted functional group also does not equal metabolic flux.

For example, a high predicted abundance of denitrifying organisms does not demonstrate a high denitrification rate.

Actual activity depends on:

- gene content;
- gene expression;
- protein abundance;
- substrate availability;
- oxygen concentration;
- environmental conditions;
- interactions with other organisms.

A taxon may map to multiple FAPROTAX functions. Functional categories should therefore not automatically be treated as mutually exclusive components whose abundances sum to 100%.

Coverage is another important limitation. Only taxa represented by curated FAPROTAX knowledge can be assigned. A large proportion of unclassified or poorly characterized microbial taxa may result in low functional prediction coverage.

Taxonomic resolution strongly influences mapping quality. Poorly resolved taxonomy may produce fewer or less specific functional annotations.

Users should therefore examine:

- the proportion of OTUs or ASVs successfully mapped;
- the proportion of total community abundance represented by mapped taxa;
- taxonomic resolution;
- unclassified taxa;
- which taxa contribute to each predicted function.

For relative-abundance data, the resulting functional profiles remain compositional. An apparent increase in one functional group may partly reflect decreases in other community members rather than an increase in absolute functional abundance.

Statistical differences among FAPROTAX functional categories should be evaluated using an appropriate downstream differential-analysis method rather than inferred from raw abundance differences alone.

FAPROTAX results are best interpreted as hypotheses about the ecological functional potential of the observed microbial community.


#### Required R packages and versions

No external R packages were detected in the associated local scripts. Base R or non-R executables may still be used by the workflow.

#### Original peer-reviewed paper(s)

- [Louca et al. (2016), High taxonomic variability despite stable functional structure across microbial communities](https://doi.org/10.1126/science.aad4501)



### BugBase

#### Official access link

[https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'Mzg='](https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'Mzg=')

#### Core function description

BugBase is an ImageGP tool for predicting high-level microbial community phenotypes from microbiome abundance profiles.

Rather than directly reconstructing metabolic pathways from genes alone, BugBase estimates what proportion of a microbial community is composed of organisms predicted to possess particular biologically interpretable phenotypes.

Typical BugBase phenotypes include:

- Gram positive;
- Gram negative;
- aerobic;
- anaerobic;
- facultatively anaerobic;
- biofilm forming;
- pathogenic potential;
- mobile-element containing;
- oxidative-stress tolerant.

These phenotypes provide a higher-level description of microbial community structure than taxonomic abundance alone.

For example, two microbiome samples may contain different bacterial taxa but still have similar predicted proportions of anaerobic organisms. Conversely, communities with apparently similar overall taxonomic diversity may differ substantially in their predicted biofilm-forming or oxidative-stress-tolerant fractions.

BugBase therefore helps answer questions such as:

- What proportion of a microbiome is predicted to be Gram positive?
- Are anaerobic microorganisms more abundant in one treatment group than another?
- Which samples contain a higher predicted proportion of biofilm-forming organisms?
- Does pathogenic potential differ among biological conditions?
- Which microbial taxa contribute most strongly to a predicted phenotype?
- Is a microbial phenotype correlated with a continuous environmental or clinical variable?

BugBase is mainly designed for microbiome data derived from:

- 16S rRNA marker-gene sequencing;
- OTU-based microbial community profiles;
- shotgun metagenomic data processed against compatible reference resources.

For marker-gene data, BugBase links microbial community members to reference genomic and phenotype information and estimates organism-level trait coverage. For shotgun metagenomic data, compatible reference assignments can similarly be used to estimate phenotype composition.

Conceptually:


$$
\text{Microbial abundance}  
\rightarrow  
\text{Reference organism/trait information}  
\rightarrow  
\text{Phenotype coverage}  
\rightarrow  
\text{Community phenotype abundance}  
$$
The output is a sample-by-phenotype profile describing the predicted fraction of the microbial community associated with each trait.

BugBase can then compare predicted phenotype proportions among predefined groups or evaluate associations with continuous variables.

The method is useful for generating biologically interpretable hypotheses from microbiome composition, but the resulting phenotypes are computational predictions rather than direct measurements of microbial physiology.

For example:

- predicted pathogenic potential does not demonstrate active infection;
- predicted biofilm formation does not demonstrate that a biofilm is present;
- predicted oxidative-stress tolerance does not prove that oxidative-stress genes are expressed;
- predicted anaerobic potential does not directly measure environmental oxygen concentration.

The results should therefore be described as **predicted microbiome phenotypes** or **inferred organism-level traits**.

#### Statistical model or algorithmic principle

BugBase predicts microbiome phenotypes by combining microbial abundance with reference-derived organism-level trait information.

Suppose sample $s$ contains microbial taxa or OTUs:


$$
T_1,T_2,\ldots,T_m  
$$
with abundances:


$$
A_{1s},A_{2s},\ldots,A_{ms}  
$$
For phenotype $P$, each microbial taxon has an estimated phenotype coverage or probability:


$$
C_{iP}  
$$
representing the degree to which taxon $T_i$ is predicted to possess phenotype $P$.

BugBase applies a phenotype-specific threshold to convert coverage information into a predicted phenotype assignment.

Conceptually:


$$
I_{iP}
\begin{cases}  
1, & C_{iP} \geq \tau_P \\  
0, & C_{iP} < \tau_P  
\end{cases}  
$$
where $\tau_P$ is the selected threshold for phenotype $P$.

The predicted abundance of phenotype $P$ in sample $s$ can then be represented conceptually as:
 
$$
B_{Ps} =
\frac{  
\sum_i A_{is}I_{iP}  
}{  
\sum_i A_{is}  
}  
$$
where $B_{Ps}$ is the estimated proportion of the community predicted to possess the phenotype.

A distinctive feature of BugBase is that phenotype thresholds can be selected using the observed dataset rather than requiring one universal threshold for every phenotype.

The tool evaluates phenotype predictions across candidate coverage thresholds from 0 to 1 and selects a threshold that maximizes variation across microbiome samples.

This data-driven thresholding is intended to distinguish organisms likely to possess a phenotype from those with weak or incomplete genomic evidence.

Different phenotypes may therefore use different optimal coverage thresholds.

The predicted community phenotype abundance depends on:

- microbial abundance;
- reference-genome assignments;
- phenotype definitions;
- phenotype coverage;
- selected phenotype threshold.

#### 16S copy-number normalization

For compatible 16S rRNA OTU data, BugBase normalizes microbial abundance according to predicted or reference 16S rRNA gene copy number before phenotype estimation.

Conceptually, if taxon $i$ has observed read abundance $R_i$ and estimated 16S copy number $c_i$, a copy-number-adjusted abundance is proportional to:


$$
A_i  
\propto  
\frac{R_i}{c_i}  
$$
This attempts to reduce the bias caused by organisms containing different numbers of 16S rRNA gene copies.

Shotgun metagenomic data are handled differently and do not require the same 16S copy-number normalization step.

#### Phenotype threshold optimization

For each phenotype, BugBase evaluates candidate trait-coverage thresholds.

Conceptually:


$$
\tau \in [0,1]  
$$
For every candidate threshold $\tau$, the proportion of each sample predicted to possess the phenotype is calculated.

The tool then evaluates how much the resulting phenotype abundance varies among samples.

The default BugBase strategy selects a phenotype-specific threshold that maximizes variance across samples.

This means that the threshold is not a biological probability cutoff such as a clinical diagnostic threshold. It is an algorithmic threshold used to optimize discrimination of phenotype composition across the supplied microbiomes.

BugBase can also use a common manually specified threshold when requested.

#### Default microbial phenotypes

##### Gram staining

BugBase predicts the proportion of microorganisms classified as:

- Gram positive;
- Gram negative.

These predictions summarize organism-level cell-envelope phenotype.

They do not replace direct Gram staining or microscopic examination.

##### Oxygen tolerance

BugBase distinguishes microbial oxygen-utilization phenotypes such as:

- aerobic;
- anaerobic;
- facultatively anaerobic.

These predictions can be useful for comparing microbial communities across:

- gut environments;
- oral sites;
- soils;
- aquatic environments;
- oxygen gradients;
- disease-associated niches.

The prediction describes the inferred physiological capability of organisms rather than the measured oxygen state of the sample.

##### Biofilm formation

BugBase estimates the proportion of organisms predicted to possess genomic characteristics associated with biofilm formation.

This phenotype may provide insight into community colonization or surface-associated lifestyles.

However:


$$
\text{biofilm-forming potential}  
\neq  
\text{observed biofilm formation}  
$$
Actual biofilm formation depends on gene regulation, environmental conditions, microbial interactions, and substrate availability.

##### Pathogenic potential

BugBase estimates the fraction of the community composed of organisms predicted to possess pathogenicity-associated genomic characteristics.

This should be interpreted particularly cautiously.

A microorganism predicted to have pathogenic potential may be:

- a commensal;
- an opportunistic pathogen;
- harmless under the sampled conditions;
- a strain lacking active virulence expression.

Therefore:


$$
\text{predicted pathogenic potential}  
\neq  
\text{clinical pathogenicity}  
$$
The output should not be interpreted as direct evidence of infection or disease causality.

##### Mobile-element content

BugBase can estimate the abundance of organisms predicted to contain mobile genetic elements.

This phenotype may reflect potential for:

- horizontal gene transfer;
- genomic plasticity;
- acquisition of adaptive genes;
- movement of resistance or virulence-associated elements.

Mobile-element content can vary substantially among strains and populations, so this prediction should be interpreted cautiously.

##### Oxidative-stress tolerance

BugBase predicts microorganisms with genomic evidence associated with tolerance to oxidative stress.

This phenotype can help characterize microbial communities exposed to different environmental or host-associated oxidative conditions.

It represents predicted genomic capability rather than measured oxidative-stress response.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to predict and compare high-level microbial phenotypes among microbiome samples.

Typical applications include:

- comparing Gram-positive and Gram-negative community fractions;
- comparing aerobic and anaerobic microbial proportions;
- identifying differences in biofilm-forming potential;
- comparing pathogenic potential among sample groups;
- examining oxidative-stress tolerance;
- comparing mobile-element-associated microbial fractions;
- associating microbial phenotypes with disease or treatment;
- examining phenotype changes across environmental gradients;
- identifying taxa contributing to specific phenotypes.

The workflow generally requires:

1. a compatible microbial abundance or OTU table;
2. optional sample metadata defining biological groups or continuous variables.

Accepted input format:

- **TXT/TSV** — Tab-delimited OTU abundance tables and sample metadata.


System demonstration files:

**Demo 1: Greengenes-based OTU abundance table and sample metadata**

[Download `system_file/Bugbase/otutab.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Bugbase/otutab.txt)

[Download `system_file/Bugbase/metadata.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Bugbase/metadata.txt)

The main outputs include:

- predicted phenotype abundance tables;
- phenotype coverage summaries;
- phenotype-specific threshold information;
- phenotype distributions across samples;
- phenotype comparisons among groups;
- taxa-contribution tables;
- taxa-contribution plots;
- optional statistical-comparison results;
- reproducible analysis output.

#### Key biological and analytical parameter

- **Group variable** — Select the sample metadata variable used to compare predicted microbiome phenotypes across biological conditions.
    
    Typical choices include:
    
    - treatment;
    - disease status;
    - tissue or body site;
    - environmental habitat;
    - sampling location;
    - host group;
    - experimental condition.
    
    For example, if the metadata contain:
    
    ```text
    Sample    Treatment
    S1        Control
    S2        Control
    S3        Drug
    S4        Drug
    ```
    
    selecting `Treatment` as the group variable allows BugBase phenotype proportions to be compared between `Control` and `Drug`.
    
    The group variable affects downstream statistical comparison and visualization but does not determine the original organism-level phenotype assignment.
    

#### Group comparison and continuous variables

BugBase can summarize phenotype abundance at the individual-sample level and then relate these values to sample metadata.

For categorical groups, phenotype abundance can be compared among treatment or biological classes.

For continuous metadata, such as:

- environmental pH;
- temperature;
- age;
- clinical score;
- nutrient concentration;

phenotype abundance can be evaluated as a continuous association rather than forcing the samples into artificial discrete classes.

The original BugBase framework supports rank-based comparisons for categorical phenotypes and correlation-based analysis for continuous metadata.

These tests operate on predicted phenotype abundance and should not be interpreted as direct experimental measurements of the underlying physiology.

#### Taxa contribution analysis

BugBase does not only report whether a phenotype differs among samples. It can also determine which microbial taxa contribute to that phenotype.

Conceptually, for phenotype $P$:

 
$$
\text{Phenotype abundance} = 
\sum_i  
\text{abundance of phenotype-positive taxon } i  
$$
A taxa-contribution plot decomposes the predicted phenotype abundance into its taxonomic contributors.

For example, if one group contains a higher predicted proportion of anaerobic organisms, the contribution plot can help determine whether this difference is driven primarily by:

- Bacteroides;
- Clostridia;
- Prevotella;
- another microbial lineage.

This makes BugBase particularly useful for connecting:


$$
\text{taxonomic changes}  
\rightarrow  
\text{predicted phenotype changes}  
$$
rather than reporting phenotype differences without identifying their microbial sources.

#### Complete analysis workflow

1. **Read the microbial abundance table**  
    Import the OTU or compatible microbial abundance matrix.
    
2. **Read sample metadata**  
    Import optional metadata containing sample group assignments or continuous variables.
    
3. **Match sample identifiers**  
    Ensure that samples in the microbial abundance table correspond exactly to those in the metadata.
    
4. **Validate microbial identifiers**  
    Check that OTU or reference identifiers are compatible with the BugBase reference framework.
    
5. **Normalize marker-gene abundance when required**  
    For compatible 16S data, adjust OTU abundance according to 16S rRNA gene copy number.
    
6. **Retrieve organism-level phenotype information**  
    Map microbial reference assignments to phenotype-related genomic or empirical information.
    
7. **Calculate phenotype coverage**  
    Estimate the extent to which each organism possesses genes or reference evidence associated with each phenotype.
    
8. **Evaluate candidate phenotype thresholds**  
    Examine coverage thresholds from 0 to 1.
    
9. **Select phenotype-specific thresholds**  
    Determine the threshold that provides the selected optimal variance or apply a manually defined threshold.
    
10. **Classify phenotype-positive organisms**  
    Determine which microbial features are predicted to possess each phenotype.
    
11. **Calculate phenotype abundance per sample**  
    Sum the abundance of phenotype-positive organisms and calculate their proportion of the microbial community.
    
12. **Generate sample-level phenotype profiles**  
    Construct a phenotype-by-sample abundance table.
    
13. **Compare phenotypes among groups**  
    When a categorical group variable is supplied, evaluate phenotype differences among biological conditions.
    
14. **Evaluate continuous associations when appropriate**  
    Relate phenotype abundance to continuous metadata using an appropriate association analysis.
    
15. **Calculate taxonomic contributions**  
    Determine which microbial taxa contribute to the abundance of each predicted phenotype.
    
16. **Generate phenotype plots**  
    Visualize phenotype proportions across samples or experimental groups.
    
17. **Generate taxa-contribution plots**  
    Display the microbial lineages driving individual phenotype predictions.
    
18. **Export complete results**  
    Save phenotype abundance tables, thresholds, statistical comparisons, contribution information, plots, and reproducible parameters.
    

#### Relationship to FAPROTAX

BugBase and FAPROTAX both infer biological properties from microbiome composition, but their primary objectives differ.

**BugBase**

Focuses primarily on high-level organismal phenotypes:


$$
\text{Microbial composition}  
\rightarrow  
\text{Organism-level phenotype}  
$$
Typical outputs include:

- Gram-positive proportion;
- anaerobic proportion;
- biofilm-forming proportion;
- pathogenic potential;
- oxidative-stress toleance.
    

**FAPROTAX**

Focuses primarily on ecological and metabolic functional groups:


$$
\text{Taxonomy}  
\rightarrow  
\text{Ecological/metabolic function}  
$$
Typical outputs include:

- nitrification;
- denitrification;
- methanogenesis;
- fermentation;
- sulfur oxidation;
- chemoheterotrophy.

Therefore, BugBase is especially suitable when the biological question concerns **microbial phenotypes**, whereas FAPROTAX is particularly useful when the question concerns **ecological or biogeochemical functions**.

They provide complementary rather than interchangeable interpretations.

#### Relationship to gene-based functional profiling

BugBase predictions differ from direct functional analysis of metagenomic genes.

A direct metagenomic workflow may follow:


$$
\text{Reads}  
\rightarrow  
\text{Genes}  
\rightarrow  
\text{KEGG/GO/pathways}  
$$
BugBase instead focuses on organism-level functional or phenotypic coverage:


$$
\text{Microbial organisms}  
\rightarrow  
\text{Predicted traits}  
\rightarrow  
\text{Community phenotype}  
$$
This organism-centered approach can produce intuitive phenotypes that are difficult to interpret from individual gene counts alone.

However, direct metagenomic sequencing provides stronger evidence for the actual genetic content of the sampled microbiome.

#### Interpretation notes

BugBase predicts microbial community phenotypes from reference genomic and trait information.

Its outputs should therefore be interpreted as **functional or phenotypic potential**, not direct physiological measurements.

A predicted trait may differ from the actual phenotype of the organism present in the sample because:

- strains within one taxon can differ genetically;
- horizontal gene transfer can alter functional content;
- genes can be gained or lost;
- reference genomes may not represent the sampled strain;
- gene presence does not imply gene expression;
- environmental conditions regulate phenotype expression.
    

Therefore:


$$
\text{predicted phenotype}  
\neq  
\text{measured phenotype}  
$$
The limitation is particularly relevant to traits that can vary rapidly among strains, such as mobile genetic element content.

##### Pathogenic potential requires cautious interpretation

A high predicted pathogenic-potential fraction does not mean that the sample contains a proportionally high number of active pathogens.

The phenotype reflects genomic characteristics associated with pathogenic capability.

Commensal or opportunistic microorganisms can possess virulence-associated genes without causing disease.

##### Trait categories are not necessarily independent

An organism can simultaneously be:

- Gram negative;
- anaerobic;
- biofilm forming;
- oxidative-stress tolerant;
- potentially pathogenic.

Phenotype percentages should therefore not be expected to sum to 100% across different trait categories.

##### Prediction quality depends on reference coverage

Taxa with weak or absent reference-genome representation may have less reliable phenotype assignments.

Users should consider:

- reference-database compatibility;
- proportion of microbial abundance covered;
- taxonomic or OTU assignment quality;
- sequencing platform;
- microbial community complexity.

##### Relative abundance remains compositional

BugBase commonly reports phenotype proportions derived from relative microbial abundance.

An apparent increase in one phenotype may therefore partly result from decreases in other community members.

Absolute microbial load is not inferred unless external quantitative measurements are available.

##### Statistical significance does not establish causality

A significant difference in predicted anaerobic or pathogenic-potential abundance between disease and healthy samples establishes an association with community composition, not a causal mechanism.

Further validation may include:

- shotgun metagenomics;
- targeted gene detection;
- metatranscriptomics;
- metaproteomics;
- quantitative PCR; 
- culture-based assays;
- biochemical or physiological experiments.

#### Required R packages and versions

No external R packages were detected in the associated local scripts. Base R or non-R executables may still be used by the workflow.

#### Original peer-reviewed paper(s)

- [Ward et al. (2017), BugBase predicts organism-level microbiome phenotypes](https://doi.org/10.1101/133462)



### PICRUST

#### Official access link

[https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'Mzk='](https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'Mzk=')

#### Core function description

PICRUSt (Phylogenetic Investigation of Communities by Reconstruction of Unobserved States) is an ImageGP tool for predicting the functional potential of microbial communities from 16S rRNA marker-gene abundance profiles.

PICRUSt provides a computational bridge between amplicon sequencing and shotgun metagenomic functional profiling.

Amplicon sequencing, such as 16S rRNA sequencing, primarily measures:


$$
\text{Which microbial taxa are present?}  
$$
Shotgun metagenomic sequencing can additionally measure:


$$
\text{Which genes and functional pathways are present?}  
$$
PICRUSt attempts to bridge these two levels by using the phylogenetic relationships between observed microorganisms and sequenced reference genomes to infer the gene-family content likely to be carried by each microbial taxon.

Conceptually:


$$
\text{16S amplicon OTU abundance}  
\rightarrow  
\text{phylogenetic genome-content prediction}  
\rightarrow  
\text{predicted gene-family abundance}  
\rightarrow  
\text{predicted functional profile}  
$$
The resulting profile is often described as a **predicted metagenome** or **virtual metagenome**.

The classical PICRUSt 1 workflow is designed around reference-based OTUs whose identifiers correspond to the Greengenes reference phylogeny. In the ImageGP implementation, a Greengenes 13.8-based closed-reference OTU abundance table can be used as the standard input. The Greengenes OTU identifiers provide the link between observed 16S rRNA community members and precomputed genome-content predictions.

PICRUSt can predict the abundance of several types of functional units, including:

- KEGG Orthologs (KOs);
- COG families;
- RFAM families.

The predicted gene-family abundance table can subsequently be summarized into higher-level biological functions or pathways.

This makes PICRUSt useful for investigating questions such as:

- Which microbial functions are predicted to differ among sample groups?
- Which KEGG Orthologs are potentially enriched in one microbial community?
- Which metabolic pathways may be affected by changes in microbial composition?
- Does a treatment-associated taxonomic shift correspond to a predicted change in microbial functional potential?
- Which functional categories may explain ecological or disease-associated microbiome differences?

PICRUSt is particularly useful when:

- large numbers of samples have been analyzed by 16S rRNA sequencing;
- shotgun metagenomic sequencing is unavailable;
- the objective is to generate hypotheses about microbial functional potential;
- the microbial community contains taxa reasonably represented by sequenced reference genomes.

However, PICRUSt does not directly measure microbial genes.

The inferred functional profile depends on:

- the OTUs detected by the marker-gene experiment;
- the phylogenetic relationship of those OTUs to sequenced reference genomes;
- predicted genome content;
- functional annotation of reference genes;
- primer and reference-database coverage.

The output should therefore be described as:

- predicted functional potential;
- inferred metagenomic content;
- predicted gene-family abundance;
- virtual metagenome;

rather than experimentally measured metagenomic function.

#### Statistical model or algorithmic principle

PICRUSt predicts microbial metagenome content through phylogenetic reconstruction of genome-associated traits.

For each reference microbial lineage, the copy number of a particular gene family can be treated as an evolutionary trait.

Suppose gene family $g$ has known copy numbers in sequenced reference organisms:


$$
C_{1g},C_{2g},\ldots,C_{ng}  
$$
These known values are mapped onto a reference phylogenetic tree.

PICRUSt uses phylogenetic ancestral-state reconstruction to estimate gene-family copy numbers for lineages lacking directly sequenced genomes.

For OTU $i$, let:


$$
\hat{C}_{ig}  
$$
represent the predicted copy number of gene family $g$ in the genome corresponding to that OTU.

The same phylogenetic framework is also used to estimate the expected 16S rRNA gene copy number:


$$
\hat{R}_i  
$$
for each OTU.

#### 16S rRNA copy-number normalization

Different microbial genomes contain different numbers of 16S rRNA gene copies.

Therefore, observed 16S sequencing read abundance is not directly proportional to organism abundance.

For example, an organism carrying six copies of the 16S rRNA gene may contribute more amplicon reads than an equally abundant organism carrying only one copy.

PICRUSt corrects this bias by normalizing OTU abundance according to the predicted 16S rRNA copy number.

If $A_{is}$ is the observed abundance of OTU $i$ in sample $s$, the normalized abundance can be represented conceptually as:


$$
A'_{is} = 
\frac{A_{is}}  
{\hat{R}_i}  
$$
where $\hat{R}_i$ is the predicted 16S copy number.

This step attempts to make the marker-gene abundance more representative of organism abundance.

#### Prediction of metagenomic gene-family abundance

For gene family $g$, the predicted contribution of OTU $i$ in sample $s$ is approximately:


$$
G_{igs} = 
A'_{is}  
\times  
\hat{C}_{ig}  
$$
where:

- $A'_{is}$ is the copy-number-normalized abundance of OTU $i$;
- $\hat{C}_{ig}$ is the predicted genomic copy number of gene family $g$.

The total predicted abundance of gene family $g$ in sample $s$ is then:


$$
G_{gs} = 
\sum_i  
A'_{is}\hat{C}_{ig}  
$$
Thus:


$$
\text{OTU abundance}  
\times  
\text{predicted genome content}  
\rightarrow  
\text{predicted metagenome}  
$$
The resulting table contains predicted gene-family abundances for each microbiome sample.

#### From predicted genes to pathways

Predicted gene families can subsequently be grouped according to functional annotation systems.

For example:


$$
\text{OTUs}  
\rightarrow  
\text{KOs}  
\rightarrow  
\text{KEGG pathways}  
$$
This provides an indirect way to investigate which microbial metabolic functions may change together with microbial taxonomic composition.

A predicted pathway difference should be interpreted as a difference in predicted genomic potential, not direct evidence that the pathway is transcriptionally or metabolically active.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this workflow when the biological objective is to infer potential microbial gene-family or pathway composition from 16S rRNA amplicon data.

Typical applications include:

- predicting microbial KEGG Ortholog profiles;
- predicting COG functional profiles;
- predicting RFAM family abundance;
- estimating virtual metagenomes from 16S data;
- comparing predicted microbial functions among treatments;
- identifying pathways potentially affected by microbiome changes;
- linking taxonomic shifts to predicted functional changes;
- screening candidate microbial functions for subsequent metagenomic validation.

The standard ImageGP input is a Greengenes reference-based OTU abundance table.

The OTU identifiers should correspond to the Greengenes reference OTUs used by the PICRUSt precomputed genome-content database.

A typical analysis therefore follows:


$$
\text{16S reads}  
\rightarrow  
\text{Greengenes closed-reference OTUs}  
\rightarrow  
\text{OTU abundance matrix}  
\rightarrow  
\text{PICRUSt}  
$$
Accepted input format:

- **TXT/TSV** — Tab-delimited Greengenes-based OTU abundance table.

System demonstration file:

**Demo 1: Greengenes 13.8-based OTU abundance table**

* Download [system_file/PICRUST/otutab.txt](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/PICRUST/otutab.txt)

The main outputs include:

- 16S copy-number-normalized OTU abundance;
- predicted gene-family abundance tables;
- KEGG Ortholog abundance;
- COG abundance;
- RFAM abundance;
- optional weighted NSTI values;
- functional profiles suitable for downstream statistical comparison;

#### Key biological and analytical parameters

- **Type of functional predictions** — Select the functional annotation system used for the predicted metagenome.
    
    Available choices include:
    
    - `KEGG Orthologs`;
    - `COG`;
    - `RFAM`.
    
    Default: `KEGG Orthologs` (`ko`).
    
    **KEGG Orthologs** provide predicted abundances of KEGG gene families and are commonly used as the basis for downstream metabolic pathway analysis.
    
    **COG** summarizes predicted functions according to Clusters of Orthologous Groups.
    
    **RFAM** represents predicted non-coding RNA families when supported by the PICRUSt reference predictions.
    
    The selected functional system changes the biological units in the output but does not alter the original OTU abundance table.
    
- **Output weighted NSTI** — Determine whether the weighted Nearest Sequenced Taxon Index is calculated and exported.
    
    Available choices:
    
    - `Yes`;
    - `No`.
    
    Default: `No`.
    
    Weighted NSTI is an important quality-control metric for PICRUSt predictions.
    

#### Weighted NSTI and prediction reliability

NSTI stands for **Nearest Sequenced Taxon Index**.

For an OTU, NSTI measures the phylogenetic distance between that OTU and the nearest organism with a sequenced reference genome.

For sample $s$, the weighted NSTI can be represented conceptually as:


$$
NSTI_s = 
\frac{  
\sum_i A_{is}d_i  
}{  
\sum_i A_{is}  
}  
$$
where:

- $A_{is}$ is the abundance of OTU $i$ in sample $s$;
- $d_i$ is the phylogenetic distance from OTU $i$ to its nearest sequenced reference genome.

Therefore:


$$
\text{lower NSTI}  
\Rightarrow  
\text{closer reference genomes}  
\Rightarrow  
\text{generally more reliable prediction}  
$$
whereas:


$$
\text{higher NSTI}  
\Rightarrow  
\text{more phylogenetically distant references}  
\Rightarrow  
\text{greater prediction uncertainty}  
$$
NSTI is abundance weighted, so abundant organisms contribute more strongly to the sample-level score than rare organisms.

The official PICRUSt documentation notes that prediction accuracy depends strongly on the availability of sequenced genomes related to the microorganisms present in the sample.

Therefore, weighted NSTI should be reported whenever possible.

#### Why Greengenes reference OTUs are important

Classical PICRUSt relies on precomputed gene-content predictions associated with OTUs on a reference phylogenetic tree.

The OTU identifier therefore acts as the key linking:


$$
\text{observed 16S OTU}  
$$
to:


$$
\text{predicted microbial genome}  
$$
and ultimately to:


$$
\text{predicted gene-family content}  
$$
Using arbitrary OTU identifiers that merely resemble Greengenes IDs is not appropriate.

For the standard workflow, OTUs should be generated by reference-based mapping against the compatible Greengenes reference.

Sequences that cannot be assigned to the reference OTUs cannot contribute to the standard precomputed PICRUSt prediction.

Therefore, users should also examine the fraction of amplicon reads successfully mapped to Greengenes reference OTUs.

Poor reference mapping can substantially reduce the biological coverage of the predicted metagenome.

#### Complete analysis workflow

1. **Generate the amplicon abundance profile**  
    Process 16S rRNA sequencing data and construct a microbial feature table.
    
2. **Perform Greengenes reference-based OTU assignment**  
    Assign sequences to compatible Greengenes reference OTUs, typically using a closed-reference strategy.
    
3. **Generate the OTU abundance matrix**  
    Construct a sample-by-OTU or OTU-by-sample abundance table using compatible Greengenes identifiers.
    
4. **Validate OTU identifiers**  
    Check that the OTUs correspond to the reference IDs recognized by the PICRUSt precomputed database.
    
5. **Assess reference mapping coverage**  
    Determine what fraction of the original amplicon sequences was successfully assigned to compatible reference OTUs.
    
6. **Predict 16S rRNA gene copy numbers**  
    Retrieve the predicted copy number associated with each reference OTU.
    
7. **Normalize OTU abundances by 16S copy number**  
    Correct for differences in ribosomal gene copy number among microorganisms.
    
8. **Retrieve predicted genome content**  
    Obtain the precomputed gene-family copy-number profile associated with each OTU.
    
9. **Calculate OTU-specific metagenomic contributions**  
    Multiply normalized OTU abundance by predicted gene-family copy number.
    
10. **Aggregate across OTUs**  
    Sum the contributions of all microbial OTUs within each sample.
    
11. **Generate the virtual metagenome**  
    Construct a gene-family-by-sample abundance matrix.
    
12. **Select the functional annotation system**  
    Output KEGG Ortholog, COG, RFAM, or another supported functional representation.
    
13. **Calculate weighted NSTI when requested**  
    Estimate the phylogenetic distance between observed community members and available sequenced reference genomes.
    
14. **Inspect prediction quality**  
    Evaluate weighted NSTI and reference-OTU mapping coverage before biological interpretation.
    
15. **Export predicted functional profiles**  
    Save predicted gene-family abundance tables for downstream visualization and statistical analysis.
    
16. **Perform downstream pathway analysis**  
    When appropriate, aggregate or annotate predicted gene families into metabolic pathways.
    
17. **Compare biological groups**  
    Apply appropriate differential-abundance or statistical methods to determine which predicted functions differ among treatments or conditions.
    
18. **Export reproducible results**  
    Record PICRUSt version, Greengenes version, OTU-picking strategy, functional database, copy-number normalization, NSTI, and downstream statistical settings.
    

#### Common biological application: identifying potentially affected pathways

One of the most common uses of PICRUSt is to connect an observed microbial taxonomic difference with a potential functional consequence.

For example:


$$
\text{Treatment}  
\rightarrow  
\text{microbial composition changes}  
$$
may lead to:


$$
\text{different predicted KO composition}  
$$
and subsequently:


$$
\text{different predicted metabolic pathways}  
$$
This enables a biological interpretation such as:

> Changes in microbial community composition were associated with predicted differences in microbial functional potential related to selected metabolic pathways.

This is preferable to stating that a pathway was directly activated or inhibited, because the pathway abundance was computationally inferred from marker-gene data.

#### Relationship between amplicon sequencing and metagenomics

PICRUSt can be understood as an intermediate layer between taxonomic profiling and direct metagenomic sequencing.

**Amplicon sequencing**

Measures primarily:


$$
\text{marker genes}  
\rightarrow  
\text{microbial composition}  
$$
Advantages include:

- lower sequencing cost;
- large sample throughput;
- mature taxonomic-analysis workflows.

However, functional gene content is not directly measured.

**PICRUSt**

Infers:


$$
\text{microbial composition}  
\rightarrow  
\text{predicted genome content}  
\rightarrow  
\text{predicted function}  
$$
It extends taxonomic information into a virtual functional profile without requiring shotgun sequencing.

**Shotgun metagenomics**

Measures microbial genomic DNA more directly:


$$
\text{metagenomic reads}  
\rightarrow  
\text{genes}  
\rightarrow  
\text{functions/pathways}  
$$
This provides stronger evidence for the actual genetic content of the sampled community.

Thus, PICRUSt should be regarded as a **bridge from amplicon-based community profiling to predicted metagenomic functional potential**, not as a replacement for shotgun metagenomics.

#### Important limitations

##### PICRUSt predicts genetic potential, not activity

The presence of a predicted microbial gene does not demonstrate that it is:

- transcribed;
- translated;
- enzymatically active;
- contributing measurable metabolic flux.

Therefore:


$$
\text{predicted gene abundance}  
\neq  
\text{gene expression}  
\neq  
\text{metabolic activity}  
$$
Metatranscriptomics, metaproteomics, metabolomics, or biochemical experiments are required to evaluate actual biological activity.

##### Prediction accuracy depends on reference genomes

PICRUSt relies on phylogenetic relationships to sequenced organisms.

Prediction quality is therefore generally higher in microbiomes containing organisms closely related to well-characterized reference genomes.

Poorly characterized environmental communities may have higher NSTI and lower prediction reliability.

##### Only reference-mapped organisms contribute

In the classical workflow, organisms not represented by compatible Greengenes reference OTUs cannot contribute to the predicted metagenome.

The predicted profile therefore represents only the portion of the community covered by the marker-gene primers and reference-mapping procedure.

##### Primer bias propagates into functional prediction

If a 16S primer fails to amplify a microbial lineage, genes associated with that lineage cannot be represented accurately in the PICRUSt prediction.

Thus:


$$
\text{amplicon bias}  
\rightarrow  
\text{taxonomic bias}  
\rightarrow  
\text{functional prediction bias}  
$$
##### Only annotated functional families can be predicted

PICRUSt predicts gene families represented in its reference annotation system.

Unknown genes or functional “dark matter” outside the selected orthology database are not captured.

##### Pathway annotations require biological scrutiny

The presence of predicted KOs mapped to a pathway does not always mean that the complete pathway exists or functions in the sampled microbial community.

A KO may participate in several pathways, and some database pathway annotations may reflect functions that are not biologically appropriate for the microbial system being studied.

#### Interpretation notes

PICRUSt results should be described as predictions of **microbial functional potential**.

Preferred language includes:

- “predicted KEGG Ortholog abundance”;
- “inferred microbial functional profile”;
- “predicted pathway abundance”;
- “PICRUSt-inferred metagenomic potential”.

Avoid statements such as:

- “the pathway was activated”;
- “the microorganisms expressed more genes in this pathway”;
- “metabolic flux increased”;

unless independent transcriptomic, proteomic, metabolomic, or biochemical evidence is available.

When interpreting significant differences, users should consider both:

- statistical evidence for group differences;
- prediction reliability as assessed by NSTI and reference coverage.

A statistically significant predicted pathway with poor reference-genome coverage should be treated cautiously.

Similarly, strong predicted functional differences may simply reflect changes in the abundance of one or several dominant microbial taxa.

Downstream analysis should therefore integrate:

- predicted functional changes;
- contributing microbial taxa;
- ecological context;
- direct metagenomic evidence when available.

#### PICRUSt versus PICRUSt2

This ImageGP workflow corresponds to the classical PICRUSt 1 framework.

PICRUSt 1 is closely tied to precomputed reference OTUs and Greengenes-based identifiers.

Its standard conceptual workflow is:


$$
\text{Greengenes OTU}  
\rightarrow  
\text{precomputed genome prediction}  
\rightarrow  
\text{predicted metagenome}  
$$
PICRUSt2 uses a different and more flexible strategy in which amplicon sequence variants or OTUs can be phylogenetically placed into reference trees rather than requiring the same closed-reference Greengenes OTU structure.

Therefore, PICRUSt 1 and PICRUSt2 input requirements should not be mixed.


#### Required R packages and versions

No external R packages were detected in the associated local scripts. Base R or non-R executables may still be used by the workflow.

#### Original peer-reviewed paper(s)

- [Langille et al. (2013), Predictive functional profiling of microbial communities using 16S rRNA marker gene sequences](https://doi.org/10.1038/nbt.2676)



### Detect if points in a given area

#### Official access link

[https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'NDM='](https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'NDM=')

#### Core function description

Detect if points in a given area is an ImageGP tool for determining whether two-dimensional points fall inside or outside a user-defined polygonal region.

The workflow uses an ordered series of boundary coordinates to construct a closed spatial region and then tests the position of each query point relative to that region.

Conceptually:


$$
\text{Ordered boundary coordinates}  
\rightarrow  
\text{polygonal area}  
\rightarrow  
\text{point-in-polygon test}  
$$
The input therefore contains two types of coordinates:

- **Boundary coordinates** — an ordered sequence of $x$–$y$ positions defining the perimeter of the target region;
- **Query-point coordinates** — the positions of points whose spatial relationship to the region needs to be determined.

The boundary points should be supplied in the order in which they occur along the polygon perimeter. Consecutive boundary points are connected, and the last point is connected back to the first point to form a closed area.

For each query point, the workflow determines whether it is:

- inside the polygon;
- outside the polygon;
- or, depending on the implementation, located directly on the polygon boundary.

This operation can be applied to any two-dimensional quantitative coordinate system.

Typical applications include:

- determining whether metabolite features fall inside a defined $m/z$–retention-time region;
- selecting chromatographic or mass-spectrometry features from a manually defined area;
- filtering points from scatter plots or ordination coordinates;
- selecting samples located within a specified PCA or PCoA region;
- identifying spatial observations within a geographic or experimental boundary;
- extracting objects located within image-derived coordinate regions;
- classifying experimental points according to user-defined two-dimensional domains;
- reproducing manually selected regions in a deterministic and batch-compatible manner.

For metabolomics or mass-spectrometry data, each point may represent a molecular feature with coordinates such as:


$$
x=m/z  
$$
and:


$$
y=\text{retention time}  
$$
A polygon can then be defined around a region of interest, and the workflow can automatically extract all molecular features located inside that area.

The same principle can be used with other coordinate systems, such as:

- PC1 and PC2;
- PCoA1 and PCoA2;
- longitude and latitude;
- time and intensity;
- two experimental measurements;
- image $x$–$y$ coordinates.

The workflow performs geometric classification only. It does not test whether the enclosed points are statistically enriched, biologically related, or significantly different from points outside the region.

#### Statistical model or algorithmic principle

The workflow performs a deterministic point-in-polygon calculation.

Let the polygon boundary be defined by an ordered sequence of vertices:


$$
V_1=(x_1,y_1);  
V_2=(x_2,y_2);  
\ldots;  
V_m=(x_m,y_m)  
$$
The vertices are connected in order:


$$
V_1 \rightarrow V_2 \rightarrow \cdots \rightarrow V_m \rightarrow V_1  
$$
to form a closed polygon:


$$
P  
$$
Each query point is represented as:


$$
Q_i=(x_i,y_i)  
$$
The workflow evaluates whether:


$$
Q_i \in P  
$$
or:


$$
Q_i \notin P  
$$
A standard point-in-polygon algorithm use a ray-casting principle.

##### Ray-casting principle

Conceptually, a ray is extended from the query point in one direction.

If the ray crosses the polygon boundary an odd number of times:


$$
N_{\mathrm{cross}} \bmod 2 = 1  
$$
the point is classified as inside the polygon.

If the number of crossings is even:


$$
N_{\mathrm{cross}} \bmod 2 = 0  
$$
the point is classified as outside.

The exact implementation may use an equivalent geometric algorithm.

No statistical hypothesis test is involved.

#### Importance of boundary-point order

The order of the boundary coordinates is essential.

The polygon is created by connecting consecutive coordinates. Therefore, the input:


$$
V_1,V_2,V_3,V_4  
$$
does not merely represent four independent corner points; it represents the boundary path:


$$
V_1 \rightarrow V_2 \rightarrow V_3 \rightarrow V_4 \rightarrow V_1  
$$
If the vertices are supplied in an incorrect order, the polygon may:

- cross itself;
- form an unintended shape;
- exclude areas that should be included;
- include areas that should be excluded.

Boundary coordinates should therefore normally be supplied clockwise or counterclockwise around the intended region.

For example, a rectangular region should be provided conceptually as:


$$
(x_{\min},y_{\min})  
\rightarrow  
(x_{\max},y_{\min})  
\rightarrow  
(x_{\max},y_{\max})  
\rightarrow  
(x_{\min},y_{\max})  
$$
rather than in an arbitrary coordinate order.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this workflow when the biological objective is to classify or extract points according to whether they fall inside a user-defined two-dimensional region.

Typical applications include:

- selecting metabolite peaks from an $m/z$–retention-time region;
- extracting molecular features from a predefined analytical window;
- selecting samples in a PCA or PCoA region;
- retaining or removing spatial observations within a polygon;
- extracting points from a manually identified cluster;
- converting graphical region selection into reproducible coordinate-based filtering;
- classifying points according to experimental spatial boundaries.

The workflow requires two coordinate tables:

1. a polygon boundary table;
2. a query-point coordinate table.

The boundary table should contain ordered coordinates defining the target polygon.

The query-point table should contain the coordinates of the points to be classified.

Accepted input format:

- **TXT/TSV** — Tab-delimited coordinate tables containing two-dimensional numerical positions and optional identifiers or annotation columns.
    

System demonstration files:

**Demo 1: Metabolite $m/z$ and retention-time region with query points**

[Download `system_file/points_in_area/area_boundary_file_text_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/points_in_area/area_boundary_file_text_Demo1.txt)

[Download `system_file/points_in_area/points_position_text_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/points_in_area/points_position_text_Demo1.txt)

In this example, ordered metabolite-coordinate boundaries define a two-dimensional region, and candidate metabolite points are tested to determine whether they fall within that region.

The main outputs include:

- points classified as inside the specified area;
- points classified as outside the specified area;

#### Key biological and geometric parameters

- **Points position text** — Provide the coordinates of the points to be tested against the polygonal area.
    
    Each record should contain at least two numerical variables representing the $x$ and $y$ coordinates.
    
    For metabolomics, these may be:
    
    - $m/z$;
    - retention time.
    
    For ordination data, they may be:
    
    - PC1;
    - PC2;
    
    or:
    
    - PCoA1;
    - PCoA2.
    
    Additional columns such as:
    
    - feature ID;
    - metabolite name;
    - sample name;
    - annotation;
    - intensity;
    
    can be retained so that selected points remain traceable after filtering.
    
    A clearer parameter name would be:
    
- **Output points in the specified area** — Determine whether the workflow returns points inside or outside the polygon.
    
    Available choices:
    
    - `True`
    - `False`
    
    Default: `True`.
    
    When `True` is selected, only points located inside the specified area are returned.
    
    When `False` is selected, points outside the specified area are returned.
    
    This option therefore allows the same workflow to be used for both inclusion and exclusion filtering.
    

#### Boundary definition

The boundary file defines the polygon used for spatial classification.

Each row represents one boundary vertex:


$$
(x_i,y_i)  
$$
The vertices must be provided in their spatial order around the region.

For example:

```text
x    y
1    1
5    1
5    4
1    4
```

defines the rectangular region:


$$
(1,1)  
\rightarrow  
(5,1)  
\rightarrow  
(5,4)  
\rightarrow  
(1,4)  
\rightarrow  
(1,1)  
$$
A query point:


$$
Q=(3,2)  
$$
is inside this region.

A point:


$$
Q=(7,2)  
$$
is outside.

The boundary does not need to be rectangular. Any valid simple polygon can be constructed from an ordered sequence of coordinates.

This allows users to define:

- triangles;
- rectangles;
- irregular polygons;
- manually traced regions;
- complex analytical windows.

#### Common application: metabolomics feature selection

Mass-spectrometry features are often represented in a two-dimensional coordinate system using:


$$
x=m/z  
$$
and:


$$
y=\text{retention time}  
$$
Suppose a known compound class or peak cluster occupies an irregular region in this space.

Users can define the region using ordered boundary coordinates:


$$
P=  
{V_1,V_2,\ldots,V_m}  
$$
and test candidate metabolite features:


$$
Q_1,Q_2,\ldots,Q_n  
$$
against the polygon.

The resulting workflow becomes:


$$
m/z\text{–RT points}  
\rightarrow  
\text{polygon filtering}  
\rightarrow  
\text{candidate metabolite subset}  
$$
This is useful for:

- extracting peaks from a manually selected region;
- reproducing graphical feature selection;
- filtering suspected contaminants;
- selecting isotope or adduct regions;
- defining analytical windows for downstream annotation.

#### Common application: PCA or ordination regions

The workflow can also be used on dimensional-reduction coordinates.

For example, PCA produces points:


$$
Q_i=(PC1_i,PC2_i)  
$$
Users may define a polygon around a sample cluster and extract all samples falling inside that region.

This can be useful for exploratory data organization or downstream examination of selected samples.

However, such spatial selection should not be interpreted as a formal statistical clustering method.

The polygon is user defined and therefore reflects the selected graphical boundary.

#### Complete analysis workflow

1. **Read the polygon boundary table**  
    Import the ordered $x$–$y$ coordinates defining the region.
    
2. **Validate boundary coordinates**  
    Confirm that each boundary point contains valid numerical coordinates.
    
3. **Preserve boundary order**  
    Use the input order to determine how consecutive vertices are connected.
    
4. **Close the polygon**  
    Connect the last boundary point back to the first point to construct a closed spatial region.
    
5. **Check polygon geometry**  
    When supported, identify invalid or self-intersecting polygon structures.
    
6. **Read the query-point table**  
    Import the coordinates and associated identifiers of the points to be tested.
    
7. **Validate coordinate systems**  
    Confirm that the boundary and query points use the same $x$ and $y$ variables, scales, and units.
    
8. **Perform point-in-polygon testing**  
    Evaluate each query point relative to the polygon boundary.
    
9. **Classify points**  
    Assign each point as inside or outside the specified area.
    
10. **Apply the requested output mode**  
    Retain inside points when `True` is selected or outside points when `False` is selected.
    
11. **Preserve point annotations**  
    Keep feature IDs, sample names, metabolite names, and other columns associated with the selected points.
    
12. **Export the filtered point table**  
    Save the selected records for downstream analysis.
    
13. **Export reproducible parameters**  
    Preserve the polygon boundary and point-selection settings so that the spatial filtering can be reproduced exactly.
    

#### Interpretation notes

The workflow performs geometric classification rather than biological or statistical inference.

A point located inside the polygon means only:


$$
\text{its coordinates fall within the user-defined spatial boundary}  
$$
It does not automatically imply that the point:

- belongs to a statistically defined cluster;
- represents the same biological class as neighboring points;
- is significantly different from outside points;
- shares a biological mechanism with other enclosed points.

The meaning of the selected region depends entirely on the coordinate system and how the polygon was defined.

##### Boundary order must be correct

Boundary coordinates should follow the perimeter of the desired area in clockwise or counterclockwise order.

Incorrect ordering can generate an invalid or self-intersecting region and produce unexpected classification results.

##### Coordinate systems must be consistent

Boundary and query coordinates must use the same:

- variables;
- units;
- scale;
- transformation.

For example, a boundary defined using log-transformed $m/z$ or retention time should not be applied directly to untransformed coordinates.

##### Boundary points require an explicit rule

Points located exactly on a polygon edge or vertex require a defined convention.

Depending on the underlying geometric implementation, boundary points may be classified as:

- inside;
- outside;
- boundary.

##### Spatial filtering can introduce user-defined selection bias

When the polygon is manually drawn after inspecting the data, the selected points reflect a user-defined visual criterion.

This is appropriate for exploratory selection or data extraction but should not be presented as an independently validated classification model.


#### Required R packages and versions

Pure python scripts.

#### Original peer-reviewed paper(s)

- [Chen et al. (2022), ImageGP: An easy-to-use data visualization web server for scientific researchers](https://doi.org/10.1002/imt2.5)



### Multiple Sequence Alignment

#### Official access link

<https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'NDU='>

#### Core function description

Multiple Sequence Alignment (MSA) is an ImageGP tool for visualizing and, when necessary, generating multiple sequence alignments of DNA, RNA, or protein sequences.

The workflow is designed primarily for interactive visualization of aligned sequences using a D3.js-based display. It allows homologous positions from multiple sequences to be shown in common alignment columns so that users can inspect:

- conserved nucleotides or amino acids;
- substitutions;
- insertions;
- deletions;
- gap-rich regions;
- conserved motifs;
- variable regions;
- sequence-specific differences;
- overall alignment structure.

The workflow supports two input modes.

**Mode 1: Unaligned sequences**

If the input FASTA sequences have not yet been aligned, ImageGP first calls MAFFT to perform multiple sequence alignment and then visualizes the resulting alignment.

Conceptually:


$$
\text{Unaligned FASTA}  
\rightarrow  
\text{MAFFT alignment}  
\rightarrow  
\text{D3.js MSA visualization}  
$$
**Mode 2: Already aligned sequences**

If the input sequences already contain alignment gaps and have equal aligned lengths, the workflow skips MAFFT and directly visualizes the supplied alignment.

Conceptually:


$$
\text{Aligned FASTA}  
\rightarrow  
\text{D3.js MSA visualization}  
$$
A major feature of the ImageGP implementation is flexible display of long alignments.

Users can control how many nucleotides or amino acids are displayed per line. Long sequences can therefore be wrapped into multiple blocks, making local sequence differences easier to inspect without requiring horizontal scrolling across thousands of residues.

For example, an alignment of 1,500 amino acids may be displayed as:

- 50 residues per line;
- 80 residues per line;
- 100 residues per line;
- another user-defined width.

Alternatively, all aligned positions can be displayed in a single continuous row. This condensed whole-sequence view is useful for examining the overall distribution of conserved regions, insertions, deletions, and alignment gaps.

These two display modes serve complementary purposes:

- **wrapped display** is more suitable for detailed residue-level inspection;
- **single-line display** is more suitable for viewing the global alignment pattern.

Typical applications include:

- comparing homologous genes;
- comparing protein-family members;
- examining candidate enzymes;
- identifying conserved catalytic residues;
- comparing orthologs or paralogs;
- inspecting domain conservation;
- detecting insertions and deletions;
- examining motif conservation;
- preparing sequence alignments for phylogenetic analysis;
- checking sequence quality or annotation consistency;
- comparing wild-type and mutant sequences.

The workflow preserves sequence identifiers so that each aligned sequence remains traceable to its original FASTA record.

Multiple sequence alignment does not itself prove homology, functional equivalence, evolutionary direction, or catalytic importance. Interpretation should consider sequence identity, domain architecture, structural information, phylogeny, and experimental evidence.

#### Statistical model or algorithmic principle

When sequences are not already aligned, the workflow uses MAFFT to construct a multiple sequence alignment.

Let the input sequences be:


$$
S_1,S_2,\ldots,S_n  
$$
where the original sequence lengths may differ.

The objective of multiple sequence alignment is to introduce gap characters so that homologous residues are placed into common alignment columns.

The resulting aligned sequences are:


$$
S'_1,S'_2,\ldots,S'_n  
$$
with equal aligned length:


$$
|S'_1| =
|S'_2| =
 \cdots =
|S'_n| =
L  
$$
Each alignment column:


$$
C_j = 
(S'_{1j},S'_{2j},\ldots,S'_{nj})  
$$
represents a proposed homologous position across the analyzed sequences.

A column may contain:

- identical residues;
- conservative substitutions;
- non-conservative substitutions;
- gap characters.

For example:

```text
Seq1    MKTALV--GAAA
Seq2    MKTSLVREGAAA
Seq3    MKTALVREGAAA
```

the alignment suggests that most positions are conserved, while some sequences contain substitutions or insertion/deletion events.

MAFFT uses progressive and/or iterative alignment strategies depending on the selected algorithm.

Its scoring framework balances:

- residue similarity;
- mismatch penalties;
- gap-opening penalties;
- gap-extension behavior;
- consistency of local or global alignment.

The precise optimization strategy depends on the selected MAFFT mode.

#### MAFFT alignment strategies

The ImageGP tool supports several MAFFT strategies.

##### Auto

`Auto` allows MAFFT to select an appropriate alignment strategy according to sequence number, sequence length, and computational complexity.

This is generally suitable when users do not have a specific alignment model in mind.

##### L-INS-i

`L-INS-i` uses local pairwise alignment information and iterative refinement.

It is particularly suitable for sequences that:

- contain one or more conserved local regions;
- may have substantial variation outside those regions;
- contain conserved domains separated by divergent sequence.

It is relatively accurate but computationally intensive.

##### G-INS-i

`G-INS-i` emphasizes global similarity across the full sequence length.

It is most appropriate when sequences are expected to be homologous across nearly their entire length and have similar domain organization.

##### E-INS-i

`E-INS-i` is designed for sequences containing conserved regions separated by long insertions or poorly alignable segments.

It is useful when sequences contain:

- multiple conserved domains;
- long internal insertions;
- flexible linker regions;
- large variable segments.

The appropriate strategy depends on the biological relationship among the sequences.

#### Gap penalties

Multiple sequence alignment requires decisions about whether observed differences are better represented as substitutions or insertion/deletion events.

A gap-opening penalty controls the cost of introducing a new gap.

Conceptually, the alignment score may contain a term such as:


$$
S_{\mathrm{gap}}
= -g_{\mathrm{open}} *
k * g_{\mathrm{extend}}  
$$
where:

- $g_{\mathrm{open}}$ is the gap-opening penalty;
- $g_{\mathrm{extend}}$ is the extension-related penalty;
- $k$ is related to gap length.

A larger gap-opening penalty discourages the creation of new gaps.

A smaller gap-opening penalty allows gaps to be introduced more readily.

Changing the gap penalty can therefore alter the placement of insertions and deletions and should only be adjusted when there is a biological or alignment-quality reason.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this workflow when the biological objective is to compare multiple homologous nucleotide or protein sequences and visually inspect conserved and variable positions.

Typical applications include:

- comparison of homologous genes;
- protein-family sequence comparison;
- enzyme-family alignment;
- identification of conserved residues;
- identification of candidate catalytic positions;
- inspection of insertions and deletions;
- comparison of orthologs across species;
- comparison of paralogous proteins;
- comparison of wild-type and mutant sequences;
- checking sequence truncation;
- examining conserved motifs;
- preparing sequences for phylogenetic-tree construction;
- checking an externally generated multiple sequence alignment.

Accepted input format:

- **FASTA** — Multiple nucleotide or protein sequences with identifiers beginning with `>`.

System demonstration files:

**Demo 1: Multiple unaligned FASTA sequences aligned by MAFFT and then visualized**

[Download `system_file/msa/text_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/msa/text_Demo1.txt)

**Demo 2: Previously aligned multiple sequences used directly for visualization**

[Download `system_file/msa/text_Demo2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/msa/text_Demo2.txt)

The main outputs include:

- interactive D3.js alignment visualization;
- wrapped alignment views for long sequences;
- whole-alignment single-line views;
- conserved and variable position visualization;

#### Key biological and analytical parameters

- **Already aligned sequences** — Specify whether the input FASTA file already contains a valid multiple sequence alignment.
    
    When `FALSE` is selected:
    
$$
    \text{Input FASTA}  
    \rightarrow  
    \text{MAFFT}  
    \rightarrow  
    \text{Visualization}  
$$
    When `TRUE` is selected:
    
$$
    \text{Aligned FASTA}  
    \rightarrow  
    \text{Visualization}  
$$
    If `TRUE` is selected, the supplied aligned sequences should normally have the same alignment length and contain explicit gap characters where needed.
    
- **Output order** — Determine the order in which aligned sequences are returned or displayed.
    
    Available choices include:
    
    - `Same as input`
    - `Aligned`
    
    Default: `Same as input`.
    
    `Same as input` preserves the sequence order from the uploaded FASTA file.
    
    `Aligned` allows the alignment program to return sequences according to its internal alignment-derived ordering when supported.
    
    Preserving input order is useful when sequence order has biological meaning, such as:
    
    - species order;
    - experimental group;
    - enzyme-family classification;
    - known phylogenetic order.

- **MSA strategy** — Select the MAFFT alignment algorithm.
    
    Available choices:
    - `Auto`
    - `E-INS-i`
    - `L-INS-i`
    - `G-INS-i`
    
    Default: `Auto`.
    
    `Auto` is appropriate for routine analysis.
    
    `L-INS-i` is useful for sequences with conserved local regions.
    
    `G-INS-i` is appropriate for sequences expected to be globally homologous.
    
    `E-INS-i` is useful for sequences containing conserved domains separated by long insertions or poorly alignable regions.
    
- **Gap opening penalty** — Set the cost of introducing a new gap during MAFFT alignment.
    
    Default: `1.53`.
    
    Higher values generally discourage insertion of new gaps.
    
    Lower values permit gaps more readily.
    
    This parameter affects alignment construction only when MAFFT is run. It does not affect visualization of an already aligned sequence file.
    
- **Offset value** — Control the MAFFT offset parameter used in alignment scoring.
    
    Default: `0.123`.
    
    This parameter influences how sequence similarity scores contribute to the alignment and can affect gap placement and alignment sensitivity.
    
    It is an advanced MAFFT parameter and should normally remain at its default unless the user has a specific alignment requirement.
    

#### Visualization parameters and display modes

A major purpose of this ImageGP module is flexible visualization of long multiple sequence alignments.

##### Residues per line

Users can define how many aligned nucleotides or amino acids are displayed on each line.

For an alignment of length $L$ and a display width of $w$ residues per line, the number of displayed blocks is approximately:


$$
N_{\mathrm{blocks}} = 
\left\lceil  
\frac{L}{w}  
\right\rceil  
$$
For example, a 1,000-residue protein alignment displayed at 50 residues per line produces approximately:


$$
\frac{1000}{50}=20  
$$
alignment blocks.

This wrapped representation is useful for:

- long proteins;
- genomic regions;
- full-length enzymes;
- large multidomain proteins;
- detailed examination of local sequence conservation.

##### Whole-sequence single-line display

Users may alternatively display the entire aligned sequence on one row.

This provides a compressed global view of the alignment.

It is particularly useful for identifying:

- long conserved blocks;
- large insertions or deletions;
- highly variable regions;
- domain boundaries;
- truncated sequences;
- overall gap distribution.

In this mode, individual residues may be too small for detailed reading, but the global alignment pattern becomes easier to recognize.

##### Residue-level detailed display

When fewer residues are displayed per line, each alignment position has more screen space.

This is useful for inspecting:

- catalytic residues;
- binding motifs;
- mutation sites;
- conserved glycines, cysteines, histidines, or acidic residues;
- residue substitutions near active sites.

Thus, users can move between:


$$
\text{global alignment overview}  
$$
and:


$$
\text{local residue-level inspection}  
$$
simply by adjusting the number of displayed residues per line.

#### Complete analysis workflow

1. **Read the FASTA input**  
    Import sequence identifiers and nucleotide or amino-acid sequences.
    
2. **Validate sequence records**  
    Check for missing identifiers, empty sequences, unsupported characters, and obvious formatting problems.
    
3. **Determine whether sequences are already aligned**  
    Read the `Already aligned sequences` setting.
    
4. **Validate existing alignment when supplied**  
    If the sequences are declared as aligned, confirm that their aligned lengths and gap representation are compatible with visualization.
    
5. **Run MAFFT when required**  
    If the sequences are not aligned, perform multiple sequence alignment using the selected MAFFT strategy.
    
6. **Apply gap and scoring parameters**  
    Use the specified gap-opening penalty and offset value during MAFFT alignment.
    
7. **Preserve or determine sequence order**  
    Return sequences according to the selected output-order setting.
    
8. **Generate aligned FASTA output**  
    Save the resulting alignment for downstream analysis.
    
9. **Parse the alignment for D3.js visualization**  
    Convert the aligned sequences into a format suitable for interactive browser-based display.
    
10. **Determine the display width**  
    Apply the selected number of nucleotides or amino acids per line.
    
11. **Generate wrapped alignment blocks**  
    Divide long alignments into multiple visually manageable blocks when requested.
    
12. **Support whole-sequence display**  
    Allow the entire aligned sequence to be visualized as a single continuous row for global pattern inspection.
    
13. **Display aligned positions**  
    Show conserved residues, substitutions, insertions, deletions, and gaps in corresponding alignment columns.
    
14. **Preserve sequence labels**  
    Keep the original FASTA identifiers visible so that aligned records remain traceable.

#### Interpretation of multiple sequence alignments

##### Conserved columns

If most or all sequences contain the same residue in one alignment column, that position is highly conserved.

For example:

```text
Seq1    H
Seq2    H
Seq3    H
Seq4    H
```

may suggest evolutionary constraint.

In a protein family, a strongly conserved residue may potentially be associated with:

- catalytic activity;
- ligand binding;
- structural stability;
- protein folding;
- interaction interfaces.

However, conservation alone does not establish the biological role of the residue.

##### Substitutions

An alignment column may contain several different residues.

For example:

```text
Seq1    V
Seq2    I
Seq3    L
Seq4    V
```

These hydrophobic substitutions may be more conservative than:

```text
Seq1    V
Seq2    D
```

where physicochemical properties differ substantially.

Interpretation may therefore consider:

- charge;
- hydrophobicity;
- residue size;
- aromaticity;
- polarity;
- structural context.

##### Insertions and deletions

Gap characters indicate proposed insertion/deletion events in the alignment.

A region containing many gaps may represent:

- genuine evolutionary indels;
- variable loops;
- flexible linkers;
- lineage-specific insertions;
- terminal extensions;
- incomplete sequences;
- poor alignment.

Gap-rich regions should therefore be interpreted cautiously.

##### Conserved motifs

Clusters of conserved residues may indicate functional motifs.

For example:


$$
\text{conserved motif}  
+  
\text{structural evidence}  
+  
\text{functional annotation}  
$$
provides stronger evidence than sequence conservation alone.

##### Long-sequence overview

When all residues are displayed on one row, users should focus mainly on global features such as:

- conserved blocks;
- variable segments;
- domain-scale insertions;
- truncations;
- major gap-rich regions.

This view is not intended for detailed residue-by-residue interpretation.

#### Relationship to downstream analyses

Multiple sequence alignment is often an intermediate step rather than the final biological analysis.

The aligned sequences may subsequently be used for:

##### Phylogenetic analysis


$$
\text{MSA}  
\rightarrow  
\text{phylogenetic tree}  
$$
Only homologous and reliably aligned regions should be used for evolutionary inference.

##### Conserved-site analysis


$$
\text{MSA}  
\rightarrow  
\text{conservation analysis}  
\rightarrow  
\text{candidate functional residues}  
$$
##### Motif discovery


$$
\text{MSA}  
\rightarrow  
\text{conserved regions}  
\rightarrow  
\text{motif identification}  
$$
##### Protein engineering


$$
\text{MSA}  
\rightarrow  
\text{conserved/variable positions}  
\rightarrow  
\text{mutation design}  
$$
##### Domain and structure interpretation

Sequence alignment can be combined with domain or structural information to distinguish:

- conserved structural cores;
- variable loops;
- substrate-binding regions;
- lineage-specific insertions.

#### Interpretation notes

Multiple sequence alignment is meaningful only when the sequences being compared have sufficient biological homology.

Aligning unrelated sequences can produce an alignment mathematically, but the resulting columns may have little evolutionary or functional meaning.

Sequence length differences should also be considered. Extremely short or incomplete sequences can create large gap regions and distort the alignment.

The selected MAFFT strategy can influence:

- gap placement;
- local alignment structure;
- alignment of divergent regions;
- downstream phylogenetic inference.

Highly conserved regions are generally more reliable than highly divergent, gap-rich regions.

For protein sequences with different domain architectures, a full-length global alignment may be misleading. Domain-specific alignment may be more appropriate.

For nucleotide sequences, coding and noncoding regions may evolve at different rates. Protein-level alignment may sometimes provide clearer homology for coding sequences.

An automatically generated alignment should always be visually inspected before it is used for:

- phylogenetic reconstruction;
- catalytic-site inference;
- mutation design;
- evolutionary interpretation.

The ImageGP D3.js visualization is therefore not only a presentation step but also an important quality-control step for assessing whether the alignment is biologically reasonable.

#### Required R packages and versions

Mafft for multiple sequence alignment. Pure javascript for visualization.

#### Original peer-reviewed paper(s)

- [Katoh et al. (2002), MAFFT: a novel method for rapid multiple sequence alignment based on fast Fourier transform](https://doi.org/10.1093/nar/gkf436)




### Convert GTF/GXF file into bed file

#### Official access link

<https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MTEy'>

#### Core function description

Convert GTF/GXF file into BED file is an ImageGP tool for converting genome annotation files in GTF, GFF, or GFF3 format into BED12 transcript-coordinate records using [AGAT](https://github.com/NBISweden/AGAT) (Another GTF/GFF Analysis Toolkit).

The tool is designed primarily to convert transcript-level genome annotations into a standardized BED representation that can be readily used by genome browsers, interval-processing tools, sequencing-analysis workflows, and other ImageGP modules.

Conceptually:


$$
\text{GTF/GFF/GFF3 annotation}  
\rightarrow  
\text{AGAT parsing}  
\rightarrow  
\text{transcript-level BED12}  
$$
The conversion focuses on level-2 annotation features such as:

- mRNA;
- transcript;

and represents their exon organization using BED12 block fields. In AGAT, exon is the default subfeature used to define BED blocks.

The generated BED12 file retains several layers of information:

- chromosome or scaffold;
- transcript genomic start;
- transcript genomic end;
- transcript identifier;
- score;
- strand;
- CDS start;
- CDS end;
- display information;
- exon number;
- exon lengths;
- exon positions relative to the transcript start.

This makes BED12 particularly useful for representing spliced transcripts because one transcript can contain several separated exon blocks within a single genomic interval.

A major practical use of this ImageGP tool is to generate transcript-position files.

The first six columns of the BED12 output are:

```text
chrom
chromStart
chromEnd
name
score
strand
```

These six columns form a BED6-style representation of the transcript genomic interval.

Therefore:


$$
\text{BED12}  
\rightarrow  
\text{first 6 columns}  
\rightarrow  
\text{transcript position BED6}  
$$
The BED6 representation is useful when downstream analysis only requires the overall genomic span, identity, and strand of each transcript and does not require exon-level structure.

In contrast, the complete BED12 output should be retained when exon organization or coding-region information is important.

Typical applications include:

- converting GTF/GFF genome annotations into BED format;
- extracting transcript genomic positions;
- generating transcript BED6 files;
- representing transcript exon structures;
- preparing annotation tracks for genome browsers;
- intersecting transcript regions with genomic intervals;
- extracting transcript-overlapping variants;
- performing promoter or neighboring-region analyses;
- preparing genomic annotations for BEDTools-style workflows;
- comparing annotation coordinates among datasets;
- preparing transcript models for visualization;
- converting annotations for downstream ImageGP modules.

The workflow performs deterministic format conversion. It does not predict new genes, transcripts, exons, or coding regions.

#### Algorithmic principle

The workflow uses AGAT to parse the hierarchical relationships in GTF/GFF/GFF3 annotation files and convert transcript-level features into BED12 records.

A typical GTF or GFF annotation contains hierarchical features such as:


$$
\text{gene}  
\rightarrow  
\text{transcript/mRNA}  
\rightarrow  
\text{exon/CDS/UTR}  
$$
For example:

```text
gene
 └── transcript
      ├── exon 1
      ├── exon 2
      └── exon 3
```

AGAT converts each transcript into one BED12 record.

The overall transcript span is determined from its genomic coordinates:


$$
[\text{transcript start},\text{transcript end})  
$$
while individual exons are represented as BED blocks.

Suppose a transcript contains $n$ exons:


$$
E_1,E_2,\ldots,E_n  
$$
Then:


$$
\text{blockCount}=n  
$$
The lengths of the exons are stored as:


$$
\text{blockSizes} = 
(l_1,l_2,\ldots,l_n)  
$$
and their positions relative to the transcript start are stored as:


$$
\text{blockStarts} = 
(o_1,o_2,\ldots,o_n)  
$$
where:


$$
o_i = 
\text{exonStart}_i-\text{chromStart}  
$$
This allows BED12 to preserve exon structure while representing the complete transcript as one genomic feature.

#### Important coordinate-system conversion

GTF/GFF and BED use different coordinate conventions.

GTF/GFF annotations are generally represented using **1-based inclusive** genomic coordinates, whereas BED uses a **0-based** start coordinate and a half-open interval convention.

AGAT therefore converts the coordinates during output.

For example, a genomic feature occupying bases 1 through 100 in a conventional 1-based annotation corresponds conceptually to:

```text
chromStart = 0
chromEnd   = 100
```

in BED.

Thus:


$$
\text{GTF/GFF start}=1  
\rightarrow  
\text{BED chromStart}=0  
$$
while the BED `chromEnd` coordinate is excluded from the represented interval.

This coordinate-system difference is important when BED output is combined with:

- BEDTools;
- genome browsers;
- variant coordinates;
- peak files;
- genomic windows;
- other annotation formats.

Users should not manually subtract or add coordinates again after AGAT conversion unless a downstream format explicitly requires it.

#### BED12 output structure

The BED12 output contains the following columns.

##### 1. chrom

Chromosome, contig, or scaffold name.

Examples:

```text
Chr1
chr1
scaffold_12
NC_000001.11
```

##### 2. chromStart

0-based start position of the transcript.

##### 3. chromEnd

End position of the transcript using BED half-open interval convention.

The interval represented by:

```text
0    100
```

contains genomic positions 0 through 99 in BED coordinates. AGAT follows this BED convention.

##### 4. name

Identifier used for the BED feature, typically representing the transcript or mRNA record.

This field is useful for tracing the BED record back to the original genome annotation.

##### 5. score

BED score field.

BED formally defines this as a value between 0 and 1000, although its biological interpretation depends on the source annotation and conversion settings.

##### 6. strand

Transcript strand:

```text
+
```

or:

```text
-
```

The first six columns therefore provide:


$$
\text{chromosome}  
+  
\text{interval}  
+  
\text{identifier}  
+  
\text{score}  
+  
\text{strand}  
$$
and can be extracted as a transcript-level BED6 file.

##### 7. thickStart

Start position of the coding region.

For protein-coding transcripts, AGAT reports the CDS start in this field.

##### 8. thickEnd

End position of the coding region.

For protein-coding transcripts, AGAT reports the CDS end in this field.

##### 9. itemRgb

Optional display color information used by genome browsers.

##### 10. blockCount

Number of blocks.

When exon is used as the subfeature:


$$
\text{blockCount} = 
\text{number of exons}  
$$
##### 11. blockSizes

Comma-separated lengths of individual exon blocks.

Example:

```text
120,80,150
```

indicates three exons with lengths:


$$
120,\ 80,\ 150  
$$
bases.

##### 12. blockStarts

Comma-separated start positions of exon blocks relative to `chromStart`.

For example:

```text
0,500,900
```

means the first exon starts at the transcript start, while the second and third blocks begin 500 and 900 bases downstream of `chromStart`, respectively.

AGAT officially defines columns 10–12 as the block representation of the selected transcript subfeatures, with exon used by default.

#### BED6 versus BED12

The complete BED12 file represents both the transcript span and its internal exon structure.

Conceptually:


$$
\text{BED12} = 
\text{transcript interval}  
+  
\text{strand}  
+  
\text{CDS}  
+  
\text{exon structure}  
$$
The first six columns represent only the overall transcript interval:

 
$$
\text{BED6} = 
\text{chrom}  
+  
\text{start}  
+  
\text{end}  
+  
\text{name}  
+  
\text{score}  
+  
\text{strand}  
$$
For example:

```text
Chr1    999    5000    transcript001    0    +
```

indicates that `transcript001` spans the genomic interval from BED coordinate 999 to 5000 on the positive strand.

BED6 is sufficient for analyses such as:

- locating transcripts;
- transcript interval overlap;
- transcript proximity analysis;
- transcript-level region filtering;
- genomic feature intersection.

BED12 should be retained for analyses requiring:

- exon boundaries;
- transcript architecture;
- splice structure;
- coding-region visualization;
- genome-browser transcript models.

Importantly, extracting the first six columns does **not** preserve exon structure. It represents only the complete genomic span of each transcript.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this workflow when the biological objective is to convert genome annotation records into BED12 transcript models or transcript-level genomic intervals.

Accepted input formats include:

- **GTF**
- **GFF**
- **GFF3**
- other compatible GXF-style annotation files supported by AGAT.

These files typically contain hierarchical annotations such as:

- gene;
- transcript;
- mRNA;
- exon;
- CDS;
- UTR.

System demonstration file:

**Demo 1: GTF/GFF genome annotation file**

[Download `system_file/gtf_gff2bed/text_genome_gff3_gtf_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/gtf_gff2bed/text_genome_gff3_gtf_Demo1.txt)

The main outputs include:

- transcript-level BED12 annotation;
- transcript chromosome or scaffold;
- transcript genomic start and end;
- transcript identifier;
- transcript strand;
- coding-region coordinates when available;
- exon block number;
- exon block lengths;
- exon positions;
- BED6-compatible transcript-position information in the first six columns.

#### Complete analysis workflow

1. **Read the GTF/GFF/GFF3 annotation file**  
    Import genome feature records and associated attributes.
    
2. **Parse annotation hierarchy with AGAT**  
    Identify relationships among genes, transcripts, mRNAs, exons, CDS regions, and other annotation features.
    
3. **Identify transcript-level features**  
    Select level-2 features such as mRNA or transcript for BED conversion. AGAT's GFF-to-BED converter is explicitly designed around these level-2 transcript features.
    
4. **Identify transcript subfeatures**  
    Use exon records by default to represent BED blocks. AGAT can also use other level-3 features when configured.
    
5. **Determine transcript genomic span**  
    Obtain chromosome or scaffold, start, end, identifier, and strand information.
    
6. **Convert genomic coordinates to BED convention**  
    Convert the annotation coordinates into 0-based BED start coordinates and half-open BED intervals.
    
7. **Determine CDS boundaries**  
    For coding transcripts, obtain CDS start and end positions and write them to BED columns 7 and 8.
    
8. **Construct exon blocks**  
    Determine the number, size, and relative position of exon blocks.
    
9. **Generate BED12 records**  
    Write one BED12 feature for each transcript.
    
10. **Preserve transcript identifiers**  
    Maintain traceability between the BED output and the original genome annotation.
    
11. **Optionally extract BED6 fields**  
    Select columns 1–6 when only transcript-level genomic positions are required.
    
12. **Export BED output**  
    Save the converted annotation for genome visualization or downstream genomic interval analysis.
    

#### Common application: generating transcript position files

A frequent use of this workflow is to generate a simple position file for all annotated transcripts.

Starting from:


$$
\text{GTF/GFF}  
$$
the workflow first produces:


$$
\text{BED12}  
$$
and the first six columns can then be extracted:


$$
\text{BED12 columns 1--6}  
\rightarrow  
\text{transcript BED6}  
$$
The resulting table contains:

```text
chrom
chromStart
chromEnd
transcript_ID
score
strand
```

This provides the essential positional information for each transcript.

Such a file can be directly used for:

- genomic interval overlap;
- extracting neighboring genes or transcripts;
- associating genomic variants with transcripts;
- defining transcript regions;
- promoter-region construction;
- combining transcript coordinates with BED-based genomic datasets.

#### Common application: transcript structure visualization

BED12 can represent a transcript as several exon blocks.

For example, a three-exon transcript may be represented conceptually as:

```text
|==== exon1 ====|--------|=== exon2 ===|---------|===== exon3 =====|
```

while the complete transcript interval extends from the beginning of exon 1 to the end of exon 3.

BED12 therefore retains information that would be lost in BED6.

This format is particularly useful for:

- UCSC-style genome browser tracks;
- transcript structure diagrams;
- exon–intron architecture comparison;
- alternative-splicing visualization.

#### Handling coding and non-coding transcripts

Coding transcripts normally contain CDS features, allowing AGAT to populate BED columns 7 and 8 with CDS boundaries.

Non-coding transcripts may not contain a CDS.

AGAT provides explicit handling strategies for non-coding records, including retaining them without CDS coordinates, filtering them, or using transcript boundaries for the corresponding BED fields depending on the selected option.

Therefore, users should be aware that:


$$
\text{transcript span}  
\neq  
\text{CDS span}  
$$
for protein-coding genes.

For example, a transcript may include:

- 5′ UTR;
- CDS;
- 3′ UTR.

BED columns 2–3 describe the complete transcript span, whereas columns 7–8 describe the coding region when available.

#### Interpretation notes

This workflow performs annotation-format conversion rather than biological inference.

The BED output reflects the structure already present or recoverable from the supplied GTF/GFF annotation.

It does not independently determine:

- whether a gene annotation is correct;
- whether a transcript is expressed
- which transcript isoform is dominant;
- whether an exon is experimentally validated;
- whether the CDS produces a functional protein.

##### BED start coordinates are 0-based

This is one of the most important interpretation points.

Users should not assume that coordinates copied from the original GTF/GFF will remain numerically identical in BED.

Coordinate conversion is intentional and required by the BED specification.

##### BED6 represents transcript span, not exon structure

When only columns 1–6 are retained, intronic sequence lying between exons is included within the overall transcript genomic span.

Thus, for a multi-exon transcript:


$$
\text{BED6 interval length}  
\neq  
\text{spliced transcript length}  
$$
In general:


$$
\text{genomic transcript span} = 
\text{exons}  
+  
\text{introns}  
$$
whereas:


$$
\text{spliced transcript length} = 
\sum_i \text{exon length}_i  
$$
This distinction is important when using BED6 for sequence extraction.

Extracting the BED6 genomic interval directly from the genome will include introns and will not reconstruct the mature transcript sequence.

##### BED12 should be used when exon structure matters

For transcript structure, splice-aware sequence extraction, or genome-browser visualization, retain all 12 columns.

##### Transcript identifiers should remain unique

Duplicated or inconsistent transcript IDs in the original GTF/GFF can create ambiguity in downstream BED-based analyses.

AGAT is designed to parse and standardize heterogeneous GTF/GFF annotation structures, but users should still verify transcript identifiers and annotation hierarchy in problematic input files. Its broader toolkit includes validation and correction of missing parent features, IDs, duplicated features, and feature locations.


#### Required R packages and versions

Based on perl package [AGAT](https://github.com/NBISweden/AGAT).

#### Original peer-reviewed paper(s)

- [Chen et al. (2022), ImageGP: An easy-to-use data visualization web server for scientific researchers](https://doi.org/10.1002/imt2.5)




### Extract Sequences From Genome/GXF

#### Official access link

<https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MTEz'>

#### Core function description

Extract Sequences From Genome/GXF is an ImageGP tool for extracting annotated biological sequences from a reference genome using GTF, GFF, or GFF3 genome annotations.

The workflow is based on [AGAT](https://github.com/NBISweden/AGAT) (Another Gtf/Gff Analysis Toolkit). It combines:

- a reference genome sequence in FASTA format; and
- a corresponding genome annotation file in GTF/GFF/GFF3 format;

to extract sequence features such as:

- genes;
- transcripts or mRNAs;
- coding sequences (CDS);
- proteins.

AGAT's sequence-extraction utility can extract sequences for feature types defined in the annotation, and features distributed across multiple genomic segments, such as CDS or UTRs, can be reconstructed from their component segments.

Conceptually:


$$
\text{Reference genome FASTA}  
+  
\text{GTF/GFF annotation}  
\rightarrow  
\text{annotation-guided sequence extraction}  
\rightarrow  
\text{gene/transcript/CDS/protein FASTA}  
$$
The genome FASTA provides the nucleotide sequence, while the GTF/GFF annotation specifies:

- chromosome or scaffold;
- genomic start and end coordinates;
- strand;
- feature type;
- gene–transcript relationships;
- exon structure;
- CDS structure;
- CDS phase;
- feature identifiers.

The workflow therefore converts genome-coordinate annotation into biologically interpretable sequence records.

For example, a transcript annotated as:

```text
Gene
 └── Transcript
      ├── Exon 1
      ├── Exon 2
      ├── Exon 3
      ├── CDS 1
      ├── CDS 2
      └── CDS 3
```

can generate several different sequence representations:


$$
\text{Gene genomic sequence}  
$$
$$
\text{Spliced transcript sequence}  
$$
$$
\text{Merged CDS sequence}  
$$
$$
\text{Translated protein sequence}  
$$
These sequences represent different biological entities and should not be treated as interchangeable.

Typical applications include:

- generating gene FASTA files from a newly annotated genome;
- extracting transcript sequences;
- constructing CDS FASTA files;
- generating predicted protein sequences;
- preparing sequences for BLAST;
- constructing protein databases;
- preparing genes for phylogenetic analysis;
- extracting candidate enzyme sequences;
- extracting promoter or flanking regions;
- preparing sequences for motif analysis;
- validating genome annotation;
- constructing species-specific gene, transcript, CDS, or protein datasets.

The tool is annotation driven. It does not independently predict genes, exon boundaries, coding regions, or proteins. The extracted sequences reflect the coordinates and feature relationships present in the supplied annotation.

#### Algorithmic principle

The workflow performs deterministic coordinate-based sequence extraction.

Let the reference genome contain chromosome or scaffold sequence:


$$
G_c  
$$
and let a feature be annotated on chromosome $c$ between genomic coordinates:


$$
[s,e]  
$$
The corresponding nucleotide segment is extracted from:


$$
G_c[s:e]  
$$
with coordinate interpretation handled according to the GTF/GFF annotation convention.

The annotation strand determines sequence orientation.

For a feature on the positive strand:


$$
S=G_c[s:e]  
$$
For a feature on the negative strand:


$$
S=\operatorname{revcomp}(G_c[s:e])  
$$
AGAT normally reverse-complements extracted minus-strand features automatically, so the resulting sequence is reported in the biological 5′→3′ orientation rather than simply in reference-genome left-to-right orientation.

#### Gene sequence extraction

For a gene feature, the workflow can extract the genomic interval occupied by the annotated gene.

Conceptually:


$$
S_{\text{gene}} = 
G[\text{gene start}:\text{gene end}]  
$$
For a conventional eukaryotic protein-coding gene, this genomic interval may contain:

- exons;
- introns;
- CDS;
- 5′ UTR;
- 3′ UTR.

Therefore:


$$
\text{gene genomic sequence}  
\neq  
\text{mature transcript sequence}  
$$
For example:

```text
Gene genomic sequence

| exon1 |---- intron ----| exon2 |---- intron ----| exon3 |
```

The complete gene sequence retains the intronic regions lying between the annotated gene boundaries.

#### Transcript or mRNA sequence extraction

A mature transcript is reconstructed by joining its exons in transcript order.

If transcript $T$ contains exons:


$$
E_1,E_2,\ldots,E_n  
$$
then the mature transcript sequence can be represented as:


$$
T = 
E_1  
\oplus  
E_2  
\oplus  
\cdots  
\oplus  
E_n  
$$
where $\oplus$ denotes sequence concatenation.

Thus:

```text
Genome:
exon1 ---- intron ---- exon2 ---- intron ---- exon3

Mature transcript:
exon1 | exon2 | exon3
```

Introns are removed, while exonic UTR and coding regions are retained.

AGAT explicitly documents biological mRNA extraction as the extraction and merging of exon sequences, equivalent to `--type exon --merge`.

Therefore:


$$
\text{mature mRNA} = 
5'UTR  
+  
CDS  
+  
3'UTR  
$$
when these components are annotated.

This distinction is important because directly extracting the genomic span of an `mRNA` feature is not necessarily equivalent to reconstructing the mature spliced transcript. The ImageGP tool uses exon-aware reconstruction when the requested biological output is a mature transcript.

#### CDS sequence extraction

A coding sequence may consist of multiple CDS segments distributed across several exons.

Let the CDS segments be:


$$
C_1,C_2,\ldots,C_k  
$$
The biological CDS is reconstructed as:


$$
CDS = 
C_1  
\oplus  
C_2  
\oplus  
\cdots  
\oplus  
C_k  
$$
in transcriptional orientation.

AGAT treats features such as CDS that span several genomic locations as multipart biological features and merges the corresponding sequence chunks by default unless split output is requested.

For a conventional complete coding sequence:


$$
L_{CDS}\bmod 3=0  
$$
although incomplete or fragmented gene models may not satisfy this condition.

The CDS sequence normally excludes:

- introns;
- 5′ UTR;
- 3′ UTR.

Thus:


$$
\text{CDS}  
\subseteq  
\text{mature transcript}  
$$
for a conventional protein-coding transcript.

#### Protein sequence extraction

Protein sequences are generated by translating the reconstructed CDS.

If the CDS contains codons:


$$
c_1,c_2,\ldots,c_m  
$$
then the protein sequence is:


$$
P = 
G(c_1)G(c_2)\cdots G(c_m)  
$$
where $G$ is the selected genetic code.

AGAT supports direct translation of extracted CDS sequences using its protein option, with the standard genetic code as the default and alternative codon tables available.

Conceptually:


$$
\text{Genome}  
\rightarrow  
\text{CDS coordinates}  
\rightarrow  
\text{merged CDS}  
\rightarrow  
\text{translation}  
\rightarrow  
\text{protein}  
$$
This makes the workflow useful for constructing protein FASTA files directly from genome annotation.

#### CDS phase and translation

CDS annotations contain phase information that defines how the coding frame continues across CDS segments.

The phase can be:


$$
0,\ 1,\ 2  
$$
and specifies how many bases at the beginning of a CDS segment must be accounted for to maintain the correct coding frame.

This is particularly important for:

- multi-exon CDSs;
- partial gene models;
- fragmented gene annotations;
- proteins generated directly from GFF/GTF annotation.

AGAT checks the CDS phase during protein translation and automatically handles a non-zero initial CDS offset when translating. Its documentation also distinguishes this behavior from nucleotide CDS extraction, where removal of such an initial ORF offset is optional.

Users should therefore avoid manually translating genomic CDS fragments without considering feature order, strand, and phase.

#### Negative-strand features

Annotation coordinates are reported relative to the reference genome, but biological sequences should normally be reported in transcriptional orientation.

For a negative-strand feature:


$$
\text{biological sequence} = 
\operatorname{reverse\ complement}  
(  
\text{reference genomic sequence}  
)  
$$
AGAT automatically reverse-complements minus-strand features during standard extraction.

For a multi-exon negative-strand transcript, this also means that exons must effectively be assembled in biological 5′→3′ order.

Therefore, simply extracting genomic coordinates and concatenating them in ascending chromosome order is not sufficient for negative-strand transcripts.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to generate biological sequences from an annotated reference genome.

The workflow requires two corresponding input files.

##### 1. Reference genome FASTA

The genome sequence should contain chromosome, scaffold, or contig identifiers such as:

```text
>Chr1
ATGC...
>Chr2
ATGC...
```

##### 2. Genome annotation file

Accepted annotation formats include:

- GTF;
- GFF;
- GFF3;
- other compatible GXF formats handled by AGAT.

The annotation may contain features such as:

- gene;
- mRNA;
- transcript;
- exon;
- CDS;
- five_prime_UTR;
- three_prime_UTR;
- tRNA
- rRNA;
- other supported feature types.

AGAT accepts GTF/GFF annotation as the feature source and FASTA as the genomic sequence source.

System demonstration files:

**Demo 1: Genome annotation and corresponding reference genome FASTA**

[Download `system_file/extract_CDS_prot_based_gff3genome/text_genome_gff3_gtf_Demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/extract_CDS_prot_based_gff3genome/text_genome_gff3_gtf_Demo1.txt)

[Download `system_file/extract_CDS_prot_based_gff3genome/text_genome_fasta_Demo1.fasta`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/extract_CDS_prot_based_gff3genome/text_genome_fasta_Demo1.fasta)

Typical outputs include:

- gene nucleotide FASTA;
- transcript/mRNA FASTA;
- CDS FASTA;
- protein FASTA;

Sequence identifiers remain linked to the annotation records for traceability. AGAT-generated FASTA headers can include the feature ID, parent gene ID, chromosome/sequence ID, feature type, and selected annotation attributes.

#### Major sequence types and their biological meaning

##### Gene

Represents the genomic interval occupied by the gene.

Typical content:


$$
\text{exons}  
+  
\text{introns}  
+  
\text{UTRs}  
$$
depending on the annotation.

Suitable for:

- genomic gene analysis;
- gene structure analysis;
- genomic PCR design;
- locus-level sequence comparison.

##### Transcript / mRNA

Represents the spliced transcript reconstructed from exons.

Typical content:


$$
5'UTR  
+  
CDS  
+  
3'UTR  
$$
without introns.

Suitable for:

- transcriptome reference construction;
- transcript BLAST;
- isoform comparison;
- transcript motif analysis.

##### CDS

Represents the protein-coding nucleotide region after joining all CDS fragments.

Typical content:


$$
\text{start codon}  
+  
\text{coding codons}  
+  
\text{stop codon}  
$$
when a complete coding model is annotated.

Suitable for:

- codon analysis;
- CDS alignment;
- molecular evolution;
- protein translation;
- synonymous/nonsynonymous analysis.

##### Protein

Represents the amino-acid translation of the reconstructed CDS.

Suitable for:

- BLASTP;
- protein-family analysis;
- domain annotation;
- HMMER;
- multiple sequence alignment;
- phylogenetic analysis;
- structure prediction;
- enzyme screening.

#### Gene, transcript, CDS, and protein are different sequence layers

These outputs should not be treated as synonyms.

For a typical protein-coding eukaryotic gene:


$$
\boxed{\text{Gene genomic sequence}}  
$$
contains:


$$
\large{exons} \tiny{(5'UTR  +  CDS  +  3'UTR)}  
+ \large{ introns} 
$$
After splicing:


$$
\boxed{\text{Transcript}} = 
5'UTR  
+  
CDS  
+  
3'UTR  
$$
After extracting only coding regions:


$$
\boxed{\text{CDS}} = 
\text{coding nucleotides}  
$$
After translation:


$$
\boxed{\text{Protein}} = 
\text{amino-acid sequence translated from CDS}  
$$
Thus, the tool provides several biologically distinct representations of the same annotated gene locus.

#### Complete analysis workflow

1. **Read the reference genome FASTA**  
    Import chromosome, scaffold, or contig sequences.
    
2. **Read the GTF/GFF/GFF3 annotation**  
    Parse feature coordinates, strand information, feature types, identifiers, and parent–child relationships.
    
3. **Validate sequence identifiers**  
    Confirm that chromosome or scaffold identifiers in the first GFF/GTF column correspond to identifiers in the genome FASTA.
    
4. **Parse annotation hierarchy with AGAT**  
    Reconstruct relationships such as:


$$
\text{gene}  
\rightarrow  
\text{transcript}  
\rightarrow  
\text{exon/CDS/UTR}  
$$
5. **Select the requested sequence type**  
    Determine whether gene, transcript, CDS, protein, exon, UTR, or another feature should be extracted.
    
6. **Locate genomic coordinates**  
    Retrieve genomic positions for the requested annotation features.
    
7. **Extract genomic sequence segments**  
    Obtain nucleotide sequences from the corresponding chromosome or scaffold.
    
8. **Handle feature strand**  
    Reverse-complement negative-strand features so sequences are returned in their biological orientation. AGAT performs this automatically by default.
    
9. **Merge multipart features**  
    For CDS, UTR, or other features distributed across multiple annotation records, combine the relevant chunks according to their parent feature. AGAT performs this reconstruction for spread features by default.
    
10. **Reconstruct mature transcripts when requested**  
    Concatenate exons from the same transcript to remove introns and generate the spliced transcript sequence. AGAT documents this as exon extraction with merging.
    
11. **Reconstruct CDS sequences**  
    Concatenate CDS segments while respecting strand, transcript structure, and CDS phase.
    
12. **Translate CDS when protein output is requested**  
    Convert the reconstructed coding nucleotide sequence into amino acids using the selected codon table.
    
13. **Preserve annotation identifiers**  
    Associate each FASTA sequence with the corresponding gene, transcript, or feature ID.
    
14. **Generate feature-specific FASTA files**  
    Export the selected gene, transcript, CDS, protein, exon, or UTR sequences.
    
15. **Perform basic consistency checks**  
    Examine missing chromosomes, invalid coordinates, incomplete CDSs, unexpected stop codons, duplicated IDs, or incompatible genome/annotation files.

#### Important input consistency requirements

##### Genome and annotation must correspond to each other

The reference genome FASTA and GTF/GFF annotation must originate from compatible genome assemblies.

For example, if the annotation contains:

```text
Chr01
```

but the genome FASTA contains:

```text
>chr1
```

these identifiers may not match.

AGAT expects the annotation sequence identifiers and FASTA sequence identifiers to correspond; its extraction code warns when extracted lengths disagree with annotated spans, which can occur when the genome and annotation do not correspond or when annotation coordinates are erroneous.

Users should therefore verify:

- assembly version;
- chromosome naming;
- scaffold naming;
- sequence lengths;
- annotation release.

##### Feature hierarchy matters

Reliable extraction of transcripts, CDSs, and proteins depends on correct parent–child relationships.

A typical GFF3 hierarchy is:

```text
gene
 └── mRNA
      ├── exon
      ├── exon
      ├── CDS
      └── CDS
```

Malformed or incomplete GTF/GFF files may contain:

- missing parent records;
- duplicated identifiers;
- missing exons;
- inconsistent coordinates;
- incomplete CDS relationships.

AGAT is specifically designed to parse and standardize heterogeneous GTF/GFF annotation structures and can repair several common annotation problems.

#### Common application: constructing a species sequence dataset

For a newly assembled and annotated genome, this workflow can generate the major reference sequence sets in one consistent framework:


$$
\text{Genome FASTA}  
+  
\text{GFF3}  
$$
$$
\Downarrow  
$$
$$
\begin{aligned}  
&\text{Gene FASTA}\  
&\text{Transcript FASTA}\  
&\text{CDS FASTA}\  
&\text{Protein FASTA}  
\end{aligned}  
$$
These outputs can then support:

- genome annotation;
- ortholog identification;
- gene-family analysis;
- enzyme discovery;
- functional annotation;
- comparative genomics;
- phylogenetics;
- transcriptome analysis.

#### Common application: protein dataset generation

Protein FASTA generation follows:


$$
\text{Genome}  
\rightarrow  
\text{CDS annotation}  
\rightarrow  
\text{CDS reconstruction}  
\rightarrow  
\text{phase-aware translation}  
\rightarrow  
\text{Protein FASTA}  
$$
This is preferable to simply translating the genomic gene region because eukaryotic genes commonly contain introns and UTRs.

The correct relationship is:


$$
\text{protein}  
\leftarrow  
\text{CDS}  
$$
rather than:


$$
\text{protein}  
\leftarrow  
\text{whole gene genomic sequence}  
$$
#### Interpretation notes

This workflow extracts sequences according to existing genome annotations. It does not evaluate whether the annotation itself is biologically correct.

If a gene model contains an incorrect:

- exon boundary;
- splice site;
- strand assignment;
- CDS start;
- CDS end;
- phase;
- transcript structure;

the extracted sequence will inherit that problem.

##### Gene sequence is not transcript sequence

A genomic gene sequence generally contains introns.

Therefore:


$$
\text{gene sequence}  
\neq  
\text{mRNA sequence}  
$$
for most multi-exon eukaryotic genes.

##### Transcript sequence is not CDS sequence

A mature transcript may include untranslated regions:


$$
\text{mRNA} = 
5'UTR  
+  
CDS  
+  
3'UTR  
$$
Therefore:


$$
\text{mRNA length}  
\geq  
\text{CDS length}  
$$
for a conventional protein-coding transcript.

##### CDS sequence is not automatically a valid protein

Protein translation depends on:

- correct CDS boundaries;
- correct strand;
- correct phase;
- correct genetic code;
- completeness of the gene model.

Internal stop codons may indicate:

- annotation error;
- genome assembly error;
- frameshift;
- pseudogene;
- incomplete CDS;
- alternative genetic code.

They should not automatically be removed without biological justification.

##### Isoforms produce multiple transcript and protein sequences

One gene may contain several annotated transcripts:


$$
Gene_A  
\rightarrow  
\begin{cases}  
Transcript_{A1} \\  
Transcript_{A2} \\  
Transcript_{A3}  
\end{cases}  
$$
Each transcript can have a different:

- exon structure;
- CDS;
- protein sequence.

Therefore, transcript/CDS/protein FASTA files may contain multiple records per gene.

If downstream analysis requires one representative sequence per gene, isoform selection should be performed separately using an explicit criterion such as the longest transcript or canonical isoform.

##### Negative-strand sequences should already be biologically oriented

Users should generally not reverse-complement AGAT output again merely because the corresponding annotation has strand `-`, because AGAT already reverse-complements negative-strand features by default.


#### Required R packages and versions

Based on perl package [AGAT](https://github.com/NBISweden/AGAT).

#### Original peer-reviewed paper(s)

- [Chen et al. (2022), ImageGP: An easy-to-use data visualization web server for scientific researchers](https://doi.org/10.1002/imt2.5)




### Alpha diversity

#### Official access link

<https://www.bic.ac.cn/BIC/#/analysis?tool_type=tool&page=b'MTE0'>

#### Core function description

Alpha diversity is an ImageGP tool for quantifying **within-sample microbial diversity** from OTU, ASV, species, or other microbial feature abundance tables.

The tool is based on alpha-diversity functions implemented in `scikit-bio` and calculates one or more diversity statistics independently for each microbiome sample.

Alpha diversity answers the question:

> **How rich, diverse, even, dominant, or completely sampled is the microbial community within each individual sample?**

It does not describe how different two samples are from one another; that is the purpose of beta diversity.

Conceptually:


$$
\text{OTU/ASV abundance table}  
\rightarrow  
\text{one abundance vector per sample}  
\rightarrow  
\text{alpha-diversity metric}  
\rightarrow  
\text{one diversity value per sample}  
$$
For sample $j$, let the microbial abundance vector be:


$$
\mathbf{x}_j=(x_{1j},x_{2j},\ldots,x_{Sj})  
$$
where $x_{ij}$ is the observed count of taxon or feature $i$ in sample $j$.

The tool summarizes this abundance distribution using metrics that describe different aspects of community structure.

Depending on the selected metric, alpha diversity may quantify:

- **Observed richness** — how many taxa or features are detected;
- **Estimated richness** — how many taxa may exist after accounting for rare or unobserved taxa;
- **Diversity** — a combination of richness and abundance distribution;
- **Evenness** — how equally reads or individuals are distributed among taxa;
- **Dominance** — whether the community is dominated by one or a few abundant taxa;
- **Sampling coverage** — how completely the observed reads represent the underlying community;
- **Phylogenetic diversity** — how much evolutionary branch length is represented by taxa in the sample.

The ImageGP implementation supports a broad collection of scikit-bio alpha-diversity functions, including:

- `shannon`;
- `ace`;
- `berger_parker_d`;
- `brillouin_d`;
- `chao1`;
- `chao1_ci`;
- `dominance`;
- `doubles`;
- `enspie`;
- `esty_ci`;
- `faith_pd`;
- `fisher_alpha`;
- `gini_index`;
- `goods_coverage`;
- `heip_e`;
- `kempton_taylor_q`;
- `lladser_ci`;
- `lladser_pe`;
- `margalef`;
- `mcintosh_d`;
- `mcintosh_e`;
- `menhinick`;
- `michaelis_menten_fit`;
- `observed_otus`;
- `osd`;
- `pielou_e`;
- `robbins`;
- `simpson`;
- `simpson_e`;
- `singles`;
- `strong`.

These metrics are not interchangeable. A higher value may indicate greater diversity for one metric but greater dominance for another. Users should therefore select the index according to the biological question rather than interpreting every metric as “higher means more diverse.”

Alpha diversity is most commonly applied to:

- 16S rRNA amplicon sequencing;
- ITS amplicon sequencing;
- OTU abundance tables;
- ASV abundance tables;
- shotgun metagenomic taxonomic profiles;
- other microbial community count matrices.

Typical biological questions include:

- Does microbial richness differ between healthy and diseased groups?
- Does treatment increase within-sample microbial diversity?
- Is one habitat more dominated by a few taxa?
- Is sequencing coverage sufficient to represent most of the community?
- Are microbial communities more phylogenetically diverse under one environmental condition?

The resulting sample-level diversity values can subsequently be combined with metadata for:

- box plots;
- violin plots;
- group comparisons;
- correlation analysis;
- regression;
- longitudinal analysis.

Alpha diversity itself summarizes each sample independently and does not by itself test whether biological groups differ significantly.

#### Statistical model or algorithmic principle

Alpha-diversity metrics operate on the abundance distribution within one sample.

Let the total abundance in a sample be:


$$
N=\sum_{i=1}^{S}x_i  
$$
and the relative abundance of taxon $i$ be:


$$
p_i=\frac{x_i}{N}  
$$
where $S$ is the number of observed taxa or features with non-zero abundance.

Different alpha-diversity metrics emphasize different properties of the vector:


$$
(p_1,p_2,\ldots,p_S)  
$$
#### 1. Richness metrics

Richness measures focus primarily on the number of taxa present rather than their relative abundance distribution.

##### Observed OTUs

`observed_otus` counts the number of features with non-zero abundance:


$$
S_{obs} = 
\sum_i I(x_i>0)  
$$
where $I(\cdot)$ is an indicator function.

This is the simplest measure of observed richness.

A higher value indicates that more distinct OTUs, ASVs, species, or features were detected.

However, observed richness is strongly affected by sequencing depth.

##### Chao1

Chao1 estimates total richness using the number of rare taxa, especially singletons and doubletons.

Let:

- $S_{obs}$ = observed richness;
- $F_1$ = number of taxa observed exactly once;
- $F_2$ = number of taxa observed exactly twice.

The classical Chao1 estimator is:


$$
S_{Chao1} = 
S_{obs}  
+  
\frac{F_1^2}{2F_2}  
$$
scikit-bio uses the bias-corrected form by default:


$$
S_{Chao1} = 
S_{obs}  
+  
\frac{F_1(F_1-1)}  
{2(F_2+1)}  
$$
unless configured otherwise.

A large difference between Chao1 and observed richness suggests that additional rare taxa may remain unsampled.

##### ACE

ACE stands for **Abundance-based Coverage Estimator**.

It divides taxa into rare and abundant groups and uses the frequency structure of rare taxa to estimate the number of unobserved taxa.

The scikit-bio implementation uses a default rare-abundance threshold of 10 individuals.

ACE is therefore particularly influenced by low-abundance community members.

##### Margalef richness

Margalef's index adjusts observed richness according to total sample size:


$$
D_{Margalef} = 
\frac{S-1}{\ln N}  
$$
It describes richness relative to the number of observed individuals or reads.

##### Menhinick richness

Menhinick's index similarly adjusts richness for total abundance:


$$
D_{Menhinick} = 
\frac{S}{\sqrt{N}}  
$$
##### Fisher's alpha

`fisher_alpha` estimates the alpha parameter of Fisher's log-series model.

It is a richness-oriented metric that accounts for both observed species number and sample abundance.

##### Michaelis–Menten richness estimate

`michaelis_menten_fit` estimates asymptotic richness by fitting a Michaelis–Menten-type accumulation model.

Conceptually:


$$
S(n) = 
\frac{S_{max}n}{B+n}  
$$
where $S_{max}$ represents estimated asymptotic richness.

#### 2. Shannon diversity

Shannon diversity combines richness and evenness.

It is defined as:


$$
H = 
-\sum_{i=1}^{S}  
p_i\ln p_i  
$$
A community generally has a larger Shannon value when:

- more taxa are present;
- abundances are distributed more evenly among taxa.

For example:

```text
Community A: 25, 25, 25, 25
Community B: 97, 1, 1, 1
```

both communities contain four taxa, but Community A has greater Shannon diversity because its abundance distribution is more even.

Shannon diversity is therefore more informative than observed richness alone when both richness and abundance balance are biologically relevant.

#### 3. Simpson-family metrics

Simpson-based metrics emphasize abundant taxa more strongly than Shannon diversity.

##### Simpson dominance

scikit-bio's `dominance` implements Simpson's dominance index:


$$
D = \sum_{i=1}^{S}p_i^2  
$$
A larger $D$ means that abundance is concentrated among fewer taxa and therefore indicates **greater dominance**, not greater diversity.

##### Simpson diversity

`simpson` is generally expressed as:


$$
1-D  
$$
Thus, larger values correspond to greater diversity.

Users should distinguish carefully between:


$$
D  
$$
and:


$$
1-D  
$$
because their interpretation is reversed.

##### ENS PIE

`enspie` represents the effective number of species derived from the probability of interspecific encounter and is equivalent to inverse Simpson:


$$
ENS_{PIE} = 
\frac{1}{\sum_i p_i^2}  
$$
It can be interpreted as the effective number of equally abundant taxa that would generate the observed Simpson diversity.

##### Simpson evenness

`simpson_e` scales Simpson-related diversity relative to observed richness and is intended to describe abundance evenness.

#### 4. Dominance metrics

##### Berger–Parker dominance

The Berger–Parker dominance index is:


$$
d = \frac{n_{max}}{N}  
$$
where $n_{max}$ is the abundance of the most abundant taxon.

It therefore answers:

> What fraction of the community is represented by the single most abundant taxon?

A value close to 1 indicates strong dominance by one taxon.

A smaller value indicates that no single taxon dominates the community.

##### McIntosh dominance

`mcintosh_d` measures dominance using the Euclidean structure of taxon counts.

It gives another representation of how strongly abundance is concentrated among taxa.

##### Strong dominance

`strong` calculates Strong's dominance index, another measure of dominance structure within the community.

Dominance metrics should not be interpreted using the rule “larger = more diverse.”

#### 5. Evenness metrics

Evenness describes how evenly abundance is distributed among the taxa detected in a sample.

##### Pielou's evenness

Pielou's evenness is based on Shannon diversity:


$$
J = 
\frac{H}  
{\ln S}  
$$
where:

- $H$ is Shannon diversity;
- $S$ is observed richness.

Its typical range is:


$$
0\leq J\leq1  
$$
A value approaching 1 indicates that taxa have similar abundances.

A smaller value indicates stronger abundance imbalance.

##### Heip's evenness

Heip's evenness is:


$$
E_{Heip} = 
\frac{e^H-1}  
{S-1}  
$$
where $H$ is Shannon diversity and $S$ is observed richness.

##### McIntosh evenness

`mcintosh_e` evaluates evenness using the geometry of the abundance distribution.

##### Simpson evenness

`simpson_e` describes evenness derived from Simpson diversity.

Different evenness indices have different sensitivities to dominant and rare taxa, so values from different metrics should not be compared as though they were on the same scale.

#### 6. Sampling coverage and rare-taxon metrics

##### Singletons

`singles` returns the number of taxa observed exactly once:


$$
F_1 = 
|i:x_i=1|  
$$
scikit-bio defines this as the count of single-occurrence taxa.

A large number of singletons can indicate:

- high richness;
- insufficient sampling;
- sequencing noise;
- rare biological taxa.

Interpretation therefore depends on upstream sequencing and denoising quality.

##### Doubletons

`doubles` returns the number of taxa observed exactly twice:


$$
F_2 = |i:x_i=2|  
$$
Singleton and doubleton counts are used by several richness estimators, including Chao1.

##### Good's coverage

Good's coverage estimates the proportion of the underlying community represented by the observed sample:


$$
C = 
1-\frac{F_1}{N}  
$$
where:

- $F_1$ is the number of singleton taxa;
- $N$ is total abundance.

A value approaching 1 suggests that most of the sampled population is represented by taxa already observed.

For example:


$$
C=0.99  
$$
indicates high estimated sampling coverage.

However, high Good's coverage does not imply that all biological diversity has been recovered.

##### Robbins estimator

`robbins` provides another estimator related to the probability of observing previously unseen taxa.

##### Lladser estimators

`lladser_pe` estimates conditional uncovered probability, whereas `lladser_ci` provides a confidence interval for related unseen-species probability estimates. The scikit-bio implementation notes that `lladser_pe` can return `NaN` when an estimate cannot be computed from the available data.

##### Esty's confidence interval

`esty_ci` estimates a confidence interval related to the probability of observing new taxa with additional sampling.

These metrics are better interpreted as **coverage or unseen-diversity estimators** than as conventional diversity indices.

#### 7. Other diversity and distribution indices

##### Brillouin diversity

`brillouin_d` calculates Brillouin's diversity index.

It is related conceptually to Shannon diversity but derives directly from the combinatorial arrangement of observed counts.

##### Kempton–Taylor Q

`kempton_taylor_q` emphasizes the slope of the middle portion of the abundance distribution and is designed to reduce sensitivity to both extremely rare and extremely abundant taxa.

##### Gini index

`gini_index` quantifies inequality in the abundance distribution.

A high Gini coefficient indicates that abundance is concentrated among relatively few taxa.

A low value indicates a more even distribution.

Therefore, for the Gini index:


$$
\text{higher value}  
\Rightarrow  
\text{greater abundance inequality}  
$$
rather than greater alpha diversity.

##### OSD

`osd` returns a collection of basic richness information related to observed taxa, singletons, and doubletons.

It is primarily a summary statistic rather than a standalone ecological diversity concept.

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to quantify within-sample microbial community richness, diversity, evenness, dominance, or sampling coverage.

Typical applications include:

- comparing microbial richness among treatments;
- evaluating whether disease is associated with reduced microbial diversity;
- comparing microbial community evenness among habitats;
- identifying samples dominated by one or a few taxa;
- estimating unobserved taxon richness;
- evaluating sequencing coverage;
- comparing within-sample phylogenetic diversity;
- generating sample-level diversity metrics for downstream statistical analysis.

The standard input is a microbial abundance table.

Typical feature types include:

- OTUs;
- ASVs;
- species;
- genera;
- other microbial taxa.

Accepted input format:

- **TXT/TSV** — Tab-delimited feature-count matrix.

For most metrics, the input should represent **non-negative abundance counts** rather than arbitrary transformed values, because many richness and coverage estimators explicitly depend on singletons, doubletons, and total observed counts.

System demonstration file:

**Demo 1: OTU abundance table**

[Download `system_file/Bugbase/otutab.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Bugbase/otutab.txt)

The main output is a sample-level alpha-diversity table.

For example:

```text
Sample    Shannon    Chao1    Observed_OTUs    Pielou_E
S1        4.21       326.4    298              0.74
S2        3.87       281.3    254              0.70
S3        4.65       401.7    361              0.79
```



These outputs can subsequently be combined with sample metadata for group comparison and visualization.

#### Key biological and analytical parameter

- **Alpha diversity type** — Select one or more alpha-diversity metrics to calculate independently for each sample.

  Available metrics include:

```text
shannon
ace
berger_parker_d
brillouin_d
chao1
chao1_ci
dominance
doubles
enspie
esty_ci
faith_pd
fisher_alpha
gini_index
goods_coverage
heip_e
kempton_taylor_q
lladser_ci
lladser_pe
margalef
mcintosh_d
mcintosh_e
menhinick
michaelis_menten_fit
observed_otus
osd
pielou_e
robbins
simpson
simpson_e
singles
strong
```

The selected metric determines which ecological property is quantified.


#### Recommended core metrics

For routine microbiome analysis, several complementary metrics can be selected together.

##### Observed richness

Use:

```text
observed_otus
```

Question answered:

> How many microbial features were directly detected?

##### Estimated richness

Use:

```text
chao1
```

or:

```text
ace
```

Question answered:

> How many taxa may exist after accounting for rare or potentially unobserved taxa?

##### Richness + evenness

Use:

```text
shannon
```

Question answered:

> How diverse is the community when both richness and abundance balance are considered?

##### Dominant-taxon-sensitive diversity

Use:

```text
simpson
```

Question answered:

> How diverse is the community while giving greater weight to abundant taxa?

##### Evenness

Use:

```text
pielou_e
```

Question answered:

> How evenly are reads distributed among observed taxa?

##### Sampling coverage

Use:

```text
goods_coverage
```

Question answered:

> How completely does the sequencing sample represent the community?


#### Complete analysis workflow

1. **Read the microbial feature table**  
    Import OTU, ASV, species, genus, or other microbial feature abundances.
    
2. **Validate sample and feature structure**  
    Check sample names, feature identifiers, missing values, negative values, and numerical formatting.
    
3. **Determine feature orientation**  
    Ensure that microbial features and samples occupy the expected rows and columns.
    
4. **Check input abundance type**  
    Determine whether the selected alpha-diversity metric requires raw or integer-like counts.
    
5. **Evaluate sequencing-depth comparability**  
    Examine whether samples have strongly different total counts.
    
6. **Apply appropriate sequencing-depth standardization when required**  
    For richness-sensitive comparisons, use an appropriate sampling-depth strategy before calculating diversity rather than assuming that all indices are inherently depth independent.
    
7. **Select alpha-diversity metrics**  
    Choose richness, diversity, evenness, dominance, coverage, or phylogenetic metrics according to the biological objective.
    
8. **Extract one abundance vector per sample**  
    Represent each sample as:
    


$$
\mathbf{x}_s=(x_1,x_2,\ldots,x_p)  
$$
9. **Calculate alpha diversity independently for every sample**  
    Apply the selected scikit-bio function to each sample vector. scikit-bio's `alpha_diversity` driver likewise computes a selected alpha metric for one or multiple samples.
    
10. **Supply phylogenetic information when required**  
    For Faith's PD, additionally provide a compatible rooted phylogenetic tree and matching taxon identifiers.
    
11. **Generate the sample-level diversity table**  
    Store one result per sample for each selected metric.
    
12. **Merge with sample metadata when available**  
    Associate alpha-diversity values with treatment, disease, habitat, genotype, time point, or other biological variables.
    
13. **Visualize diversity distributions**  
    Use box plots, violin plots, scatter plots, or other appropriate graphics.
    
14. **Perform downstream statistical comparisons separately**  
    Use appropriate statistical methods to evaluate whether alpha diversity differs among biological groups.

#### Sequencing depth and normalization

Alpha diversity is strongly affected by sampling effort, especially richness-based metrics.

Suppose two biologically identical communities are sequenced at:


$$
10,000  
$$
and:


$$
1,000,000  
$$
reads.

The deeper-sequenced sample has a greater opportunity to detect rare taxa and may therefore show higher:

- observed OTUs;
- Chao1;
- ACE;
- singleton counts;
- other richness-related statistics.

Thus:


$$
\text{observed richness} = 
f(\text{biological richness},\text{sampling depth})  
$$
rather than biological richness alone.

For comparisons among samples, users should therefore consider:

- sequencing-depth distribution;
- rarefaction or another defensible count standardization strategy;
- removal of extremely low-depth samples;
- consistent preprocessing across all samples.

Relative-abundance normalization alone is **not appropriate for metrics that depend on singleton and doubleton counts**, because converting counts to fractions destroys their original frequency interpretation.

For example, Chao1 depends explicitly on:


$$
F_1  
$$
and:


$$
F_2  
$$
so raw count structure is biologically and statistically important.

#### Alpha diversity versus beta diversity

Alpha diversity describes diversity **within** one sample:


$$
\alpha = 
\text{within-sample diversity}  
$$
For example:

```text
Sample A → Shannon = 4.2
Sample B → Shannon = 3.1
```

Beta diversity instead describes differences **between** samples:


$$
\beta = 
\text{between-sample dissimilarity}  
$$
using metrics such as:

- Bray–Curtis;
- Jaccard;
- UniFrac.

Therefore:


$$
\text{Alpha diversity}  
\rightarrow  
\text{How diverse is each sample?}  
$$
whereas:


$$
\text{Beta diversity}  
\rightarrow  
\text{How different are the samples?}  
$$
Alpha diversity alone cannot reveal which microbial taxa are responsible for differences between samples.

#### Interpretation notes

Alpha diversity compresses a complex microbial community into one numerical summary.

This is useful for comparison but necessarily loses taxonomic detail.

Two samples can have identical Shannon diversity while containing completely different microorganisms.

Therefore:


$$
\text{similar alpha diversity}  
\not\Rightarrow  
\text{similar community composition}  
$$
##### Higher values do not always mean greater diversity

Interpretation depends on the selected metric.

For example:

- higher `shannon` → generally greater diversity;
    
- higher `simpson` → generally greater diversity;
    
- higher `observed_otus` → greater observed richness;
    
- higher `pielou_e` → greater evenness;
    
- higher `goods_coverage` → greater sampling coverage;
    
- higher `dominance` → greater dominance and therefore typically lower diversity;
    
- higher `berger_parker_d` → greater dominance;
    
- higher `gini_index` → greater abundance inequality.
    

Metric-specific interpretation should therefore always be reported.

##### Richness estimators are especially sensitive to rare taxa

Chao1 and ACE depend strongly on low-frequency observations.

These may represent:

- true rare microorganisms;
- sequencing errors;
- PCR artifacts;
- contaminating sequences;
- residual denoising artifacts.

Upstream quality control therefore directly affects richness estimates.

##### Alpha diversity does not identify differential taxa

A significant Shannon difference tells users that within-sample diversity differs between groups.

It does not identify:

- which taxa increased;
- which taxa decreased;
- which pathways changed.

Differential abundance, LEfSe, compositional analysis, or other feature-level methods are needed for those questions.

##### Statistical comparison is downstream of diversity calculation

Alpha-diversity calculation itself generally produces one number per sample.

For example:


$$
H_1,H_2,\ldots,H_n  
$$
Testing whether groups differ is a separate statistical question.

Depending on the design, users may apply:

- Wilcoxon rank-sum test;
- Kruskal–Wallis test;
- linear models;
- mixed-effects models;
- regression.

The statistical method should match the experimental design.


#### Required R packages and versions

Pure python scripts with [scikit-bio](https://scikit.bio/index.html).

#### Original peer-reviewed paper(s)

- [Chen et al. (2022), ImageGP: An easy-to-use data visualization web server for scientific researchers](https://doi.org/10.1002/imt2.5)



## Interactive visualization tools

### Circle Phylogenetic tree view

#### Official access link

[https://www.bic.ac.cn/BIC/#/phylogenetic_tree_view](https://www.bic.ac.cn/BIC/#/phylogenetic_tree_view)

#### Core function description

Circle Phylogenetic Tree View is an ImageGP tool for visualizing a user-provided phylogenetic tree together with multidimensional biological annotations in a circular layout based on Javascript.

The tool reads a phylogenetic tree in Newick format and arranges its tips around a circle. A corresponding annotation matrix can then be mapped to tree tips according to matching sequence, gene, protein, species, strain, OTU, ASV, or other feature identifiers.

Conceptually:


$$
\text{Newick tree}  
+  
\text{annotation matrix}  
\rightarrow  
\text{tip-ID matching}  
\rightarrow  
\text{circular phylogenetic tree}  
+  
\text{multi-track annotations}  
$$
The tree topology provides the evolutionary or similarity-based framework, while annotation tracks provide additional biological information for each terminal node.

The workflow supports flexible visual encoding of phylogenetic and biological properties, including:

- branch colors;
- tip or node colors;
- tip labels;
- categorical annotation colors;
- continuous annotation gradients;
- bar-plot tracks;
- heatmap tracks;
- sequence information;
- amino-acid or nucleotide variation;
- protein-domain architecture;
- other node-associated quantitative or categorical attributes.

This allows phylogenetic relationships and multiple layers of biological information to be examined in a single integrated figure.

Typical quantitative annotation variables include:

- species abundance;
- OTU or ASV abundance;
- gene-expression level;
- transcript abundance;
- protein abundance;
- metabolite abundance;
- gene length;
- protein length;
- GC content;
- copy number;
- enzyme activity;
- phenotype measurements;
- environmental variables.

Typical categorical annotations include:

- taxonomy;
- species group;
- gene family;
- treatment;
- habitat;
- host;
- functional category;
- enzyme class;
- protein subfamily;
- phenotype;
- experimental group.

The circular layout is particularly useful for large phylogenetic trees because the available plotting space is distributed around the full circumference. Multiple annotation rings can be added outside the tree without requiring an excessively tall figure.

For example:


$$
\text{Tree}  
\rightarrow  
\text{taxonomy color}  
\rightarrow  
\text{abundance bar}  
\rightarrow  
\text{expression heatmap}  
\rightarrow  
\text{protein domains}  
$$
can be displayed as successive annotation tracks around the tree.

The tool is primarily a visualization tool. It does not infer a phylogenetic tree from sequences unless another upstream workflow is used, and it does not test whether an annotation is statistically associated with a clade.

#### Algorithmic principle

The input Newick tree defines the hierarchical relationships among terminal nodes.

Let the tree contain tips:


$$
T={t_1,t_2,\ldots,t_n}  
$$
and let the annotation matrix contain identifiers:


$$
A={a_1,a_2,\ldots,a_m}  
$$
Annotations are mapped by identifier matching:


$$
t_i \leftrightarrow a_j  
$$
when the tree-tip identifier and annotation identifier correspond.

For a quantitative annotation variable $x$, each tip may be associated with:


$$
x_i  
$$
which can be represented graphically using:

- bar length;
- heatmap color;
- symbol size;
- another continuous visual scale.

For a categorical annotation $c_i$, the category can be encoded using:

- branch color;
- tip color;
- symbol shape;
- annotation-block color.

The circular layout transforms the ordered tree tips into angular positions around the circumference.

For $n$ terminal nodes, the approximate angular interval between neighboring tips is:


$$
\Delta\theta=\frac{2\pi}{n}  
$$
while the radial coordinate represents the tree structure and, when branch lengths are used, evolutionary or distance information.

Changing the circular layout does not alter tree topology.

#### Input data and biological objective

Use this workflow when the biological objective is to integrate phylogenetic relationships with multiple layers of feature-level annotation.

The workflow typically requires:

1. a phylogenetic tree in Newick format;
2. an optional annotation matrix with identifiers corresponding to tree tips.

Typical tree sources include:

- nucleotide sequence phylogenies;
- protein phylogenies;
- gene-family trees;
- species trees;
- microbial taxonomic trees;
- OTU or ASV phylogenies;
- enzyme-family phylogenies.

Accepted tree format:

- **Newick** — tree topology with optional branch lengths and internal-node information.


**Demo1: A simple evolutionary tree**
- [Download `system_file/Circle_Phylogenetic_tree_view/Demo1.newick`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Circle_Phylogenetic_tree_view/Demo1.newickt)
- [Download `system_file/Circle_Phylogenetic_tree_view/Demo1.branchstyle.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Circle_Phylogenetic_tree_view/Demo1.branchstyle.txt)
- [Download `system_file/Circle_Phylogenetic_tree_view/Demo1.annotationmatrix.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Circle_Phylogenetic_tree_view/Demo1.annotationmatrix.txt)

**Demo2: A complex evolutionary tree**
- [Download `system_file/Circle_Phylogenetic_tree_view/Demo2.newick`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Circle_Phylogenetic_tree_view/Demo2.newickt)
- [Download `system_file/Circle_Phylogenetic_tree_view/Demo2.branchstyle.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Circle_Phylogenetic_tree_view/Demo2.branchstyle.txt)
- [Download `system_file/Circle_Phylogenetic_tree_view/Demo3.annotationmatrix.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Circle_Phylogenetic_tree_view/Demo3.annotationmatrix.txt)


A simple example is:

```text
((A:0.1,B:0.1):0.2,(C:0.15,D:0.15):0.15);
```

The annotation matrix may contain one or more variables:

```text
ID      Group      Abundance      Expression      Length
A       Clade1     12.5           3.2             417
B       Clade1      8.4           5.6             398
C       Clade2     22.1           1.4             512
D       Clade2     18.7           2.8             489
```

The `ID` column is used to associate annotation records with tree tips.

#### Annotation layers

##### Branch colors

Branches can be colored to emphasize predefined clades, evolutionary groups, taxonomic categories, or other biological classifications.

For example:


$$
\text{branch color}  
\rightarrow  
\text{gene family or taxonomic clade}  
$$
Branch color is a visual annotation and does not itself establish statistical support for the clade.

##### Tip or node colors

Terminal nodes can be colored according to categorical or quantitative attributes.

Examples include:

- species;
- taxonomy;
- treatment;
- functional group;
- phenotype;
- protein family.

Tip colors are particularly useful for rapidly identifying whether related sequences share the same annotation.

##### Bar-plot annotations

Quantitative values can be displayed as bars extending outward from each tree tip.

Examples include:

- microbial abundance;
- gene-expression level;
- gene length;
- protein length;
- enzyme activity;
- copy number.

For tip $i$ with value $x_i$, bar length is proportional to the plotted value:


$$
L_i \propto x_i  
$$
Multiple bar tracks can be displayed when several quantitative variables are available.

##### Heatmap annotations

A matrix of quantitative or categorical attributes can be displayed as one or more concentric heatmap rings.

For example:


$$
X=  
\begin{bmatrix}  
x_{11} & x_{12} & \cdots & x_{1p} \\  
x_{21} & x_{22} & \cdots & x_{2p} \\  
\vdots & \vdots & \ddots & \vdots \\  
x_{n1} & x_{n2} & \cdots & x_{np}  
\end{bmatrix}  
$$
where rows correspond to tree tips and columns correspond to samples, conditions, traits, or molecular measurements.

Typical applications include:

- species abundance across samples;
- gene expression across tissues;
- protein abundance across treatments;
- metabolite abundance;
- phenotype scores.

Heatmaps are especially useful for detecting whether phylogenetically related nodes show similar quantitative patterns.


#### Complete analysis workflow

1. **Read the Newick tree**  
    Parse tree topology, tip labels, branch lengths, and internal-node information.
    
2. **Validate tree-tip identifiers**  
    Confirm that terminal-node labels are unique and suitable for annotation matching.
    
3. **Read the annotation matrix**  
    Import categorical, quantitative, sequence, or domain-related annotations.
    
4. **Match annotation IDs to tree tips**  
    Associate each annotation record with its corresponding terminal node.
    
5. **Identify unmatched records**  
    Report or ignore annotations whose IDs cannot be mapped to the tree, according to workflow settings.
    
6. **Construct the circular tree layout**  
    Arrange terminal nodes around the circumference while preserving tree topology.
    
7. **Render tree branches**  
    Display topology and branch lengths when provided.
    
8. **Apply branch annotations**  
    Assign branch colors or styles according to user-defined information.
    
9. **Apply node annotations**  
    Map colors, labels, or symbols to terminal or internal nodes.
    
10. **Add bar-plot tracks**  
    Display quantitative feature values as radial bars.
    
11. **Add heatmap tracks**  
    Map one or more annotation matrix columns to concentric heatmap rings.
    
12. **Adjust annotation order and display settings**  
    Control track order, label visibility, annotation width, and color assignment.
    
13. **Generate the integrated phylogenetic visualization**  
    Combine tree structure and all selected annotation tracks in one figure.
    

#### Interpretation notes

The tree provides the structural framework for displaying annotations. Annotation values do not influence the topology unless they were used during the original tree-construction process.

Therefore:


$$
\text{visual co-localization on a tree}  
\neq  
\text{statistical association}  
$$
For example, if one clade appears to have higher expression, the tree visualization can reveal the pattern but does not itself test whether expression differs significantly among clades.

Likewise:


$$
\text{similar domain architecture}  
\neq  
\text{proof of identical biological function}  
$$
and:


$$
\text{similar abundance pattern}  
\neq  
\text{proof of ecological interaction}  
$$
Branch length should only be interpreted quantitatively when the Newick tree contains meaningful branch-length information.

The ordering of tips around a circular tree can often be rotated around internal nodes without changing topology. Adjacent visual positions therefore should not automatically be interpreted as stronger evolutionary relatedness unless they share a more recent common ancestor.

Annotation IDs must match tree-tip IDs consistently. Differences caused by:

- prefixes;
- suffixes;
- version numbers;
- whitespace;
- inconsistent gene names;

can lead to missing annotations.

For quantitative tracks, users should consider whether transformations such as:

- log transformation;
- relative abundance;
- z-score scaling;

are appropriate before plotting, especially when values span several orders of magnitude.


---

### Horizontal Phylogenetic tree view

#### Official access link

[https://www.bic.ac.cn/BIC/#/HorizontalTree](https://www.bic.ac.cn/BIC/#/HorizontalTree)

#### Core function description

Horizontal Phylogenetic Tree View is an ImageGP tool for visualizing a user-provided phylogenetic tree together with multidimensional biological annotations in a horizontal layout based on Javascript.

The tool reads a phylogenetic tree in Newick format and arranges its tips around a circle. A corresponding annotation matrix can then be mapped to tree tips according to matching sequence, gene, protein, species, strain, OTU, ASV, or other feature identifiers.

Conceptually:


$$
\text{Newick tree}  
+  
\text{annotation matrix}  
\rightarrow  
\text{tip-ID matching}  
\rightarrow  
\text{circular phylogenetic tree}  
+  
\text{multi-track annotations}  
$$
The tree topology provides the evolutionary or similarity-based framework, while annotation tracks provide additional biological information for each terminal node.

The workflow supports flexible visual encoding of phylogenetic and biological properties, including:

- branch colors;
- tip or node colors;
- tip labels;
- categorical annotation colors;
- continuous annotation gradients;
- bar-plot tracks;
- heatmap tracks;
- sequence information;
- amino-acid or nucleotide variation;
- protein-domain architecture;
- other node-associated quantitative or categorical attributes.

This allows phylogenetic relationships and multiple layers of biological information to be examined in a single integrated figure.

Typical quantitative annotation variables include:

- species abundance;
- OTU or ASV abundance;
- gene-expression level;
- transcript abundance;
- protein abundance;
- metabolite abundance;
- gene length;
- protein length;
- GC content;
- copy number;
- enzyme activity;
- phenotype measurements;
- environmental variables.

Typical categorical annotations include:

- taxonomy;
- species group;
- gene family;
- treatment;
- habitat;
- host;
- functional category;
- enzyme class;
- protein subfamily;
- phenotype;
- experimental group.

 Multiple annotation can be added right the tree.

For example:


$$
\text{Tree}  
\rightarrow  
\text{taxonomy color}  
\rightarrow  
\text{abundance bar}  
\rightarrow  
\text{expression heatmap}  
\rightarrow  
\text{protein domains}  
$$
can be displayed as successive annotation tracks around the tree.

The tool is primarily a visualization tool. It does not infer a phylogenetic tree from sequences unless another upstream workflow is used, and it does not test whether an annotation is statistically associated with a clade.

#### Algorithmic principle

The input Newick tree defines the hierarchical relationships among terminal nodes.

Let the tree contain tips:


$$
T={t_1,t_2,\ldots,t_n}  
$$
and let the annotation matrix contain identifiers:


$$
A={a_1,a_2,\ldots,a_m}  
$$
Annotations are mapped by identifier matching:


$$
t_i \leftrightarrow a_j  
$$
when the tree-tip identifier and annotation identifier correspond.

For a quantitative annotation variable $x$, each tip may be associated with:


$$
x_i  
$$
which can be represented graphically using:

- bar length;
- heatmap color;
- symbol size;
- another continuous visual scale.

For a categorical annotation $c_i$, the category can be encoded using:

- branch color;
- tip color;
- symbol shape;
- annotation-block color.

#### Input data and biological objective

Use this workflow when the biological objective is to integrate phylogenetic relationships with multiple layers of feature-level annotation.

The workflow typically requires:

1. a phylogenetic tree in Newick format;
2. an optional annotation matrix with identifiers corresponding to tree tips.

Typical tree sources include:

- nucleotide sequence phylogenies;
- protein phylogenies;
- gene-family trees;
- species trees;
- microbial taxonomic trees;
- OTU or ASV phylogenies;
- enzyme-family phylogenies.

Accepted tree format:

- **Newick** — tree topology with optional branch lengths and internal-node information.


**Demo1: A simple evolutionary tree**
- [Download `system_file/Horizontal_Phylogenetic_tree_view/Demo1.newick`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Horizontal_Phylogenetic_tree_view/Demo1.newickt)
- [Download `system_file/Horizontal_Phylogenetic_tree_view/Demo1.branchstyle.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Horizontal_Phylogenetic_tree_view/Demo1.branchstyle.txt)
- [Download `system_file/Horizontal_Phylogenetic_tree_view/Demo1.annotationmatrix.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Horizontal_Phylogenetic_tree_view/Demo1.annotationmatrix.txt)
- [Download `system_file/Horizontal_Phylogenetic_tree_view/Demo1.protein_domain.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Horizontal_Phylogenetic_tree_view/Demo1.protein_domain.txt)
- [Download `system_file/Horizontal_Phylogenetic_tree_view/Demo1.multiple_sequence_align.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Horizontal_Phylogenetic_tree_view/Demo1.multiple_sequence_align.txtt)

**Demo2: A complex evolutionary tree**
- [Download `system_file/Horizontal_Phylogenetic_tree_view/Demo2.newick`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Horizontal_Phylogenetic_tree_view/Demo2.newickt)
- [Download `system_file/Horizontal_Phylogenetic_tree_view/Demo2.branchstyle.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Horizontal_Phylogenetic_tree_view/Demo2.branchstyle.txt)
- [Download `system_file/Horizontal_Phylogenetic_tree_view/Demo3.annotationmatrix.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/Horizontal_Phylogenetic_tree_view/Demo3.annotationmatrix.txt)


A simple example is:

```text
((A:0.1,B:0.1):0.2,(C:0.15,D:0.15):0.15);
```

The annotation matrix may contain one or more variables:

```text
ID      Group      Abundance      Expression      Length
A       Clade1     12.5           3.2             417
B       Clade1      8.4           5.6             398
C       Clade2     22.1           1.4             512
D       Clade2     18.7           2.8             489
```

The `ID` column is used to associate annotation records with tree tips.

#### Annotation layers

##### Branch colors

Branches can be colored to emphasize predefined clades, evolutionary groups, taxonomic categories, or other biological classifications.

For example:


$$
\text{branch color}  
\rightarrow  
\text{gene family or taxonomic clade}  
$$
Branch color is a visual annotation and does not itself establish statistical support for the clade.

##### Tip or node colors

Terminal nodes can be colored according to categorical or quantitative attributes.

Examples include:

- species;
- taxonomy;
- treatment;
- functional group;
- phenotype;
- protein family.

Tip colors are particularly useful for rapidly identifying whether related sequences share the same annotation.

##### Bar-plot annotations

Quantitative values can be displayed as bars extending outward from each tree tip.

Examples include:

- microbial abundance;
- gene-expression level;
- gene length;
- protein length;
- enzyme activity;
- copy number.

For tip $i$ with value $x_i$, bar length is proportional to the plotted value:


$$
L_i \propto x_i  
$$
Multiple bar tracks can be displayed when several quantitative variables are available.

##### Heatmap annotations

A matrix of quantitative or categorical attributes can be displayed as one or more concentric heatmap rings.

For example:


$$
X=  
\begin{bmatrix}  
x_{11} & x_{12} & \cdots & x_{1p} \\  
x_{21} & x_{22} & \cdots & x_{2p} \\  
\vdots & \vdots & \ddots & \vdots \\  
x_{n1} & x_{n2} & \cdots & x_{np}  
\end{bmatrix}  
$$
where rows correspond to tree tips and columns correspond to samples, conditions, traits, or molecular measurements.

Typical applications include:

- species abundance across samples;
- gene expression across tissues;
- protein abundance across treatments;
- metabolite abundance;
- phenotype scores.

Heatmaps are especially useful for detecting whether phylogenetically related nodes show similar quantitative patterns.

##### Sequence information

Aligned nucleotide or amino-acid information can be displayed beside the tree when supported.

This can be used to examine:

- conserved residues;
- substitutions;
- mutation sites;
- motif differences;
- diagnostic positions.

The combination:


$$
\text{phylogenetic tree}  
+  
\text{sequence variation}  
$$
helps users connect sequence-level changes with evolutionary relationships.

##### Protein-domain information

Protein-domain architectures can be displayed as annotation tracks associated with individual protein tips.

For example:

```text
Protein A    [Domain1]----[Domain2]------[Domain3]
Protein B    [Domain1]--------[Domain3]
Protein C    [Domain1]----[Domain2]------[Domain4]
```

This allows users to inspect:

- domain gain or loss;
- domain duplication;
- domain rearrangement;
- lineage-specific domain architecture;
- correspondence between phylogenetic groups and protein structure.

Protein domains may represent Pfam, InterPro, SMART, CDD, or other domain annotations supplied by the user.

#### Complete analysis workflow

1. **Read the Newick tree**  
    Parse tree topology, tip labels, branch lengths, and internal-node information.
    
2. **Validate tree-tip identifiers**  
    Confirm that terminal-node labels are unique and suitable for annotation matching.
    
3. **Read the annotation matrix**  
    Import categorical, quantitative, sequence, or domain-related annotations.
    
4. **Match annotation IDs to tree tips**  
    Associate each annotation record with its corresponding terminal node.
    
5. **Identify unmatched records**  
    Report or ignore annotations whose IDs cannot be mapped to the tree, according to workflow settings.
    
6. **Construct the circular tree layout**  
    Arrange terminal nodes around the circumference while preserving tree topology.
    
7. **Render tree branches**  
    Display topology and branch lengths when provided.
    
8. **Apply branch annotations**  
    Assign branch colors or styles according to user-defined information.
    
9. **Apply node annotations**  
    Map colors, labels, or symbols to terminal or internal nodes.
    
10. **Add bar-plot tracks**  
    Display quantitative feature values as radial bars.
    
11. **Add heatmap tracks**  
    Map one or more annotation matrix columns to concentric heatmap rings.
    
12. **Add sequence information when supplied**  
    Display selected nucleotide or amino-acid states associated with tree tips.
    
13. **Add protein-domain architecture when supplied**  
    Show domain positions, lengths, and types alongside corresponding proteins.
    
14. **Adjust annotation order and display settings**  
    Control track order, label visibility, annotation width, and color assignment.
    
15. **Generate the integrated phylogenetic visualization**  
    Combine tree structure and all selected annotation tracks in one figure.
    

#### Interpretation notes

The tree provides the structural framework for displaying annotations. Annotation values do not influence the topology unless they were used during the original tree-construction process.

Therefore:


$$
\text{visual co-localization on a tree}  
\neq  
\text{statistical association}  
$$
For example, if one clade appears to have higher expression, the tree visualization can reveal the pattern but does not itself test whether expression differs significantly among clades.

Likewise:


$$
\text{similar domain architecture}  
\neq  
\text{proof of identical biological function}  
$$
and:


$$
\text{similar abundance pattern}  
\neq  
\text{proof of ecological interaction}  
$$
Branch length should only be interpreted quantitatively when the Newick tree contains meaningful branch-length information.

The ordering of tips around a circular tree can often be rotated around internal nodes without changing topology. Adjacent visual positions therefore should not automatically be interpreted as stronger evolutionary relatedness unless they share a more recent common ancestor.

Annotation IDs must match tree-tip IDs consistently. Differences caused by:

- prefixes;
- suffixes;
- version numbers;
- whitespace;
- inconsistent gene names;

can lead to missing annotations.

For quantitative tracks, users should consider whether transformations such as:

- log transformation;
- relative abundance;
- z-score scaling;

are appropriate before plotting, especially when values span several orders of magnitude.




### World/China map

#### Official access link

[https://www.bic.ac.cn/BIC/#/map](https://www.bic.ac.cn/BIC/#/map)

#### Core function description

World/China Map is an ImageGP tool for visualizing geographically associated biological, biomedical, ecological, environmental, or other quantitative data on a world or China map.

The workflow associates user-provided attribute values with geographic locations and displays those values using spatial visual encodings such as:

- **point size** for location-specific quantitative measurements;
- **point color** for quantitative or categorical attributes;
- **region fill color** for country-, province-, or administrative-region-level measurements.

Conceptually:


$$
\text{Geographic location}  
+  
\text{attribute value}  
\rightarrow  
\text{spatial mapping}  
\rightarrow  
\text{map visualization}  
$$
Two major visualization strategies are supported.

**Point-based map**

Geographic observations are represented by points placed at known longitude and latitude coordinates or predefined geographic locations.

A quantitative variable is mapped to point size:


$$
r_i \propto f(x_i)  
$$
where:

- $x_i$ is the attribute value associated with location $i$;
- $r_i$ is the displayed point radius or symbol size;
- $f(\cdot)$ is the visualization scaling function.

Larger points generally represent larger values.

Point colors can additionally encode:

- sample type;
- biological group;
- habitat;
- species category;
- disease status;
- another quantitative variable.

**Region-based map**

Attribute values associated with geographic regions are mapped to region fill colors.

For example:


$$
\text{Country}  
\rightarrow  
\text{value}  
\rightarrow  
\text{fill color}  
$$
or:


$$
\text{Chinese province}  
\rightarrow  
\text{value}  
\rightarrow  
\text{fill color}  
$$
A continuous color scale can be used to represent low-to-high values, while categorical colors can distinguish different classes.

This type of map is often referred to as a **choropleth map**.

World Map is suitable for data aggregated by:

- country;
- region;
- geographic coordinates;
- global sampling sites.

China Map is suitable for data associated with:

- provinces;
- municipalities;
- autonomous regions;
- sampling locations within China;
- longitude and latitude coordinates.

Typical biological applications include visualizing:

- sampling-site distribution;
- microbial diversity;
- species abundance;
- medicinal plant resources;
- biodiversity;
- disease incidence;
- epidemiological measurements;
- population size;
- gene or allele frequency;
- environmental variables;
- sequencing sample numbers;
- genome-resource distribution;
- publication or database records;
- clinical cohorts;
- agricultural traits;
- metabolite abundance;
- ecological measurements.

The tool is designed primarily for spatial visualization and comparison. It does not itself test spatial autocorrelation, geographic clustering, epidemiological risk, or causal relationships.

#### Statistical model or algorithmic principle

World/China Map performs deterministic geographic matching and visual encoding.

Let geographic units be:


$$
G_1,G_2,\ldots,G_n  
$$
and let each unit have an associated quantitative value:


$$
x_1,x_2,\ldots,x_n  
$$
For point-based mapping, each observation may have coordinates:


$$
P_i=(\lambda_i,\phi_i)  
$$
where:

- $\lambda_i$ is longitude;
- $\phi_i$ is latitude.

Each point is projected onto the map and represented using a visual variable.

For point-size mapping:


$$
S_i=f(x_i)  
$$
where $S_i$ is the displayed symbol size.

For region-color mapping:


$$
C_i=g(x_i)  
$$
where $C_i$ is the color assigned to geographic region $G_i$.

The functions $f(\cdot)$ and $g(\cdot)$ determine how quantitative values are converted into visual properties.

No statistical test is performed during this mapping process.

#### Point-based geographic visualization

Point-based maps are appropriate when observations correspond to specific sampling locations rather than complete administrative regions.

Typical input variables include:

```text
Location
Longitude
Latitude
Value
Group
```

For example:

```text
Site        Longitude    Latitude    Sample_number
Beijing     116.40       39.90       120
Shanghai    121.47       31.23       85
Kunming     102.83       24.88       210
```

The map places each observation at:


$$
(\text{Longitude},\text{Latitude})  
$$
and maps `Sample_number` to point size.

This can generate:


$$
\text{sampling location}  
+  
\text{sample number}  
\rightarrow  
\text{geographic bubble map}  
$$
Typical point-size variables include:

- number of samples;
- abundance;
- population;
- sequencing reads;
- number of species;
- gene copies;
- incidence;
- expression level;
- environmental measurement.

A second variable may be represented by point color.

For example:


$$
\text{point size} \sim
\text{number of samples}  
$$
and:


$$
\text{point color} \sim
\text{sample type}  
$$
This allows two biological attributes to be visualized simultaneously.

#### Region-based geographic visualization

Region-based maps associate each country, province, or administrative region with an attribute value.

For example:

```text
Country       Genome_number
China         1250
USA           980
Germany       410
Japan         350
```

can be converted into a world choropleth map.

Likewise:

```text
Province      Species_number
Yunnan        820
Sichuan       650
Guangdong     370
Beijing       120
```

can be mapped onto Chinese provincial boundaries.

Conceptually:


$$
\text{region name}  
\rightarrow  
\text{map polygon}  
\rightarrow  
\text{attribute color}  
$$
The fill color represents the corresponding value.

This is particularly suitable for variables summarized at the regional level, such as:

- number of samples;
- medicinal plant species richness;
- disease incidence;
- population-level phenotype;
- genomic resources;
- biodiversity;
- environmental measurements.

#### World Map

World Map provides a global geographic framework for comparing attributes across countries or sampling locations.

Typical applications include:

- global distribution of sequencing samples;
- distribution of microbiome cohorts;
- worldwide medicinal plant resources;
- species occurrence;
- global disease burden;
- distribution of genome projects;
- international database users;
- sample collection locations;
- environmental microbiome surveys.

For country-level data:


$$
\text{country name/code}  
+  
\text{attribute}  
\rightarrow  
\text{country fill color}  
$$
For coordinate-level data:


$$
\text{longitude}  
+  
\text{latitude}  
+  
\text{attribute}  
\rightarrow  
\text{point size/color}  
$$
World Map is particularly useful for showing broad spatial patterns and geographic coverage.

#### China Map

China Map provides a more detailed geographic visualization for data collected within China.

Regional attributes can be mapped to administrative units such as:

- provinces;
- autonomous regions;
- municipalities.

Typical applications include:

- medicinal plant resource distribution;
- Chinese materia medica production regions;
- biodiversity surveys;
- disease or clinical cohort distribution;
- microbiome sampling locations;
- environmental sampling;
- germplasm resources;
- agricultural production;
- genomic or transcriptomic sample distribution.

For example:


$$
\text{Province}  
+  
\text{medicinal plant species richness}  
\rightarrow  
\text{provincial choropleth}  
$$
or:


$$
\text{sampling coordinates}  
+  
\text{sample number}  
\rightarrow  
\text{bubble map}  
$$
#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this workflow when the biological objective is to visualize the spatial distribution or geographic variation of biological attributes.

Typical applications include:

- showing where samples were collected;
- comparing sample numbers among countries or provinces;
- visualizing species abundance by location;
- mapping biodiversity;
- displaying disease or phenotype distribution;
- visualizing environmental variables;
- comparing geographic distributions of medicinal resources;
- showing global or regional research-resource coverage.

Accepted input format:

- **TXT/TSV** — Tab-delimited geographic annotation table.

Depending on the visualization mode, the input may contain:

**Coordinate-based data**

```text
ID
Longitude
Latitude
Value
Group
```

or:

**Region-based data**

```text
Country
Value
```

for World Map, or:

```text
Province
Value
```

for China Map.

The main outputs include:

- world or China maps;
- point-size maps;
- point-color maps;
- region-color maps;
- geographic legends;
- mapped attribute values;
- publication-ready spatial figures.

**Demo1**

* [Download `system_file/map/demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/map/demo1.txt)

**Demo2**

* [Download `system_file/map/demo2.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/map/demo2.txt)

**Demo3**

* [Download `system_file/map/demo3.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/map/demo3.txt)

**Demo4**

* [Download `system_file/map/demo4.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/map/demo4.txt)
#### Key biological and visualization parameters

##### Geographic location

Specify the geographic unit or position associated with each observation.

Depending on the map type, this may be:

- country;
- province;
- longitude;
- latitude;
- named sampling site.

Location identifiers must correspond to the geographic units recognized by the underlying map.

##### Attribute mapped to point size

Select a quantitative variable used to control point size.

Typical examples include:

- sample number;
- species abundance;
- gene abundance;
- number of genomes;
- disease cases;
- population;
- expression level.

Conceptually:


$$
\text{larger value}  
\rightarrow  
\text{larger point}  
$$
Point-size scaling should be chosen carefully when values span several orders of magnitude.

For strongly skewed variables, transformations such as:


$$
\log_{10}(x+1)  
$$
or:


$$
\sqrt{x}  
$$
may improve readability.

##### Attribute mapped to point color

Point color can represent either:

- a categorical variable;
- a continuous quantitative variable.

Categorical examples include:

- treatment;
- habitat;
- sample type;
- species group.

Continuous examples include:

- abundance;
- temperature;
- diversity;
- expression.

##### Attribute mapped to region color

Select a quantitative or categorical variable used to fill countries or provinces.

For continuous data:


$$
x_i  
\rightarrow  
\text{continuous color gradient}  
$$
For categorical data:


$$
c_i  
\rightarrow  
\text{discrete region color}  
$$
The legend should clearly indicate the attribute and units.

#### Complete analysis workflow

1. **Read the geographic attribute table**  
    Import region names, geographic coordinates, quantitative values, and optional categorical attributes.
    
2. **Determine map type**  
    Select World Map or China Map.
    
3. **Determine visualization mode**  
    Choose point-based or region-based mapping.
    
4. **Validate geographic identifiers**  
    Check country, province, longitude, and latitude information.
    
5. **Match regional names to map polygons**  
    For region-based visualization, associate each user-supplied country or province with the corresponding map region.
    
6. **Validate coordinates**  
    For point-based visualization, confirm that longitude and latitude values fall within valid ranges.
    
7. **Select the quantitative attribute**  
    Identify the variable to map to point size or region color.
    
8. **Select optional categorical attributes**  
    Map groups or classes to point or region colors when required.
    
9. **Apply optional transformations**  
    Transform highly skewed quantitative values when appropriate.
    
10. **Generate point coordinates or geographic region polygons**  
    Position all observations on the selected map.
    
11. **Map quantitative values to point sizes**  
    Scale markers according to the selected attribute.
    
12. **Map attributes to colors**  
    Apply continuous or categorical color scales.
    
13. **Generate legends**  
    Explain point size, point color, and region color.
    
14. **Render the geographic visualization**  
    Combine the basemap and mapped biological attributes.
    
15. **Export the final map and reproducible settings**  
    Save the figure and relevant visualization parameters.
    

#### Common application: sample distribution

A common use is to visualize the geographic distribution of collected samples.

For each sampling location:


$$
P_i=(longitude_i,latitude_i)  
$$
and sample count:


$$
N_i  
$$
point size can represent:


$$
S_i\propto N_i  
$$
The map can therefore simultaneously show:

- where samples were collected;
- which locations contributed the most samples;
- which geographic areas are underrepresented.

This is useful for examining geographic sampling bias in:

- population studies;
- microbiome studies;
- biodiversity surveys;
- genomic-resource databases.

#### Common application: species or microbial abundance

For ecological studies, each sampling location may have a measured abundance:


$$
A_i  
$$
The abundance can be mapped to:

- point size;
- point color.

This provides a direct geographic representation of the spatial distribution of:

- microbial taxa;
- medicinal plants;
- species;
- genes;
- functional traits.

#### Common application: regional resource distribution

For medicinal-plant or biodiversity studies, one quantitative value can be assigned to each Chinese province.

For example:


$$
\text{Province}  
\rightarrow  
\text{number of medicinal species}  
$$
The resulting China map can reveal regions with comparatively high or low resource richness.

Similarly, a world map may show:


$$
\text{Country}  
\rightarrow  
\text{number of genome resources}  
$$
to summarize global database coverage.

#### Point map versus region map

These two map types answer different questions.

**Point map**

is most appropriate when:

- exact sampling coordinates are available;
- observations correspond to specific locations;
- several observations may occur within the same administrative region;
- location-level variation is important.

Conceptually:


$$
\text{observation}  
\rightarrow  
\text{coordinate point}  
$$
**Region map**

is most appropriate when:

- values are already aggregated by country or province;
- administrative-region comparison is the main objective;
- exact sampling coordinates are unavailable or unnecessary.

Conceptually:


$$
\text{region}  
\rightarrow  
\text{one summarized value}  
$$
Aggregating point observations into regions and plotting region colors changes the unit of interpretation and should therefore be done explicitly.

#### Interpretation notes

The map visualizes where biological attributes occur or how they vary geographically.

It does not itself establish:

- spatial statistical significance;
- geographic clustering;
- spatial autocorrelation;
- epidemiological risk;
- environmental causality;
- migration or dispersal mechanisms.

Therefore:


$$
\text{visual geographic pattern}  
\neq  
\text{statistically significant spatial pattern}  
$$
Additional methods are required to formally test geographic structure.

##### Point size represents magnitude, not geographic area

A large point indicates a large mapped value. It does not mean that the observation occupies a larger physical geographic area.

##### Color scales influence visual interpretation

Users should choose a color scale appropriate to the data.

For continuous variables, sequential gradients are usually appropriate.

For values centered around a biologically meaningful reference, diverging color scales may be more informative.

For categorical variables, discrete colors should be used.

##### Missing data should be distinguished from zero

A geographic region without an observation does not necessarily have:


$$
x=0  
$$
It may simply have no available data.

Maps should therefore distinguish:

- zero;
- missing;
- not sampled.

##### Geographic sampling can be strongly biased

Areas with more samples may appear to contain more species, genes, disease cases, or biological resources simply because they were sampled more intensively.

For example:


$$
\text{observed species number} = 
f(\text{true diversity},\text{sampling effort})  
$$
Maps of counts should therefore be interpreted together with sampling coverage.

##### Map projections distort geographic geometry

A two-dimensional map projection inevitably distorts some combination of:

- area;
- shape;
- distance;
- direction.

The map should therefore be used primarily for geographic visualization rather than precise distance or area measurement unless an appropriate projection is selected.

##### Region-level maps can hide local heterogeneity

A single value assigned to an entire country or province represents an aggregate.

Substantial within-region variation may be hidden.

Point maps should be preferred when local geographic resolution is biologically important.




### Synteny visualization

#### Official access link

[https://www.bic.ac.cn/SynCoIV/](https://www.bic.ac.cn/SynCoIV/)

#### Core function description

Synteny visualization is an ImageGP entry tool for comparative-genomics analysis and visualization of conserved gene order among genomes or genomic regions.

The workflow connects users to the SynCoIV comparative-genomics platform and uses genome annotation resources from IMP together with the JCVI comparative-genomics toolkit to identify and visualize syntenic or collinear relationships among genomes.

Conceptually:


$$
\text{Genome annotation}  
+  
\text{gene/CDS sequences}  
\rightarrow  
\text{homologous gene matching}  
\rightarrow  
\text{syntenic anchors}  
\rightarrow  
\text{synteny blocks}  
\rightarrow  
\text{comparative-genome visualization}  
$$
The core biological objective is to determine whether genes that are homologous between genomes also retain similar relative order and genomic context.

Synteny analysis can be performed between:

- two species;
- multiple species;
- chromosomes within one genome;
- duplicated subgenomes;
- selected genomic regions;
- gene-family-associated genomic intervals.

Typical applications include:

- identifying conserved chromosomal regions;
- comparing genome organization among species;
- detecting orthologous genomic blocks;
- investigating whole-genome duplication;
- examining segmental duplication;
- identifying chromosome rearrangements;
- comparing gene order around candidate genes;
- analyzing gene-family expansion;
- investigating evolutionary conservation of biosynthetic genes;
- comparing medicinal-plant genomes;
- examining local genomic neighborhoods;
- supporting ortholog identification.

JCVI provides functions for synteny scanning, ortholog detection, tandem-duplicate handling, macro-synteny visualization, micro-synteny visualization, and synteny dot plots. Its MCscan workflow uses sequence similarity and gene-position information to identify anchor genes and group them into syntenic blocks.

The ImageGP/SynCoIV workflow can take advantage of genome annotations already available in IMP, reducing the need for users to manually prepare gene coordinates and sequence files for supported genomes.

The workflow should therefore be regarded not only as a plotting utility but as an entry point for:


$$
\text{comparative genomics}  
\rightarrow  
\text{synteny detection}  
\rightarrow  
\text{evolutionary interpretation}  
$$
#### Statistical model or algorithmic principle

Synteny analysis is based on two related types of information:

1. sequence similarity between genes;
2. conservation of gene order along chromosomes or scaffolds.

Suppose genome $A$ contains ordered genes:


$$
A_1,A_2,\ldots,A_m  
$$
and genome $B$ contains:


$$
B_1,B_2,\ldots,B_n  
$$
Sequence-comparison methods first identify candidate homologous pairs:


$$
(A_i,B_j)  
$$
These homologous pairs are candidate **anchors**.

JCVI's standard MCscan workflow uses sequence and coordinate information, filters weak or redundant similarity hits, and clusters retained anchors into synteny blocks. In its documented pairwise workflow, LAST is used for sequence comparison, C-score filtering removes weaker hits, tandem/local duplicates are filtered, and anchor pairs are clustered into syntenic blocks.

A syntenic block can be represented conceptually as:
 
$$
\mathcal{B}
{(A_{i_1},B_{j_1}),  
(A_{i_2},B_{j_2}),  
\ldots,  
(A_{i_k},B_{j_k})}  
$$
where the anchor genes preserve a sufficiently consistent genomic order.

For a conserved block:


$$
i_1<i_2<\cdots<i_k  
$$
and the corresponding genes in genome $B$ may show either:


$$
j_1<j_2<\cdots<j_k  
$$
for conserved orientation, or:


$$
j_1>j_2>\cdots>j_k  
$$
for an inverted region.

Thus, synteny analysis captures both:

- homologous gene relationships;
- chromosomal order and orientation.

#### Synteny versus sequence similarity

Sequence similarity alone does not establish synteny.

For example:

$$
Gene_A \sim Gene_B  
$$
indicates that two genes are homologous or sequence-similar.

Synteny additionally requires genomic context:


$$
\text{homologous genes}  
+  
\text{conserved neighborhood/order}  
\rightarrow  
\text{syntenic relationship}  
$$
Therefore, isolated homologous genes may not belong to a syntenic block.

This distinction is particularly important for large gene families, in which many paralogs may share high sequence similarity but occur in different genomic contexts.

#### Anchor genes

Anchor genes are homologous gene pairs that support a conserved relationship between genomic regions.

For example:

```text
Genome A:  A1 — A2 — A3 — A4 — A5
                 |    |    |
Genome B:  B7 — B8 — B9 — B10 — B11
```

if:


$$
A_2 \leftrightarrow B_8  
$$
$$
A_3 \leftrightarrow B_9  
$$
$$
A_4 \leftrightarrow B_{10}  
$$
these pairs can act as anchors supporting a syntenic block.

JCVI outputs anchor relationships in `.anchors` files; its documented workflow distinguishes initial high-quality anchor blocks and additional lifted anchors recruited into final blocks.

#### Synteny blocks

A synteny block is a genomic region containing multiple ordered anchor relationships.

Conceptually:


$$
\text{individual homologous genes}  
\rightarrow  
\text{ordered anchors}  
\rightarrow  
\text{synteny block}  
$$
Long blocks containing many anchors generally provide stronger evidence of conserved chromosomal organization than isolated gene pairs.

However, block size depends on:

- genome assembly quality;
- annotation quality;
- evolutionary distance;
- duplication history;
- sequence-similarity thresholds;
- filtering parameters;
- gene density.

#### Input data and biological objective

The underlying JCVI MCscan workflow requires gene sequence information and genomic coordinates. Its documentation describes preparation of sequence files in FASTA/CDS form and gene coordinates in BED form before synteny analysis.

For genomes already integrated into IMP, the corresponding standardized annotation data can be reused by SynCoIV.

Typical required information includes:

- genome or species identity;
- chromosome/scaffold coordinates;
- gene or transcript identifiers;
- CDS or protein sequences;
- gene-position annotations.

For user-supplied genomes, equivalent compatible sequence and annotation information is required.

The main biological questions include:

- Which chromosome regions are conserved between two species?
- Which genes retain conserved genomic neighborhoods?
- Has a genomic region been duplicated?
- Is a candidate gene located in a conserved orthologous block?
- Are multiple genomic regions derived from an ancestral duplication?
- Has a gene family undergone expansion after whole-genome duplication?
- Are biosynthetic or functional genes located in conserved genomic contexts?

#### Pairwise synteny analysis

Pairwise synteny analysis compares two genomes:


$$
Genome_A  
\leftrightarrow  
Genome_B  
$$
The workflow identifies homologous genes and then evaluates whether they form ordered anchor chains.

SynColv pairwise synteny workflow produces anchor files and supports dot-plot visualization directly from the resulting synteny relationships.

Pairwise analysis is appropriate for:

- closely related species;
- orthologous-region identification;
- chromosome correspondence;
- comparison of duplicated genomes;
- detecting rearrangements.

#### Multi-genome synteny analysis

Multiple genomes can be placed into a shared comparative layout.

For example:


$$
Genome_A  
\leftrightarrow  
Genome_B  
\leftrightarrow  
Genome_C  
$$
This allows users to determine whether one genomic region is conserved across several species.

SynColv supports macro-synteny layouts containing multiple genome tracks and connections between selected genome pairs.

Multi-genome analysis is useful for:

- tracing ancestral chromosome structure;
- identifying lineage-specific rearrangements;
- comparing duplicated genome regions;
- studying gene-family evolution.

#### Macro-synteny visualization

Macro-synteny visualization summarizes chromosome-scale or genome-scale collinearity.

Chromosomes are represented as tracks, and syntenic blocks are connected between genomes.

Conceptually:

```text
Genome A   Chr1  ─────────────────────
                    ╲      ╲
Genome B   Chr3  ─────────────────────
                      ╲
Genome C   Chr5  ─────────────────────
```

This visualization is useful for examining:

- chromosome correspondence;
- large segmental duplications;
- chromosome fusion or fission;
- translocations;
- inversions;
- whole-genome duplication signatures.



#### Synteny dot plot

A synteny dot plot places gene or genomic positions from one genome on the $x$ axis and another genome on the $y$ axis.

Each point represents an anchor relationship:


$$
(x_i,y_j)  
$$
where $x_i$ and $y_j$ are the genomic positions of homologous genes.

A diagonal pattern indicates conserved order.

For example:


$$
y\approx x  
$$
may represent conserved collinearity, whereas an opposite-slope pattern may suggest inversion.

Dot plots are especially useful for recognizing:

- chromosome correspondence;
- duplicated blocks;
- large inversions;
- translocations;
- whole-genome duplication patterns.

SynColV explicitly recommends dot plots for pairwise synteny visualization and generates them directly from anchor files.

#### Micro-synteny visualization

Micro-synteny focuses on local gene organization rather than chromosome-scale relationships.

A selected genomic region may be visualized as:

```text
Species A:
→Gene1  →Gene2  ←Gene3  →Gene4  →Gene5
   |        |       |        |
Species B:
→GeneA  →GeneB  ←GeneC  →GeneD
```

Genes are represented individually, and homologous genes are connected across genomic regions.

SynColV provides local synteny visualization in which matching genomic regions are displayed together with aligned gene models; genes may be drawn using block or arrow glyphs, colored by orthogroup, and selectively labeled.

Micro-synteny is particularly useful for:

- analyzing candidate genes;
- examining local gene neighborhoods;
- comparing biosynthetic gene clusters;
- studying gene-family expansion;
- identifying tandem duplication;
- examining local rearrangements;
- confirming candidate orthologs.

#### Gene orientation

Gene orientation provides additional information about local genome organization.

A positive-strand gene may be displayed as:

```text
──────>
```

and a negative-strand gene as:

```text
<──────
```

Conserved gene orientation across species supports preservation of local genomic organization.

Changes in orientation may indicate:

- inversion;
- local rearrangement;
- annotation differences.

#### Whole-genome duplication

Synteny is particularly informative for identifying genomic signatures left by whole-genome duplication.

Suppose one region in species $A$ corresponds to two regions in species $B$:


$$
A_1  
\rightarrow  
\begin{cases}  
B_1\  
B_2  
\end{cases}  
$$
This one-to-two relationship may reflect genome duplication followed by gene loss or fractionation.

Similarly, more complex patterns such as:


$$
1:3  
$$
or:


$$
3:3  
$$
can indicate ancient genome multiplication events.


However, synteny patterns alone should not be used to date a whole-genome duplication event.

Additional evidence may include:

- $K_s$ distributions;
- phylogenetic analysis;
- chromosome-scale duplication patterns;
- ancestral genome reconstruction.

#### Common application: candidate gene evolutionary analysis

Suppose a candidate biosynthetic gene is identified in one medicinal plant.

The workflow can proceed as:


$$
\text{Candidate gene}  
\rightarrow  
\text{locate genomic region}  
\rightarrow  
\text{identify syntenic block}  
\rightarrow  
\text{find orthologous regions in other species}  
$$
The resulting micro-synteny plot can reveal:

- conserved orthologs;
- duplicated copies;
- gene loss;
- neighboring gene conservation;
- local inversion;
- lineage-specific expansion.

This provides stronger evolutionary context than a gene sequence similarity search alone.

#### Integration with IMP

For genomes represented in IMP (https://www.bic.ac.cn/IMP), standardized genome annotation resources can be used as the underlying sequence and coordinate information for synteny analysis.

Thus, the workflow can conceptually operate as:


$$
\text{Select IMP genomes}  
\rightarrow  
\text{retrieve annotation and sequence data}  
\rightarrow  
\text{JCVI comparative analysis}  
\rightarrow  
\text{SynCoIV visualization}  
$$
This reduces the need for manual preparation of FASTA, GFF, and BED files when appropriate genome resources are already available in the platform.

The SynCoIV page acts as the comparative-genomics entry interface associated with this workflow.

#### Complete analysis workflow

1. **Select genomes or genomic regions**  
    Choose two or more species or genome assemblies for comparative analysis.
    
2. **Retrieve genome annotation data**  
    Obtain gene coordinates and coding/protein sequences from IMP for supported genomes or from user-supplied annotation files.
    
3. **Standardize genomic coordinates**  
    Convert gene or transcript annotations into the coordinate format required by the JCVI workflow.
    
4. **Prepare sequence files**  
    Generate corresponding CDS or protein sequence files.
    
6. **Perform sequence-similarity search**  
    Identify candidate homologous genes between genomes.
    
7. **Filter weak or redundant matches**  
    Remove low-confidence hits and reduce local duplicate effects.
    
8. **Identify anchor gene pairs**  
    Retain homologous pairs suitable for collinearity analysis.
    
9. **Cluster anchors into synteny blocks**  
    Detect groups of ordered homologous genes representing conserved genomic regions.
    
10. **Generate anchor and block files**  
    Save syntenic gene relationships for downstream analysis.
    
11. **Generate pairwise dot plots**  
    Visualize genome-wide anchor distribution between genome pairs.
    
12. **Generate macro-synteny visualization**  
    Display chromosome-scale relationships among selected genomes.
    
13. **Generate micro-synteny visualization**  
    Examine gene-level organization within selected genomic regions.
    
14. **Highlight candidate genes when required**  
    Mark genes of interest and their syntenic counterparts.
    
15. **Export comparative-genomics results**  
    Save anchor files, synteny blocks, genome layouts, and publication-ready figures.
    

#### Key biological interpretation

A syntenic relationship means that homologous genes occur within genomic regions that retain recognizable gene-order correspondence.

It does not necessarily mean that:

- every gene in the block is a strict one-to-one ortholog;
- the genes have identical biological functions;
- the chromosome structure has remained unchanged;
- no gene loss or duplication has occurred.

Genome evolution can modify an ancestral syntenic region through:


$$
\text{duplication}  
+  
\text{gene loss}  
+  
\text{inversion}  
+  
\text{translocation}  
+  
\text{insertion/deletion}  
$$
while enough anchor relationships remain for the region to be recognized as syntenic.

#### Important factors affecting synteny analysis

##### Genome assembly quality

Fragmented assemblies can break true synteny blocks.

A chromosome-scale assembly generally provides more reliable macro-synteny information than a highly fragmented scaffold assembly.

##### Annotation quality

Incorrect or missing gene models can reduce anchor density.

Differences in gene annotation pipelines can also create apparent changes in gene content that are not true evolutionary events.

##### Isoform redundancy

Including many alternative transcripts from the same gene may introduce artificial local duplicates.

Representative transcript selection can therefore be important before JCVI analysis.

##### Evolutionary distance

Closely related genomes usually retain clearer gene-order conservation.

For very distant species:


$$
\text{evolutionary distance}\uparrow  
\Rightarrow  
\text{detectable synteny}\downarrow  
$$
because rearrangements, gene loss, duplication, and sequence divergence accumulate.

##### Similarity thresholds

Overly permissive sequence-similarity thresholds can create false anchors.

Overly strict thresholds may remove true but divergent homologs.

##### Tandem duplication

Large tandem arrays can complicate anchor detection because several neighboring genes may all be homologous.

JCVI's documented workflow includes filtering of local/tandem duplicates before synteny block construction.

#### Interpretation notes

Synteny analysis provides evidence for conserved genome organization and evolutionary relationships, but it should be combined with additional evidence for specific biological conclusions.

For ortholog identification:


$$
\text{sequence similarity}  
+  
\text{synteny}  
+  
\text{phylogeny}  
$$
is stronger evidence than sequence similarity alone.

For whole-genome duplication:


$$
\text{synteny depth}  
+  
K_s  
+  
\text{phylogenetic evidence}  
$$
provides stronger support than visually duplicated blocks alone.

For gene-family evolution:


$$
\text{gene tree}  
+  
\text{syntenic context}  
+  
\text{domain/function}  
$$
provides a more complete interpretation of duplication and divergence.

Synteny visualization is descriptive unless formal statistical or evolutionary modeling is performed separately.

A visually connected block should therefore not automatically be interpreted as:

- functional conservation;
- identical gene regulation;
- causal genomic interaction.



### Lolliplot

#### Official access link

[https://www.bic.ac.cn/BIC/#/lolliplot](https://www.bic.ac.cn/BIC/#/lolliplot)

#### Core function description

Lolliplot is an ImageGP tool for visualizing discrete biological sites along a linear biological feature together with continuous region annotations.

The visualization uses a simple graphical grammar:

- a horizontal axis represents the coordinate system of a protein, gene, transcript, chromosome segment, or other linear biological feature;
- **rectangles** represent continuous annotated regions;
- **lollipop markers** represent discrete positions or site-specific events.

Conceptually:


$$
\text{Linear biological feature}  
+  
\text{region annotations}  
+  
\text{site annotations}  
\rightarrow  
\text{integrated lollipop plot}  
$$
The most common application is mutation visualization on a protein.

In this case:


$$
\text{protein sequence}  
\rightarrow  
\text{protein domains as rectangles}  
+  
\text{mutations as lollipops}  
$$
For example:

```text
          ●       ●              ●●
          │       │              ││
──────────┼───────┼──────────────┼┼────────── Protein
     [ Domain A ]        [   Domain B   ]
```

The horizontal coordinate represents amino-acid position.

Protein domains are displayed as rectangular blocks according to their start and end positions, while mutation sites are represented as lollipop stems and heads positioned at the corresponding residues.

This makes it easy to determine whether mutations:

- cluster within a functional domain;
- occur near catalytic residues;
- accumulate in binding regions;
- concentrate at domain boundaries;
- occur repeatedly at the same residue;
- are distributed broadly across the protein.

The same visualization principle can also be applied to genomic or regulatory sequences.

For example, transcription-factor binding sites can be displayed along a gene or promoter:


$$
\text{gene region}  
\rightarrow  
\text{exons/regulatory regions}  
+  
\text{TF binding sites}  
$$
where rectangles may represent:

- exons;
- UTRs;
- promoter regions;
- enhancers;
- conserved regions;

and lollipops may represent individual transcription-factor binding positions.

Thus, Lolliplot is best understood as a general visualization for:


$$
\boxed{\text{continuous regions + discrete sites on a linear coordinate}}  
$$
rather than a mutation-specific plotting method.

Typical applications include:

- protein mutation distribution;
- disease-associated variants;
- somatic mutation hotspots;
- protein-domain-associated mutations;
- amino-acid substitutions;
- post-translational modification sites;
- phosphorylation sites;
- glycosylation sites;
- ubiquitination sites;
- catalytic residues;
- ligand-binding residues;
- transcription-factor binding sites;
- regulatory motifs;
- SNP positions;
- CRISPR target sites;
- conserved sequence motifs;
- methylation sites;
- RNA modification sites;
- splice-related positions;
- other site-specific biological annotations.

The tool is primarily descriptive. It visualizes where biological events occur relative to annotated regions but does not itself test whether the observed sites are statistically enriched within a domain or other region.

#### Algorithmic principle

Lolliplot maps biological annotations onto a shared one-dimensional coordinate system.

Let a biological feature have length:


$$
L  
$$
and let its coordinate range be:


$$
1,\ldots,L  
$$
for a protein or sequence-based coordinate system.

A continuous region $R_j$ is defined by:


$$
R_j=[s_j,e_j]  
$$
where:

- $s_j$ is the region start;
- $e_j$ is the region end.

This region is represented by a rectangle whose horizontal extent corresponds to:


$$
[s_j,e_j]  
$$
A discrete site $P_i$ is defined by coordinate:


$$
p_i  
$$
and is displayed as a lollipop marker centered at:


$$
x=p_i  
$$
Thus:


$$
\text{biological coordinate}  
\rightarrow  
\text{graphical x-position}  
$$
while the vertical dimension is mainly used to display:

- lollipop height;
- labels;
- event magnitude;
- different event classes;
- overlapping sites.

The method performs no statistical inference unless additional statistical calculations are performed separately.

#### Mutation visualization on protein domains

One of the most common applications is displaying mutations relative to protein architecture.

Suppose a protein contains domains:


$$
D_1=[50,180]  
$$
$$
D_2=[260,420]  
$$
and mutations at:


$$
M={72,105,105,287,355}  
$$
The domains are represented as rectangular blocks along the protein sequence.

Each mutation is represented at its amino-acid coordinate.

If the same amino-acid site is observed multiple times, its frequency may be represented using:

- lollipop height;
- point size;
- stacked markers;
- labels;
- another quantitative encoding.

For mutation $i$ with recurrence count $n_i$:


$$
h_i \propto n_i  
$$
may be used, where $h_i$ is the lollipop height.

This makes recurrent mutation hotspots visually prominent.

Typical mutation-associated attributes include:

- amino-acid position;
- reference amino acid;
- alternative amino acid;
- mutation frequency;
- sample count;
- mutation type;
- pathogenicity classification;
- functional effect;
- experimental activity.



#### Transcription-factor binding-site visualization

Lolliplot can also visualize regulatory sites along genes or genomic regions.

The horizontal axis may represent:


$$
\text{genomic coordinate}  
$$
or coordinates relative to:


$$
\text{TSS}=0  
$$
For example:


$$
-2000\ \text{bp}  
\rightarrow  
+500\ \text{bp}  
$$
relative to the transcription start site.

Continuous regions can include:

- promoter;
- 5′ UTR;
- exons;
- introns;
- enhancer regions;
- conserved elements.

Discrete lollipop sites can represent:

- transcription-factor binding sites;
- experimentally identified ChIP-seq peaks summarized by summit;
- motif occurrences;
- DNA methylation sites;
- SNPs;
- CRISPR target sites.

For example:

```text
                 ● TF1
            ● TF2       ● TF3
             │           │
────[promoter]────|TSS|────[Exon1]──────[Exon2]────
```

This provides a compact representation of regulatory-site organization relative to gene structure.

#### Post-translational modification sites

Protein post-translational modifications are another natural use case.

The protein backbone represents amino-acid position, while lollipops can represent:

- phosphorylation;
- ubiquitination;
- acetylation;
- methylation;
- glycosylation;
- SUMOylation.

Different modification types may be distinguished using different lollipop colors.

For example:


$$
\text{color} \sim
\text{PTM type}  
$$
while:

 
$$
\text{lollipop height} \sim
\text{confidence or frequency}  
$$
when a quantitative measure is available.

This can reveal whether modifications cluster within particular protein domains or disordered regions.

#### Other applications

Because the method only requires a linear coordinate, continuous intervals, and discrete positions, it can be generalized to many biological systems.

##### Gene structure

Rectangles:

- exons;
    
- UTRs;
    
- conserved regions.
    

Lollipops:

- SNPs;
    
- methylation sites;
    
- TF binding sites;
    
- splice variants.
    

##### Protein sequence

Rectangles:

- domains;
    
- transmembrane regions;
    
- low-complexity regions;
    
- signal peptides.
    

Lollipops:

- mutations;
    
- PTMs;
    
- catalytic residues;
    
- ligand-binding sites.
    

##### Genomic region

Rectangles:

- genes;
    
- enhancers;
    
- repeat regions;
    
- conserved elements.
    

Lollipops:

- variants;
    
- CRISPR sites;
    
- motif positions;
    
- epigenetic modifications.
    

##### RNA

Rectangles:

- structural or functional RNA regions;
    
- exons;
    
- UTRs.
    

Lollipops:

- RNA modification sites;
    
- editing sites;
    
- protein-binding sites.
    

#### Demo data, acceptable input formats, biological objective, parameters, and outputs

Use this tool when the biological objective is to visualize discrete feature positions relative to continuous structural or functional regions.


**Demo1: Simulated data**

- [Download `system_file/lolliplot/demo1.txt`](https://www.bic.ac.cn/BIC/Cloud_Platform/public/system_file/lolliplot/demo1.txt)

```text
Gene_symbol	Start	End	Region_type	Strand	Region_name	Color	Point_height	Shape_size
gibbon	1000	1518	body	+	protein	#000000	NA	1
gibbon	1018	1117	block	+	Ndh2_N	#1A1A1A	NA	10
gibbon	1146	1449	block	+	Proton_antipo_M	#4D4D4D	NA	10
gibbon	1103	1004	point	+	SNP1	#878787	100	5
gibbon	1203	1004	point	+	SNP2	#BABABA	80	7
orrangutan	0	518	body	+	protein	#666666	NA	3
orrangutan	18	117	block	+	Ndh2_N	#FFFF99	NA	10
orrangutan	146	449	block	+	Proton_antipo_M	#E5D8BD	NA	10
orrangutan	13	4	point	+	SNP1	#E0E0E0	50	5
orrangutan	23	4	point	+	SNP2	#FDDBC7	60	5

```

* *body*: represents the backbone region (multiple bodies would placed side-by-side)
* *block*: represents continuous annotations
* *point*: represents site-level annotations
* `color`, `height`,`size` columns are optional and could be set in parameters.

Accepted format:

- **TXT/TSV** — Tab-delimited annotation tables containing positions, ranges, identifiers, and optional attributes.
    

The main output is an integrated linear biological annotation figure containing:

- sequence or feature backbone;
- rectangular region annotations;
- lollipop site markers;
- optional labels;
- optional legends;
- quantitative or categorical visual encodings.


#### Complete analysis workflow

1. **Read feature information**  
    Identify the protein, gene, transcript, or genomic region to visualize.
    
2. **Determine coordinate system**  
    Establish sequence length or genomic-coordinate range.
    
3. **Read continuous-region annotations**  
    Import domain, exon, UTR, promoter, enhancer, or other interval information.
    
4. **Validate region coordinates**  
    Confirm that start and end positions fall within the displayed coordinate range.
    
5. **Read site-level annotations**  
    Import mutation, TF-binding, PTM, SNP, motif, or other discrete positions.
    
6. **Validate site coordinates**  
    Confirm that each site position is compatible with the feature coordinate system.
    
7. **Draw the feature backbone**  
    Represent the protein, gene, transcript, or genomic region as a horizontal baseline.
    
8. **Add rectangular region annotations**  
    Map each continuous interval to its appropriate location on the backbone.
    
9. **Apply region colors and labels**  
    Distinguish different structural or functional regions.
    
10. **Add lollipop stems**  
    Draw a vertical stem at each discrete site position.
    
11. **Add lollipop heads**  
    Place symbols at the ends of stems to represent site-specific events.
    
12. **Map optional quantitative values**  
    Use lollipop height, size, or another visual property to represent frequency or magnitude.
    
13. **Map categorical variables**  
    Use colors or symbols to distinguish mutation types, TFs, PTMs, or other classes.
    
14. **Handle repeated sites**  
    Aggregate, stack, or otherwise distinguish multiple annotations occurring at the same coordinate.
    
15. **Add labels when requested**  
    Display site names, mutations, residue identities, or other annotations.
    
16. **Generate legends**  
    Explain domain colors, event categories, and quantitative encodings.
    
17. **Export the final figure**  
    Produce a publication-ready linear annotation visualization.
    

#### Interpretation notes

Lolliplot is primarily a visualization tool.

A cluster of mutations within one protein domain may suggest that the region is biologically important, but visual clustering alone does not establish statistical enrichment or functional causality.

Therefore:


$$
\text{visual mutation clustering}  
\neq  
\text{statistically significant hotspot}  
$$
Likewise:


$$
\text{TF motif occurrence}  
\neq  
\text{confirmed TF binding}  
$$
unless the site is supported by experimental evidence such as ChIP-seq, ChIP-qPCR, EMSA, or another appropriate assay.

##### Coordinate systems must be consistent

All site and region annotations must refer to the same coordinate system.

For protein data:


$$
\text{amino-acid coordinates}  
$$
should be used consistently.

For genomic data:


$$
\text{genomic coordinates}  
$$
or:


$$
\text{gene-relative coordinates}  
$$
should be clearly specified.

Mixing transcript, genomic, CDS, and protein coordinates can produce incorrect site placement.

##### Multiple isoforms require caution

For a gene with several transcripts, the same variant may correspond to different:

- nucleotide positions;
- CDS positions;
- amino-acid positions.

The transcript or protein isoform used as the reference should therefore be explicitly recorded.

##### Domain boundaries depend on annotation source

Protein-domain boundaries can vary among:

- Pfam;
- InterPro;
- SMART;
- CDD;
- structural annotations.

Users should preserve the annotation source and version when the precise boundary is biologically important.

##### Lollipop height requires an explicit meaning

If lollipop height varies, the corresponding quantity should be clearly defined.

For example:


$$
\text{height} = 
\text{mutation frequency}  
$$
or:


$$
\text{height} = 
\text{binding score}  
$$
Without such a definition, taller lollipops should not be interpreted as biologically more important.

##### Absence of a site does not necessarily indicate absence of biology

Sites shown in the figure reflect the supplied dataset.

A region without a lollipop may simply have:

- no measured event;
- insufficient sequencing coverage;
- no available annotation;
- filtering-related omission.

It should not automatically be interpreted as functionally inactive.


<!--chapter:end:14.Overview.Rmd-->

# ImageGP Web Server Environment

ImageGP provides several ways to reproduce or deploy its runtime environment, including direct R package installation, `renv`, Conda, Docker, and Apptainer/Singularity. Users can choose the method that best fits their local system, server environment, or institutional computing platform.

For reference, the current runtime environment of the public ImageGP web server can be checked here:

[ImageGP runtime environment](https://bic.ac.cn/BIC/#/environment)

This page reports the software and package configuration currently used by the ImageGP web service and can be used as a reference when reproducing the environment locally.

## Configure the ImageGP web server environment

### Option 1. Install dependencies with the R script

This is the simplest option for users who already have R installed and want to install the required R packages directly into their current R environment.

Run the installation script from the command line:

```bash
Rscript environment/scripts/install_dependencies.R
```

Alternatively, open the script in RStudio and run it interactively:

```text
environment/scripts/install_dependencies.R
```

The script installs the R packages required by ImageGP and is suitable for users who do not need strict environment isolation or exact package-version reconstruction.

Installation script:

[install_dependencies.R](environment/scripts/install_dependencies.R)


### Option 2. Reproduce the R environment with `renv`

`renv` provides a reproducible R package environment based on a lockfile. This option is recommended when users want to reconstruct package versions as closely as possible to the ImageGP reference environment.

First install `renv` and `remotes`:

```r
install.packages(c("renv", "remotes"))
```

Then load the ImageGP project, configure the corresponding Bioconductor version, and restore the packages recorded in `renv.lock`:

```r
renv::load("/opt/ImageGP")

renv::settings$bioconductor.version("3.20")

renv::restore(
  lockfile = "environment/docker/renv.lock",
  prompt = FALSE
)
```

After package installation or local modifications, the environment can be updated with:

```r
renv::snapshot(
  type = "implicit",
  prompt = FALSE
)
```

The `renv.lock` file records the R package versions and package sources used to reconstruct the environment.

Lockfile:

[renv.lock](environment/docker/renv.lock)

> Note: `/opt/ImageGP` should be replaced with the actual project directory.


## Conda environment

Conda provides an isolated software environment and can manage both R/Python packages and system-level dependencies. Two deployment methods are provided: rebuilding the environment from a YAML file or directly unpacking a pre-built Conda environment.

### Option 3. Create the environment from the YAML file

This method reconstructs the Conda environment from the supplied environment specification.

Run:

```bash
conda env create -f environment/conda/ImageGP_conda.yml
```

After the installation is complete, activate the environment according to the environment name defined in the YAML file.

Environment specification:

[ImageGP_conda.yml](environment/conda/ImageGP_conda.yml)

This approach is suitable when users want Conda to resolve and install the required dependencies automatically.


### Option 4. Use the pre-built Conda environment

For faster deployment, a pre-built Conda environment is also provided. This avoids reinstalling and resolving all packages individually.

The environment archive was generated using:

```bash
# Only required when exporting the environment
conda pack -n R_ImageGP -o R_ImageGP.tar.gz
```

Users normally do not need to run the command above. Instead, download the exported environment directly:

```bash
wget https://www.bic.ac.cn/BIC/R_ImageGP.tar.gz
```

Assuming Conda is installed under `/anaconda`, create the target environment directory:

```bash
mkdir -p /anaconda/envs/R_ImageGP
```

Extract the environment:

```bash
tar -xzf R_ImageGP.tar.gz -C /anaconda/envs/R_ImageGP
```

Activate it:

```bash
source /anaconda/envs/R_ImageGP/bin/activate
```

Finally, repair environment paths using:

```bash
conda-unpack
```

After `conda-unpack` finishes, the environment can be used normally.

> Note: If Conda is installed in another location, replace `/anaconda` with the actual Conda installation path.


## Docker

Docker provides a fully isolated and portable runtime environment and is recommended when users want a reproducible deployment without manually configuring R and system-level dependencies.

Two approaches are available: building the Docker image locally or loading the pre-built ImageGP Docker image.

### Option 5. Pull the Docker image from Docker hub

For users who do not want to rebuild the environment locally, a pre-built Docker image is provided in Docker hub.

```bash
docker pull ct5869/imagegp:r4.4.2_renv
```

Check that the image has been imported successfully:

```bash
docker images
```

Then start an interactive container:

```bash
docker run --rm -it \
  ct5869/imagegp:r4.4.2_renv \
  bash
```

To test ImageGP directly without entering the container interactively:

```bash
docker run --rm \
  ct5869/imagegp:r4.4.2_renv \
  R -q -e "library(ImageGP); print(packageVersion('ImageGP'))"
```

A successful command should print the installed ImageGP package version.

> Note: `--rm` automatically removes the temporary container after it exits. The Docker image itself is not removed.

### Option 6. Build the Docker image locally

The Docker image can be reconstructed using the provided `Dockerfile` and `renv.lock`.

Ensure that the required files are available in the build context, then run:

```bash
docker buildx build \
  --platform linux/amd64 \
  --progress=plain \
  -t imagegp:r4.4.2_renv \
  --load .
```

The command:

* builds the image for the `linux/amd64` platform;
* displays detailed build progress;
* assigns the image name `imagegp:r4.4.2_renv`;
* loads the completed image into the local Docker image store.

The relevant files are:

* [Dockerfile](environment/docker/Dockerfile)
* [renv.lock](environment/docker/renv.lock)

After building, verify that the image is available:

```bash
docker images
```

Then start an interactive shell:

```bash
docker run --rm -it \
  imagegp:r4.4.2_renv \
  bash
```

Inside the container, the ImageGP R package can be tested using:

```bash
R -q -e "library(ImageGP); print(packageVersion('ImageGP'))"
```


### Option 7. Use the pre-built Docker image

For users who do not want to rebuild the environment locally, a pre-built Docker image is provided as a `.tar` archive.

Download it:

```bash
wget https://www.bic.ac.cn/BIC/imagegp-r4.4.2_renv.tar
```

Load the image into Docker:

```bash
docker load -i imagegp-r4.4.2_renv.tar
```

Check that the image has been imported successfully:

```bash
docker images
```

Then start an interactive container:

```bash
docker run --rm -it \
  imagegp:r4.4.2_renv \
  bash
```

To test ImageGP directly without entering the container interactively:

```bash
docker run --rm \
  imagegp:r4.4.2_renv \
  R -q -e "library(ImageGP); print(packageVersion('ImageGP'))"
```

A successful command should print the installed ImageGP package version.

> Note: `--rm` automatically removes the temporary container after it exits. The Docker image itself is not removed.


## Apptainer / Singularity

Apptainer, formerly closely associated with the Singularity container ecosystem, is widely used on HPC clusters and institutional computing platforms where users may not have root privileges.

A pre-built ImageGP `.sif` image is provided so that users can run the same environment without rebuilding it locally.

### Option 7. Use the pre-built Apptainer image

Download the SIF image:

```bash
wget https://www.bic.ac.cn/BIC/imagegp-r4.4.2_renv.sif
```

Test the ImageGP installation directly:

```bash
apptainer exec imagegp-r4.4.2_renv.sif \
  R -q -e "library(ImageGP); print(packageVersion('ImageGP'))"
```

To open an interactive shell inside the container:

```bash
apptainer shell imagegp-r4.4.2_renv.sif
```

Then, for example:

```bash
R
```

or:

```r
library(ImageGP)
packageVersion("ImageGP")
```

Apptainer is particularly suitable for shared servers and HPC systems because `.sif` files are portable and can generally be executed by ordinary users without requiring a Docker daemon.


## Which installation method should I use?

For most users:

* Use the **R installation script** if you only need the required R packages installed quickly.
* Use **renv** if you want reproducible R package versions while keeping a native R installation.
* Use **Conda** if your workflow already relies on Conda or requires an isolated mixed R/Python environment.
* Use **Docker** for the most straightforward fully containerized deployment on personal workstations or servers with Docker available.
* Use **Apptainer/Singularity** on HPC clusters, institutional servers, or systems where Docker cannot be used by ordinary users.

For maximum reproducibility with minimal manual dependency configuration, the pre-built Docker and Apptainer images are generally the most convenient options.


<!--chapter:end:15.ImageGPwebserverenvironment.Rmd-->

