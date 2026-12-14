# Assembly quality was evaluated using a k-mer based approach with Merqury (v1.3) and Meryl (v1.3), run in a conda environment.

# A k-mer database was first built from DNBSEQ short-read data using Meryl (k=21):

meryl k=21 count \
  <READ1.fq.gz> <READ2.fq.gz> \
  output <SAMPLE>_READS_DB.meryl


# The resulting k-mer database was then used with Merqury to assess the corresponding genome assembly:

merqury.sh \
  <SAMPLE>_READS_DB.meryl \
  <INPUT_FASTA> \
  <SAMPLE>_QV
