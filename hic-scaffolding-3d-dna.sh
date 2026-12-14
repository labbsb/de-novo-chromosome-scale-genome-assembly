#Step 1: Align Hi-C reads with Juicer

bwa index <OGM_HYBRID_ASSEMBLY.fasta>
#Hi-C reads were placed in the designated input directory prior to running Juicer:
mkdir -p <JUICER_WORK_DIR>/fastq/
cp HiC_R1.fastq.gz HiC_R2.fastq.gz <JUICER_WORK_DIR>/fastq/

juicer.sh \
  -d <JUICER_WORK_DIR> \
  -g <OGM_HYBRID_ASSEMBLY.fasta> \
  -s DpnII \
  -p <CHROM_SIZES.txt> \
  -t <n_threads>
# Output: aligned/merged_nodups.txt

# Step 2: Scaffold with 3D-DNA

run-asm-pipeline.sh \
  -m haploid \
  -r 2 \
  -i 500 \
  <OGM_HYBRID_ASSEMBLY.fasta> \
  <JUICER_WORK_DIR>/aligned/merged_nodups.txt
# Output: final assembly fasta file
