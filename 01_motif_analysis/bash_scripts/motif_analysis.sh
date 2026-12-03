#!/bin/bash
#PBS -N motif_analysis
#PBS -o /home/bay001/projects/stefan_rbfox2_20220419/permanent_data/01_motif_analysis/bash_scripts/motif_analysis.sh.out
#PBS -e /home/bay001/projects/stefan_rbfox2_20220419/permanent_data/01_motif_analysis/bash_scripts/motif_analysis.sh.err
#PBS -V
#PBS -l walltime=40:00:00
#PBS -l nodes=1:ppn=1
#PBS -A yeo-group
#PBS -q home
#PBS -t 1-1

# Go to the directory from which the script was called
cd $PBS_O_WORKDIR
cmd[1]="module load eclipanalysis/0.0.3a;analyze_motifs --peaks /home/bay001/projects/stefan_rbfox2_20220419/permanent_data/01_motif_analysis/inputs/IP1.vs.IP2.bed --out_pickle_file /home/bay001/projects/stefan_rbfox2_20220419/permanent_data/01_motif_analysis/outputs/IP1.vs.IP2.pickle --out_file /home/bay001/projects/stefan_rbfox2_20220419/permanent_data/01_motif_analysis/outputs/IP1.vs.IP2.svg --species hg19 --out_homer_dir /home/bay001/projects/stefan_rbfox2_20220419/permanent_data/01_motif_analysis/outputs/IP1.vs.IP2 --genome_fasta /projects/ps-yeolab3/bay001/annotations/hg19/hg19.fa "
eval ${cmd[$PBS_ARRAYID]}

