# JBAT input files were generated from the YaHS (v1.2.2) scaffolding output using juicer pre:

juicer pre -a -o <OUTPUT_PREFIX> \
  <YAHS_OUTPUT>.bin \
  <YAHS_OUTPUT>_scaffolds_final.agp \
  <ASSEMBLY>.fasta.fai \
  > <OUTPUT_PREFIX>.log 2>&1

# A Hi-C contact matrix was built with Juicer Tools (v1.9.9, jCUDA):

java -Xmx32G -jar juicer_tools.1.9.9_jcuda.0.8.jar pre \
  <OUTPUT_PREFIX>.txt <OUTPUT_PREFIX>.hic.part <CHROM_SIZES> \
&& mv <OUTPUT_PREFIX>.hic.part <OUTPUT_PREFIX>.hic

# The .hic and .assembly files were manually curated in Juicebox (v1.11.08) to correct misjoins and ordering/orientation errors, exported as <OUTPUT_PREFIX>.review.assembly.

# The curated assembly was finalized with juicer post:

juicer post -o <OUTPUT_PREFIX> \
  <OUTPUT_PREFIX>.review.assembly \
  <OUTPUT_PREFIX>.liftover.agp \
  <ASSEMBLY>.fasta
