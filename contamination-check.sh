# Foreign organism contamination

# Assemblies were screened using FCS-GX (git:v0.5.5; sqlite:3.46.1), run via Docker, against the FCS-GX reference database (build date: 2023-01-24). 

# The reference database was first downloaded using:

python3 fcs.py db get --mft "https://ncbi-fcs-gx.s3.amazonaws.com/gxdb/latest/all.manifest" --dir <GXDB_DIR>

# The assembly was then screened with:

python3 fcs.py --no-report-analytics screen genome \
  --fasta <INPUT_FASTA> \
  --out-dir <OUTPUT_DIR> \
  --gx-db <GX_DB_PATH> \
  --tax-id 9606


# Adaptor and vector contamination

# Assemblies were screened using FCS-adaptor (v0.5.5), run via Docker (v29.1.3) in eukaryote mode.

# The FCS-adaptor runner script was downloaded using:
curl -LO https://github.com/ncbi/fcs/raw/main/dist/run_fcsadaptor.sh

# Each assembly was then screened with:
./run_fcsadaptor.sh \
  --fasta-input <INPUT_FASTA> \
  --output-dir <OUTPUT_DIR> \
  --euk

# Adaptor contamination in KZ1 was cleaned by hard-masking the two internal matches with fcs.py clean genome, using FCS-GX (git:v0.5.5; sqlite:3.46.1) via Docker:

curl -LO https://github.com/ncbi/fcs/raw/main/dist/fcs.py

python3 fcs.py clean genome \
  --action-report <OUTPUT_DIR>/fcs_adaptor_report.mask.txt \
  --output <CLEAN_FASTA> \
  --contam-fasta-out <CONTAM_FASTA> \
  < <INPUT_FASTA>
