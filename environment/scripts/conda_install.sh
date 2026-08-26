conda create -n imageGP_env r r-base


for i in r-optparse r-wgcna  r-ggplot2 r-stringr r-pheatmap r-rcolorbrewer \
   r-rjsonio r-factoextra r-amap r-reshape2 r-xml r-upsetr r-venndiagram  \
   r-aplot r-car r-cluster r-conflicted r-data.table r-devtools r-digest \
   r-dplyr r-eulerr r-extrafont r-fbasics r-fpc r-gclus r-ggalt \
   r-agricolae r-corrplot r-dendextend r-eoffice r-ggbeeswarm \
   r-futile.logger r-ggalt r-ggnewscale r-ggdendro r-ggforce \
   r-ggfortify r-ggpubr r-ggrepel r-gplots r-graphics r-grid \
   r-ggplotify r-htmlwidgets r-multcompView r-multcompview r-optparse \
   r-hmisc r-jsonlite r-patchwork r-plotly r-plotrix r-plyr  \
   r-psych r-riverplot r-rmarkdown r-scales  r-scatterplot3d \
   r-showtext r-tidyr r-tidyverse r-vegan r-ggnewscale r-ape r-vennerable ; \
   do conda install -c bioconda -c conda-forge -y ${i}; echo $i; done



for i in bioconductor-edger bioconductor-limma bioconductor-sva \
     bioconductor-biocparallel bioconductor-deseq2 bioconductor-tximport ; \
  do conda install -c bioconda -c conda-forge -y ${i}; echo $i; done


