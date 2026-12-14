# kazakh-genome-assembly

Code for the de novo chromosome-scale assembly of two Kazakh genomes (KZ1, KZ2)
using Oxford Nanopore reads, optical genome mapping, Hi-C and short reads.

## Scripts

| Script | Step |
|---|---|
| `contig-assembly.sh` | Contig assembly and polishing |
| `hifiasm-assembly.sh` | Haplotype-resolved assembly |
| `hic-scaffolding.sh` | Hi-C mapping and YaHS scaffolding |
| `hic-scaffolding-3d-dna.sh` | Alternative scaffolding |
| `manual-curation-yahs.sh` | Manual curation of Hi-C scaffolds |
| `contamination-check.sh` | Contamination screening |
| `completeness-assessment.sh` | BUSCO and compleasm |
| `k-mer-analysis.sh` | Merqury quality assessment |
| `inspector-analysis.sh` | Assembly error evaluation |
| `svimasm-sv-discovery.sh` | SV calling with SVIM-asm |
| `pav-sv-discovery.sh` | SV calling with PAV |
| `sniffles2-sv-discovery.sh` | SV calling with Sniffles2 |
| `truvari-merge.sh` | SV filtering and merging |
| `gene-annotation.sh` | Gene annotation with Liftoff |
| `repeat-annotation.sh` | Repeat annotation with RepeatMasker |

## Usage

The scripts are command templates. Install the required tools, replace the file
names and placeholders with your own, and run the commands step by step.


## License

This code is released under the MIT License.
