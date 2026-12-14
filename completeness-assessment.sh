# BUSCO 

# Genome completeness was assessed using BUSCO (v6.0.0), run in a conda environment, against the primates_odb12 lineage dataset (creation date: 2025-07-01; 13 genomes; 11,834 BUSCOs), run in genome mode with miniprot as the gene predictor.

busco \
    -i <INPUT_FASTA> \
    -l primates_odb12 \
    -o <OUTPUT_DIR> \
    -m genome
 
# Compleasm 

# Genome completeness was additionally assessed using compleasm (v0.2.9, Docker image huangnengcsu/compleasm:v0.2.9) against the primates lineage dataset (primates_odb12).

docker run --rm \
  -v <HOST_DATA_DIR>:<HOST_DATA_DIR> \
  huangnengcsu/compleasm:v0.2.9 \
  compleasm run \
    -a <INPUT_FASTA> \
    -o <OUTPUT_DIR> \
    -t 16 \
    -l primates \
    -L <LINEAGE_DIR>
