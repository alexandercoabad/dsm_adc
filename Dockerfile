# Pinned tool environment for the SMACD 2027 entry (Ubuntu 24.04 packages + Sky130 built from pinned commits).
# Build: docker build -t smacd-dsm .   Run: docker run --rm -v $PWD:/work -w /work smacd-dsm make reproduce
# Base image pinned to the digest that ubuntu:24.04 had on 14 Dec 2026 (printed by the CI container job).
FROM ubuntu:24.04@sha256:168a88cc61bdd95c8f871e3903d4e0a525e340c2b28a70dadd6d1503ecc7c391
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
    git ca-certificates build-essential make python3 python3-numpy python3-scipy python3-matplotlib \
    ngspice iverilog yosys klayout netgen-lvs \
    tcl-dev tk-dev libx11-dev libcairo2-dev libgl1-mesa-dev libglu1-mesa-dev m4 \
 && rm -rf /var/lib/apt/lists/*
# Magic 8.3.704 @ 4205ad2, open_pdks @ 0c1f823, sky130_fd_pr @ f62031a (see tools/setup_open_pdks.sh)
COPY tools/setup_open_pdks.sh /opt/setup_open_pdks.sh
RUN bash /opt/setup_open_pdks.sh /opt/eda
ENV PATH=/opt/eda/magicinst/bin:$PATH PDK_ROOT=/opt/eda/pdk/share/pdk PDK=sky130A OPENEDA=/opt/eda
WORKDIR /work
CMD ["make","reproduce"]
