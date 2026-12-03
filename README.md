# RBFOX2 Autoregulation Promotes Cardiomyocyte Transcriptome Maturation and Differentiation

Code by Brian A. Yee (Yeo lab, UC San Diego) for the RBFOX2 eCLIP-seq analyses in:

Huang M, Ladha FA, Wang Y, Trembley MA, Yin H-M, Zheng R, Prondzynski M, Tharani Y, Akerberg AA, Aigner S,
Yee BA, Mayourian J, Morton SU, Bezzerides VJ, Pu WT, Yeo GW, Chen K, Burns CG, Burns CE.
RBFOX2 Autoregulation Promotes Cardiomyocyte Transcriptome Maturation and Differentiation.
*Circulation Research* (2026). https://doi.org/10.1161/CIRCRESAHA.125.328084 (PMID 42948879, PMCID PMC13718759)

## Data accessions

| Accession | Contents | Processed by |
|---|---|---|
| GEO GSE310128 (SRA SRP645391, BioProject PRJNA1365175) | RBFOX2 eCLIP-seq, day 15 WT iPSC-CMs: IP1, IP2, Input1, Input2 (GSM9289219-GSM9289222); processed file `GSE310128_IP1.vs.IP2.bed.gz` | B. Yee (this repo) |
| GEO GSE310127 | Bulk RNA-seq, day 21 CTRL / het / null iPSC-CMs (count and TPM matrices) | Co-authors (Boston Children's Hospital) |
| GEO GSE335623 | Bulk RNA-seq, WT and het iPSC-CMs with FLAG / Early / Late RBFOX2 or ACTN2 | Co-authors (Boston Children's Hospital) |

`GSE310128_IP1.vs.IP2.bed.gz` (2,966 peaks) is byte-identical (md5 `ce628deaf9d17a8d88e4d5aa9b5ba02a`, uncompressed)
to the output of the IDR manifest kept here (`rbfox2_hg19/IDR/rbfox2_cardiomyocyte_1input.yaml`, results
`IP1.vs.IP2.bed`). Columns: chrom, start, end, -log10(p), log2(fold change), strand; hg19.

Note on the GEO data-processing text: the GSE310128 sample records say reads "were processed using the Skipper
pipeline" with alignment to hg38. The deposited bed was instead made with the Yeo lab eCLIP pipeline v0.7.0
(CLIPper peaks, input normalization) on **hg19** and merged with the IDR pipeline (eclipidrmergepeaks v0.1.0),
keeping peaks with -log10(p) >= 3 and log2(FC) >= 3. That filter matches the GEO text ("P < 0.001 and >8-fold
change") and the Figure 3H legend ("log2 fold change > 3"). A Skipper run of the same reads exists on TSCC but none
of its outputs is deposited or matches a number in the paper, so it is not included.

Both eCLIP IPs were normalized against Input1 (`JM-Cardiomyo-IN1`) only. Input2 (`JM-Cardiomyo-IN2`, GSM9289220) is
deposited in GEO but was not used by the analyses here. SRA read counts match the TSCC FASTQs exactly
(IN1 18,687,226; IN2 16,638,958; IP1 15,104,313; IP2 17,679,010 reads).

## Contents

| File | Description | Feeds |
|---|---|---|
| `rbfox2_hg19/ECLIP_rbfox2_hg19_INPUT.yaml` | eCLIP pipeline v0.7.0 (`wf_get_peaks_scatter_se`) manifest: single-end eCLIP, hg19 / GENCODE 19, STAR 2.7.6a, CLIPper peaks, input normalization | GSE310128 (upstream of the bed) |
| `rbfox2_hg19/IDR/rbfox2_cardiomyocyte_1input.yaml` | IDR merge-peaks pipeline v0.1.0 (`wf_full_IDR_pipeline_1input_scatter`) manifest, IP1 vs IP2 with one shared input | `GSE310128_IP1.vs.IP2.bed.gz` (confirmed, md5); "2,966 high-confidence peaks" (Results) |
| `02_annotations/run_annotation.sh` | Annotates IDR peaks with genomic regions (Yeo lab `annotate_peaks_bedformat_v29.pl`, GENCODE 19) | Input to region distribution and gene list |
| `02_annotations/identify_region_distribution.ipynb` | Region counts / pie chart of peaks with -log10(p) >= 3 and log2FC >= 3 | Figure 3H region distribution; "57.1% in distal" / "15.1% ... proximal" / "12.4% ... 3′UTRs" (confirmed, see notes) |
| `02_annotations/reformat_annotations.ipynb` | Reformats annotated peaks to a table (chrom, start, end, log10p, log2fold, strand, genename, region) | Table S3 sheet 1 "eCLIP enriched peaks" (confirmed: identical row for row, see notes) |
| `01_motif_analysis/motif_cmds.ipynb`, `01_motif_analysis/bash_scripts/motif_analysis.sh` | HOMER de novo motif analysis of IDR peaks (`eclipanalysis/0.0.3a analyze_motifs`, hg19) | Figure 3H UGCAUG motif, "p < 1×10^−237" (confirmed) |
| `05_GO/inputs/run_get_bound_genes.sh` | Unique gene names of bound peaks | Gene list given to co-authors for GO (Figure 3I, "963 genes", probable) |
| `rbfox2_hg19/trackhubs/` (`run_maketrackhubs.sh`, `hg19/trackDb.txt`, hub and genomes files) | UCSC track hub (hg19, April 2022) of eCLIP IP/input bigWigs and peak bigBeds | eCLIP IP / input tracks in Figures 4C and 5B (possible, unverified; see notes) |

## Tools and versions

- eCLIP pipeline 0.7.0 (version marker `ECLIP_rbfox2_hg19_VERSION-0.7.0`); STAR 2.7.6a (BAM `@PG`), hg19 / GENCODE 19.
- IDR merge-peaks pipeline 0.1.0 (marker `IDR_rbfox2_cardiomyocyte_1input_VERSION-0.1.0`).
- HOMER via `eclipanalysis/0.0.3a` module.
- Notebooks: TSCC `python3essential` Jupyter kernel (pandas, matplotlib, seaborn, pybedtools, qtools).

## Co-author analyses (not included)

| Analysis | Co-author | Code |
|---|---|---|
| Bulk RNA-seq processing (STAR 2.7.11a, RSEM 1.3.1, GENCODE v42 / hg38), DESeq2, PCA and heatmaps (Figures 3A-E, 6F, 7G; GSE310127, GSE335623) | Boston Children's Hospital co-authors (not stated which) | Not found |
| rMATS 4.1.2 alternative splicing, ASE heatmaps and sashimi plots (Figures 3F-G, 4C-D, 5A-B, 6G) | Boston Children's Hospital co-authors | Not found |
| GO / pathway enrichment (Metascape per GEO; Figures 3C, 3G, 3I, 4A) | Boston Children's Hospital co-authors | Not found |
| Integration of eCLIP targets with ASEs (Figure 4A-B, Table S4) | Boston Children's Hospital co-authors | Not found |

## Notes

- All notebook outputs were cleared; code is otherwise as run. Absolute paths refer to TSCC storage
  (`/home/bay001/projects/stefan_rbfox2_20220419/...` resolves to `/tscc/projects/ps-yeolab3/bay001/stefan_rbfox2_20220419/permanent_data`).
- `identify_region_distribution.ipynb` was last saved with `input_dir` pointing at the per-replicate CLIPper peaks;
  the published IP1 vs IP2 region counts were made with the commented-out line
  (`input_dir = .../rbfox2_hg19/IDR/rbfox2_cardiomyocyte_1input/results/`) active. Re-running that cell's logic on
  the IDR file gives 2,966 peaks: distal intron 1,692 (57.05%), proximal intron 448 (15.1%), 3′UTR 367 (12.4%).
  Results: "over 70% of peaks were found in introns with 57.1% in distal sequences ... 15.1% were found in proximal
  introns ... 12.4%, were observed in 3′UTRs".
- Gene count: the gene list from `run_get_bound_genes.sh` has 964 distinct gene names (plus a header line and a
  blank entry for 2 intergenic peaks). Results say "2,966 high-confidence peaks in 963 genes"; the one-gene
  difference is not in Table S3, which also has 964 distinct names. The list holds non-standard entries that
  a GO tool may drop or merge: `5S_rRNA`, `Y_RNA`, 16 pipe-joined names from overlapping annotations (e.g.
  `RBFADN|RP11-795F19.5`, `SLC39A3|AC006538.4`) and clone IDs such as `RP11-*` / `CTD-*`.
- Table S3 (checked 2026-12-03 against `circres-2025-328084-s03.xlsx`): sheet 1 has the same 2,966 peaks as
  `IP1.vs.IP2.bed.annotated.tsv`, in the same order, with identical coordinates, strand, region, log10p and log2fold
  (differences < 2e-14). Only 10 gene-name cells differ, all Excel autoconversion: SEPT2 became the date 2022-09-02,
  and MLF1, DKK3, ARL15 and SOS1 became "MLF 1.00", "DKK 3.00", "ARL 15.00" and "SOS 1". Sheet 2 (GO, Fig 3I) is
  clusterProfiler output with 788 genes mapped (GeneRatio x/788), 298 terms; all 521 genes named in those terms are in
  the 964-name list.
- The eCLIP run also included a third IP library (IP3) that was not published. The first commit holds the files
  as run; the second commit removes IP3 from the manifests, scripts and track hub. Pairwise IDR runs with IP3
  (IP1 vs IP3, IP2 vs IP3) were dropped for the same reason.
- `run_annotation.sh` calls `/home/bay001/projects/stefan_rbfox2_20220419/scripts/annotate_peaks_bedformat_v29.pl`;
  that `scripts` symlink target no longer exists on TSCC. The annotator is a Yeo lab tool, not part of this repo.
- Raw data on TSCC: eCLIP FASTQs `/tscc/projects/ps-yeolab4/seqdata/20220419_encode5_cardiomyc_clips/220404_SB_SP_XP_1/fastqs/`;
  eCLIP outputs `/tscc/projects/ps-yeolab3/bay001/stefan_rbfox2_20220419/permanent_data/rbfox2_hg19/`.
  eCLIP FASTQs and processed bed are in GEO GSE310128 (IP3 FASTQ is not).
  RNA-seq FASTQs for GSE310127 (in GEO): `/tscc/projects/ps-yeolab4/seqdata/20221208_harvard_childrens_rnaseq/30-749809863/00_fastq/`;
  the GEO count/TPM matrices were made by co-authors and are not on TSCC. GSE335623 raw and processed data: not found on TSCC.
- Inputs of globbing scripts at run time (April 2022): `motif_cmds.ipynb` (`inputs/*vs*.bed`), `run_annotation.sh`
  (`*.vs.*bed` in the IDR results) each matched the three pairwise IDR beds IP1.vs.IP2, IP1.vs.IP3 and
  IP2.vs.IP3; `run_maketrackhubs.sh` (`inputs/*`) read 14 files: IN1/IP1/IP2/IP3 pos/neg bigWigs, per-replicate peak
  bigBeds for IP1-IP3 and the three IDR bigBeds. Only the IP1.vs.IP2 outputs feed the paper.
- Figures 4C and 5B eCLIP tracks: the legends show the eCLIP IP and input tracks inside the co-authors' sashimi plots
  ("Numbers on tracks indicate normalized read counts"), and the GEO text says tracks were viewed in IGV. On
  2025-12-02 B. Yee shared the eCLIP FASTQs with the co-authors (`/tscc/projects/ps-yeolab5/share/bay001/stefan_rbfox2_20220419/for_harvard_childrens/`),
  so the figure tracks may come from the co-authors' own hg38 reprocessing rather than this hg19 hub. Check: compare
  the genome build and coordinates in the Figure 4C/5B source files with hg19; if they are hg38, the hub did not feed
  the figures. The hub's IDR bigBed (`IP1.vs.IP2.sorted.fx.bb`, md5 `bdfe8efef1f7fc834ef16b54d64bdfbe`) was written by
  the IDR pipeline itself (2022-04-25).
