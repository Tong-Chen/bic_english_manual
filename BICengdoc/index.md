--- 
title: "BIC: Bioinformatics intelligent cloud-platform"
author: 
- "Chen Tong"
- "New address: https://www.bic.ac.cn/BIC/"
- "New address (ImageGP): https://www.bic.ac.cn/ImageGP/"
- "Old address (ImageGP): http://www.ehbio.com/ImageGP/"
- "chent@nrc.ac.cn"
date: "2024-07-27"
documentclass: article
site: bookdown::bookdown_site
---





# Overview of BIC {-}

Data visualization plays crucial roles in illustrating results and sharing knowledge among researchers. Though many types of visualization tools are widely used, most of which require enough coding experiences or designed for specialized usages. Here, we present ImageGP, a generalized visualization platform which has been running for nearly 4 years and serving 222,643 visits from all over the world. ImageGP supports generalized plots like lines, bars, scatters, boxes, sets, heatmaps and histograms with up to 40 parameters to meet versatile requirements. ImageGP also contains specialized plots like volcano plot, functional enrichment plot, ChIP-binding profiles and single-cell marker-genes plot for more quickly usages. Each tool of ImageGP contains 1 to 6 demos showing input data formats and parameter combinations. ImageGP is specially optimized for commonly used data matrix formats as inputs and could generate publish-ready plots in multiple formats like PDF, PPTX by just two-clicks. 

Input data would be first format checked and required information would be filled in drop-down menu for selection to avoid typo errors. Pasting data tables larger than 1 Mb to text-area of web pages normally would freeze the web browsers. Then the file uploading and management module is developed and uploaded files could be selected and part of contents could be previewed when plotting. The R codes used to generate each plot could be downloaded for reproducible research. Professional users could also tailor the codes for in-depth customization. ImageGP supports data visualization for wet-lab experiment results as well as various types of omics results like scRNA-seq, metagenome, RNA-seq, metabolome with a broad range of users. 

ImageGP is freely accessible at https://www.bic.ac.cn/ImageGP/ or <https://www.bic.ac.cn/BIC/#/>. R package with all codes, documentations and demo files are also available in the GitHub repository (https://github.com/Tong-Chen/ImageGP).

**How to cite?**

ImagGP has served 406,076 individual visits since year 2017 (https://www.revolvermaps.com/livestats/5nn5d3nw217/ ). Searching  www.ehbio.com/ImageGP (old version web sites) in Google Scholar shows that ImageGP has been cited by 160 academic articles in biology fields, including 108 citations since 2020.

<img src="image/BIC_access.png" width="100%" style="display: block; margin: auto;" />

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

