# Filtering was performed using bcftools view -i:
# PAV — additional SNV exclusion (SVTYPE=SNV records are specific to PAV output)
bcftools view -i 'INFO/SVTYPE!="SNV" && INFO/SVTYPE!="BND" && \
  (INFO/SVLEN>=50 || INFO/SVLEN<=-50)' \
  <pav_input.vcf[.gz]> -O z -o <pav_output.svonly.vcf.gz>

# SVIM-asm and Sniffles2 — no SNV records present, size + BND filter only
bcftools view -i 'INFO/SVTYPE!="BND" && (INFO/SVLEN>=50 || INFO/SVLEN<=-50)' \
  <caller_input.vcf[.gz]> -O z -o <caller_output.svonly.vcf.gz>


# Filtered files were bgzip-compressed (-O z) and indexed prior to merging:
tabix -p vcf <caller_output.svonly.vcf.gz>


# Merging and consensus (Truvari collapse)

# Filtered, SV-only VCFs from PAV, SVIM-asm, and Sniffles2 were merged per sample-reference combination using:

# Merge the three SV-only, indexed VCFs (one per caller) for a given sample-reference combination
bcftools merge -m none \
  <pav_output.svonly.vcf.gz> \
  <svimasm_output.svonly.vcf.gz> \
  <sniffles_output.svonly.vcf.gz> \
  | bgzip > <merged_output.vcf.gz>

tabix <merged_output.vcf.gz>


# Consensus SVs were then derived with Truvari:
truvari collapse \
  -i <merged_output.vcf.gz> \
  -o <consensus_output.vcf> \
  -c <collapsed_records_output.vcf> \
  --intra
