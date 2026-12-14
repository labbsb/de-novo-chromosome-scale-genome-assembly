# Assembly quality was further evaluated using Inspector (v1.3.1), run in a conda environment. Inspector was used to assess assembly correctness by aligning long-read (Nanopore) data back to the assembly, with the T2T-CHM13v2.0 reference genome provided for comparative evaluation:

inspector.py \
  -c <INPUT_FASTA> \
  -r <ONT_READS.fastq> \
  --ref <REFERENCE_FASTA> \
  -o <OUTPUT_DIR> \
  -t 16 \
  --datatype nanopore
