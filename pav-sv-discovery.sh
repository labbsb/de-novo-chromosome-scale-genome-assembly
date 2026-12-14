# PAV

# PAV was run via Docker (becklab/pav:latest), with per-run configuration (config.json, assemblies.tsv) prepared in advance for each sample/reference combination:

docker run --rm -v /data:/data --user "$(id -u):$(id -g)" \
    -e HOME="<RUN_DIR>" -e MPLCONFIGDIR=/tmp \
    --workdir "<RUN_DIR>" becklab/pav:latest -c <CORES>
