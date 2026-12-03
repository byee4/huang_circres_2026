#!/bin/bash

### perl 5.10.1

for BED in $(ls /home/bay001/projects/stefan_rbfox2_20220419/temporary_data/rbfox2_hg19/IDR/rbfox2_cardiomyocyte_1input/results/*.vs.*bed ); do
  perl /home/bay001/projects/stefan_rbfox2_20220419/scripts/annotate_peaks_bedformat_v29.pl ${BED} hg19
done

