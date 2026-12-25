# IA-16 Toolchain

A Docker image providing the IA-16 GCC toolchain for developing
software targeting 16-bit x86 processors.

Built on Ubuntu 24.04, the image contains a precompiled
IA-16 GCC compiler and GNU Binutils.

The image is published through GitHub Container Registry (GHCR).

## Requirements

- Docker Engine or Docker Desktop

## Download

Pull the latest image:

```bash
docker pull ghcr.io/YOUR_GITHUB_USERNAME/ia16-toolchain:latest
```

## Verify installation

```bash
docker run --rm \
    ghcr.io/YOUR_GITHUB_USERNAME/ia16-toolchain:latest
```

This displays the installed IA-16 GCC version.

## Using the toolchain

Mount your current working directory into the container:

```bash
docker run --rm -it \
    -v "$PWD":/work \
    --entrypoint bash \
    ghcr.io/YOUR_GITHUB_USERNAME/ia16-toolchain:latest
```

Inside the container:

```bash
ia16-elf-gcc --version
ia16-elf-as --version
ia16-elf-ld --version
ia16-elf-objdump --version
```

Your local files are available under `/work`.

## Available tools

The image includes the IA-16 GCC toolchain and GNU Binutils.

| Tool | Description |
|---|---|
| `ia16-elf-gcc` | C compiler |
| `ia16-elf-as` | Assembler |
| `ia16-elf-ld` | Linker |
| `ia16-elf-objdump` | Object file disassembler |
| `ia16-elf-objcopy` | Object file conversion |
| `ia16-elf-ar` | Archive utility |
| `ia16-elf-nm` | Symbol listing |

## Corresponding source code

The Docker image includes the corresponding source archive
and third-party licensing information.

To extract the source archive:

```bash
docker create \
    --name ia16-source \
    ghcr.io/YOUR_GITHUB_USERNAME/ia16-toolchain:latest

docker cp \
    ia16-source:/usr/share/doc/ia16-toolchain/ia16-toolchain-source.tar.gz \
    .

docker cp \
    ia16-source:/usr/share/doc/ia16-toolchain/THIRD_PARTY_NOTICES.md \
    .

docker cp \
    ia16-source:/usr/share/doc/ia16-toolchain/ubuntu-packages.tsv \
    .

docker rm ia16-source
```

Extract the archive:

```bash
tar -xzf ia16-toolchain-source.tar.gz
```

The archive contains the upstream repositories, source
archives, build scripts and source manifest.

See `THIRD_PARTY_NOTICES.md` for additional information.

## Image versions

The following tags are published:

| Tag | Description |
|---|---|
| `latest` | Latest build from the main branch |
| `sha-<commit>` | Image associated with a specific commit |
| `v1.0.0` | Example versioned release |

For reproducible development environments, use a specific
version rather than `latest`.

Example:

```bash
docker pull ghcr.io/YOUR_GITHUB_USERNAME/ia16-toolchain:v1.0.0
```

## Building locally

Clone the repository:

```bash
git clone https://github.com/YOUR_GITHUB_USERNAME/ia16-toolchain.git

cd ia16-toolchain
```

Build the image:

```bash
docker build -t ia16-toolchain .
```

Run it:

```bash
docker run --rm ia16-toolchain
```

## Extending the image

The image can be used as a base for additional development
tools.

For example, to add NASM:

```dockerfile
FROM ghcr.io/YOUR_GITHUB_USERNAME/ia16-toolchain:latest

USER root

RUN apt-get update && apt-get install -y --no-install-recommends \
    nasm \
    && rm -rf /var/lib/apt/lists/*
```

Build the extended image:

```bash
docker build -t ia16-toolchain:nasm .
```

This reuses the existing compiled toolchain without
rebuilding GCC or Binutils.

## Automated builds

GitHub Actions automatically builds and publishes the image
to GitHub Container Registry.

Builds are triggered by:

- Pushes to the `main` branch.
- Version tags (`v*`).
- Manual workflow execution.

GitHub Actions caching is enabled to speed up subsequent builds.

## Upstream projects

- https://gitlab.com/tkchia/build-ia16
- https://gitlab.com/tkchia/gcc-ia16
- https://gitlab.com/tkchia/binutils-ia16

