# 1. Mapping Hi-C reads to the OGM hybrid assembly

# Hi-C reads were mapped to the OGM hybrid assembly using nf-core/hic (v1.1.0), run via Docker:

nextflow run nf-core/hic \
  --input <SAMPLESHEET.csv> \
  --outdir <OUTPUT_DIR> \
  --fasta <OGM_HYBRID_ASSEMBLY.fasta> \
  --digestion dpnii \
  --save_reference \
  --bin_size "5000,10000,20000,25000,40000,100000,250000,500000,1000000" \
  --hicpro_maps \
  --res_dist_decay "100000,250000" \
  --res_tads "40000,20000" \
  --tads_caller "hicexplorer,insulation" \
  --res_compartments "100000,250000" \
  --save_raw_maps \
  --max_memory "250.GB" \
  --max_cpus 60 \
  --max_time "700.h" \
  -profile docker \
  -with-report -with-timeline -with-trace \
  2>&1 | tee hic_analysis.log

#2. Processing Hi-C alignments

# The resulting Hi-C alignment BAM (from the nf-core/hic HiC-Pro mapping step) was collated, fixmate-processed, sorted, and marked for duplicates using samtools (v1.22.1):

samtools collate -@ 40 -O -u <INPUT.bam> \
  | samtools fixmate -@ 40 -m -u - - \
  | samtools sort -@ 40 -u - \
  | samtools markdup -@ 40 - <OUTPUT_markdup.bam>


# 3. Indexing the assembly

# The OGM hybrid assembly was indexed prior to scaffolding:

samtools faidx <OGM_HYBRID_ASSEMBLY.fasta>

# 4. Hi-C scaffolding with YaHS

# Scaffolding was performed with YaHS (v1.2.2), using the indexed assembly and the processed Hi-C alignment BAM as input, with a minimum alignment length of 50 kb (-l 50000) and DpnII restriction site motif (-e GATC):

yahs \
  -l 50000 \
  -e GATC \
  -o <OUTPUT_PREFIX> \
  <OGM_HYBRID_ASSEMBLY.fasta.fai-indexed> \
  <markdup.bam>
