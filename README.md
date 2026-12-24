![GitHub Downloads (all assets, all releases)](https://img.shields.io/github/downloads/dariogriffo/osv-scanner-debian/total)
![GitHub Downloads (all assets, latest release)](https://img.shields.io/github/downloads/dariogriffo/osv-scanner-debian/latest/total)
![GitHub Release](https://img.shields.io/github/v/release/dariogriffo/osv-scanner-debian)
![GitHub Release Date](https://img.shields.io/github/release-date/dariogriffo/osv-scanner-debian)

<h1>
   <p align="center">
     <a href="https://google.github.io/osv-scanner/"><img src="https://github.com/dariogriffo/osv-scanner-debian/blob/main/osv-scanner-logo.svg" alt="OSV-Scanner Logo" width="128" style="margin-right: 20px"></a>
     <a href="https://www.debian.org/"><img src="https://github.com/dariogriffo/osv-scanner-debian/blob/main/debian-logo.png" alt="Debian Logo" width="104" style="margin-left: 20px"></a>
     <br>OSV-Scanner for Debian
   </p>
</h1>
<p align="center">
 OSV-Scanner finds known vulnerabilities in your project's dependencies and container images, using the data from OSV.dev.
</p>

# OSV-Scanner for Debian

This repository contains build scripts to produce the _unofficial_ Debian packages
(.deb) for [OSV-Scanner](https://github.com/google/osv-scanner/) hosted at [deb.griffo.io](https://deb.griffo.io)

Currently supported distros are:
- Debian Bookworm (v12), Trixie (v13), Forky (v14), Sid
- Ubuntu Jammy (22.04), Noble (24.04), Questing (25.10), Resolute (26.04), Stonking (26.10)

Supported architectures:
- amd64 (x86_64) - All distributions
- arm64 (aarch64) - All distributions

Upstream publishes no i386, armhf, ppc64el, riscv64 or s390x Linux binaries, so
those architectures are not available.

OSV-Scanner is a statically linked Go binary (upstream's own release build,
checked against upstream's `osv-scanner_SHA256SUMS`). Its only dependency is
`ca-certificates`. Neither Debian nor Ubuntu ships it.

### Network use and offline mode

By default `osv-scanner` sends the names and versions of the packages it finds
(never source code) to the [OSV.dev](https://osv.dev) API at `api.osv.dev`.
Transitive dependency resolution for Maven and Python manifests also queries
`deps.dev` and the package registries, and `scan image` pulls remote images
from their registry.

For air-gapped or private use, download the vulnerability databases once and
then scan with `--offline`, which makes no network requests at all:

```sh
osv-scanner scan source --offline-vulnerabilities --download-offline-databases -r .
osv-scanner scan source --offline -r .
```

The databases live in `$OSV_SCANNER_LOCAL_DB_CACHE_DIRECTORY`, or in
`~/.cache/osv-scalibr/<ecosystem>/all.zip` when it is not set.

### Optional tools

`docker` (or `podman`) is used to scan a local image by name (`--archive` scans
a saved image tarball without either), and `go` / `cargo` for call analysis.
None of them is a dependency.

### Updates come through apt

OSV-Scanner has no self-updater. Upstream ships no shell completion scripts and
no man page, so the package installs only `/usr/bin/osv-scanner` and its docs.

This is an unofficial community project to provide a package that's easy to
install on Debian. If you're looking for the OSV-Scanner source code, see
[OSV-Scanner](https://github.com/google/osv-scanner/).

## Install/Update

📖 **Step-by-step install guide:** [Debian](https://deb.griffo.io/install-latest-osv-scanner-in-debian.html) · [Ubuntu](https://deb.griffo.io/install-latest-osv-scanner-in-ubuntu.html)

### The Debian way

> ⚠️ **apt access requires a yearly subscription**
> ([deb.griffo.io](https://deb.griffo.io)). To use this tool for free, download
> the .deb from the [Releases](https://github.com/dariogriffo/osv-scanner-debian/releases) page
> and install it manually (see below).

```sh
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://deb.griffo.io/EA0F721D231FDD3A0A17B9AC7808B4DD62C41256.asc | sudo gpg --dearmor --yes -o /etc/apt/keyrings/deb.griffo.io.gpg
echo "deb [signed-by=/etc/apt/keyrings/deb.griffo.io.gpg] https://deb.griffo.io/apt $(lsb_release -sc 2>/dev/null) main" | sudo tee /etc/apt/sources.list.d/deb.griffo.io.list
sudo apt update
sudo apt install -y osv-scanner
```

### Manual Installation

1. Download the .deb package for your architecture from
   the [Releases](https://github.com/dariogriffo/osv-scanner-debian/releases) page.
2. Install the downloaded .deb package.

```sh
sudo apt install ./<filename>.deb
```
## Updating

To update to a new version, just follow any of the installation methods above. There's no need to uninstall the old version; it will be updated correctly.

## Building

### Build for single architecture
```sh
./build.sh <osv_scanner_version> <build_version> <architecture>
# Example: ./build.sh 2.8.1 1 arm64
```

### Build for all architectures
```sh
./build.sh <osv_scanner_version> <build_version> all
# Example: ./build.sh 2.8.1 1 all
```

## Roadmap

- [x] Produce a .deb package on GitHub Releases
- [x] Set up a debian mirror for easier updates
- [x] Multi-architecture support (amd64, arm64)

## Disclaimer

- This repo is not open for issues related to OSV-Scanner. This repo is only for _unofficial_ Debian packaging.
