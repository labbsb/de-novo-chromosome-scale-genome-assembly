# ONT-only mode with Hi-C phasing
hifiasm --ont -o sample.asm -t32 \
  --h1 hic_R1.fq.gz \
  --h2 hic_R2.fq.gz \
  ont_reads.fq.gz

# Resulting assembly graphs (GFA format) for haplotype 1, haplotype 2, and the primary (unphased) assembly were converted to FASTA format using awk:

# Haplotype 1:
awk '/^S/{print ">"$2"\n"$3}' sample.asm.hic.hap1.p_ctg.gfa > hap1.fa

# Haplotype 2:
awk '/^S/{print ">"$2"\n"$3}' sample.asm.hic.hap2.p_ctg.gfa > hap2.fa

# Primary assembly:
awk '/^S/{print ">"$2"\n"$3}' sample.asm.hic.p_ctg.gfa > primary.fa
