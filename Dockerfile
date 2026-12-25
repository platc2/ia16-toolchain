FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

# Install build dependencies.
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    git \
    wget \
    flex \
    bison \
    texinfo \
    perl \
    python3 \
    gawk \
    autoconf \
    automake \
    libtool \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Download a fixed version of the IA-16 build scripts.
WORKDIR /opt

RUN git clone \
    --branch 20230928 \
    --depth 1 \
    https://gitlab.com/tkchia/build-ia16.git

WORKDIR /opt/build-ia16

# Fetch upstream sources and build the toolchain.
RUN ./fetch.sh \
    && ./build.sh clean binutils prereqs gcc1

# The DJGPP compiler is downloaded by fetch.sh but is not
# needed by this Linux-hosted IA-16 ELF toolchain.
# Remove it rather than redistribute an unused binary.
RUN rm -rf \
    /opt/build-ia16/djgpp \
    /opt/build-ia16/djgpp-linux64-gcc720.tar.bz2

# Include third-party licensing information.
COPY THIRD_PARTY_NOTICES.md \
    /opt/build-ia16/THIRD_PARTY_NOTICES.md

# Record exact upstream repository commits and downloaded
# source archive checksums used for this build.
RUN { \
    echo "IA-16 Toolchain Source Manifest"; \
    echo "================================"; \
    echo; \
    echo "Build scripts release: 20230928"; \
    echo; \
    echo "Upstream Git repositories:"; \
    echo; \
    find /opt/build-ia16 \
        -type d -name .git -prune -print0 \
        | sort -z \
        | while IFS= read -r -d '' git_dir; do \
            repo="${git_dir%/.git}"; \
            echo "Repository: ${repo#/opt/build-ia16/}"; \
            echo "Commit: $(git -C "$repo" rev-parse HEAD)"; \
            echo; \
        done; \
    echo "Downloaded source archive checksums:"; \
    echo; \
    find /opt/build-ia16 -maxdepth 1 -type f \
        \( -name '*.tar.gz' -o -name '*.tar.bz2' -o -name '*.tar.xz' \) \
        -print0 \
        | sort -z \
        | xargs -0 -r sha256sum; \
    } > /opt/build-ia16/SOURCE-MANIFEST.txt

# Record installed Ubuntu package versions.
RUN mkdir -p /usr/share/doc/ia16-toolchain \
    && dpkg-query -W \
        -f='${binary:Package}\t${Version}\n' \
        > /usr/share/doc/ia16-toolchain/ubuntu-packages.tsv \
    && cp /opt/build-ia16/SOURCE-MANIFEST.txt \
        /usr/share/doc/ia16-toolchain/

# Create a corresponding-source archive.
# Exclude generated binaries, build directories and the
# unused precompiled DJGPP compiler.
RUN tar -czf \
    /usr/share/doc/ia16-toolchain/ia16-toolchain-source.tar.gz \
    --exclude='build-ia16/prefix' \
    --exclude='build-ia16/prefix-*' \
    --exclude='build-ia16/build' \
    --exclude='build-ia16/build2' \
    --exclude='build-ia16/build-*' \
    --exclude='build-ia16/*.log' \
    --exclude='build-ia16/djgpp' \
    --exclude='build-ia16/djgpp-linux64-gcc720.tar.bz2' \
    -C /opt build-ia16

# Make the compiler available through PATH.
ENV PATH="/opt/build-ia16/prefix/bin:${PATH}"

WORKDIR /work

CMD ["ia16-elf-gcc", "--version"]

