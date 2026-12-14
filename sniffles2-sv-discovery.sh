# Sniffles2 

# SVs were additionally called from ONT long-read alignments using Sniffles2 (v2.7.2) with default parameters, for each sample against both reference genomes, to allow comparison against the assembly-based callsets:

sniffles \
    --input <SAMPLE_vs_REFERENCE.sorted.bam> \
    --vcf <OUTPUT_VCF> \
    --reference <REFERENCE_FASTA> \
    --threads 32
