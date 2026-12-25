# Third-Party Software Notices

This Docker image contains software developed and distributed
by third parties.

All third-party software retains its original copyright
notices and license terms.

## IA-16 Toolchain

The toolchain is built using the following upstream project:

- build-ia16
  https://gitlab.com/tkchia/build-ia16

The build scripts fetch the following upstream repositories:

- GCC IA-16
  https://gitlab.com/tkchia/gcc-ia16

- Binutils IA-16
  https://gitlab.com/tkchia/binutils-ia16

- Newlib IA-16
  https://gitlab.com/tkchia/newlib-ia16

- Reenigne
  https://gitlab.com/tkchia/reenigne

- Causeway
  https://gitlab.com/tkchia/causeway

- libi86
  https://gitlab.com/tkchia/libi86

## Additional build dependencies

The build process downloads the following source archives:

- GMP 6.1.2
- MPFR 3.1.5
- MPC 1.0.3
- ISL 0.16.1

These components retain their respective upstream licenses.

## Ubuntu

The Docker image is based on Ubuntu 24.04.

Additional Ubuntu packages are installed during the image build.

The installed package names and versions are recorded in:

/usr/share/doc/ia16-toolchain/ubuntu-packages.tsv

Ubuntu package copyright information and license terms
are available through the corresponding Ubuntu packages.

## Corresponding source code

A corresponding-source archive is included in the published
Docker image:

/usr/share/doc/ia16-toolchain/ia16-toolchain-source.tar.gz

The archive includes:

- Upstream source repositories.
- Git repository metadata and commit identifiers.
- Downloaded source archives.
- Build scripts.
- Source manifest.
- Third-party notices.

The source archive corresponds to the upstream sources
fetched during the image build.

The source archive can be extracted using standard tools.

## License information

The software included in this image is distributed under
its respective upstream licenses.

These include GNU GPL-licensed components and other
separately licensed software.

Please consult the original source repositories and
their accompanying COPYING, LICENSE and copyright files
for the precise terms applicable to each component.

Nothing in this repository is intended to modify,
replace or override the original licenses.

