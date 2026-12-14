# Contig assembly

# Step 1: Subsampling ONT reads:

seqtk sample -s100 input_ont_reads.fastq 0.4 > input_ont_reads_subsampled.fastq

# Step 2: De novo long-read assembly (Flye):

flye --nano-hq input_ont_reads_subsampled.fastq \
     --genome-size <estimated_genome_size> \
     --threads <n_threads> \
     --out-dir output_flye_dir

# Step 3: Long-read polishing (Racon), round 1:

minimap2 -x map-ont -t <n_threads> \
     output_flye_dir/assembly.fasta \
     input_ont_reads_subsampled.fastq > mapping_round1.paf

racon -t <n_threads> \
     input_ont_reads_subsampled.fastq \
     mapping_round1.paf \
     output_flye_dir/assembly.fasta > assembly_racon_round1.fasta

# Step 3: Long-read polishing (Racon), round 2:

minimap2 -x map-ont -t <n_threads> \
     assembly_racon_round1.fasta \
     input_ont_reads_subsampled.fastq > mapping_round2.paf

racon -t <n_threads> \
     input_ont_reads_subsampled.fastq \
     mapping_round2.paf \
     assembly_racon_round1.fasta > assembly_racon_round2.fasta

# Step 4: Long-read consensus polishing (Medaka) 

medaka_consensus \
     -i input_ont_reads_subsampled.fastq \
     -d assembly_racon_round2.fasta \
     -o output_medaka_dir \
     -t <n_threads> \
     -m <medaka_model> \
     -b <batch_size>

# Output: output_medaka_dir/consensus.fasta

# Step 5: Haplotig/duplicate purging (purge_dups)

minimap2 -x map-ont -t <n_threads> \
     output_medaka_dir/consensus.fasta \
     input_ont_reads_subsampled.fastq > ont_alignment.paf

pbcstat ont_alignment.paf
calcuts PB.stat > cutoffs.txt
purge_dups -T cutoffs.txt -c PB.base.cov \
     output_medaka_dir/consensus.fasta > duplicates.bed
get_seqs -e duplicates.bed \
     output_medaka_dir/consensus.fasta > assembly_purged.fasta

# Step 6: Short-read polishing (NextPolish)

bwa-mem2 index output_medaka_dir/consensus.fasta

bwa-mem2 mem -t <n_threads> \
     output_medaka_dir/consensus.fasta \
     input_illumina_r1.fastq.gz \
     input_illumina_r2.fastq.gz \
     | samtools sort -@ <n_threads> -o illumina_alignment.bam

samtools index illumina_alignment.bam

# run.cfg (NextPolish configuration)

cat <<EOF > run.cfg
[General]
job_type = local
task = 1,2
rewrite = yes
rerun = 3
parallel_jobs = <n_jobs>
multithread_jobs = <n_threads>
genome = output_medaka_dir/consensus.fasta
genome_size = <estimated_genome_size>
workdir = output_nextpolish_dir

[sgs_option]
sgs_fofn = sgs_reads.fofn
sgs_options = -t <n_threads>

[output_option]
output = output_nextpolish_dir
EOF

nextPolish run.cfg
