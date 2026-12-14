# SVIM-asm

# SVIM-asm requires assembly-to-reference alignments as input and consists of two steps: alignment followed by SV calling.

# Assemblies were first aligned to each reference genome using minimap2 (v2.30-r1287):

minimap2 -a -x asm5 --cs -r2k -t 32 <REFERENCE_FASTA> <ASSEMBLY_FASTA> > <OUTPUT>.sam
samtools sort -m4G -@4 -o <OUTPUT>.sorted.bam <OUTPUT>.sam
samtools index <OUTPUT>.sorted.bam

# SVIM-asm was then run in haploid mode on the sorted, indexed alignments for each sample/reference pair:

svim-asm haploid \
    <OUTPUT_DIR> \
    <SAMPLE_vs_REFERENCE.sorted.bam> \
    <REFERENCE_FASTA>
