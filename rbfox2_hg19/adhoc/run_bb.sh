CHROMSIZES=/projects/ps-yeolab3/bay001/annotations/hg19/star_2_7_6a_gencode19_sjdb/chrNameLength.txt
for BED in $(ls /home/bay001/projects/stefan_rbfox2_20220419/permanent_data/rbfox2_hg19/IDR/rbfox2_cardiomyocyte_1input/results/*.vs.*.bed ); do
  module load eclip;\
  fix_bed_for_bigbed_conversion.py \
    --input_bed ${BED} \
    --output_fixed_bed ${BED%.*}.fx.bed;\
  sort -k1,1 -k2,2n ${BED%.*}.fx.bed > ${BED%.*}.fx.sorted.bed;\
  bedToBigBed ${BED%.*}.fx.sorted.bed ${CHROMSIZES} ${BED%.*}.fx.sorted.bb;
done
