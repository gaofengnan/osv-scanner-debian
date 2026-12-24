<div align="center">

# OSV-Scanner

> Fork of [dariogriffo/osv-scanner-debian](https://github.com/dariogriffo/osv-scanner-debian) (MIT); the original packaging is by Dario Griffo. Served at [deb.gaofn.xyz](https://deb.gaofn.xyz) for Debian 12 (bookworm) and 13 (trixie).

**Find known vulnerabilities in your project's dependencies, using the data from OSV.dev.**

![GitHub Release](https://img.shields.io/github/v/release/google/osv-scanner?display_name=tag)
![GitHub License](https://img.shields.io/github/license/google/osv-scanner)

</div>

## About

OSV-Scanner reads lockfiles and manifests (npm, pnpm, yarn, PyPI, Poetry,
uv, Go modules, Cargo, Maven, Gradle, NuGet, Composer, RubyGems and more),
SBOMs, git submodules and container images, including their Debian, Ubuntu
and Alpine OS packages, and checks every package against the
[OSV.dev](https://osv.dev) database.

```sh
osv-scanner scan source -r .            # scan a project recursively
osv-scanner scan image debian:trixie    # scan a container image
osv-scanner fix -M package.json -L package-lock.json   # suggest upgrades
```

## Network use

By default osv-scanner sends the names and versions of the packages it found
(never your source code) to the OSV.dev API (`api.osv.dev`). Transitive
dependency resolution for Maven and Python manifests also talks to `deps.dev`
and the package registries, and `scan image` pulls remote images from their
registry.

To keep everything on the machine, use offline mode:

```sh
# once, or whenever you want fresh data: download the databases
osv-scanner scan source --offline-vulnerabilities --download-offline-databases -r .
# afterwards: no network requests at all
osv-scanner scan source --offline -r .
```

The databases are stored under `$OSV_SCANNER_LOCAL_DB_CACHE_DIRECTORY`, or in
`~/.cache/osv-scalibr/<ecosystem>/all.zip` when it is not set.

## Optional tools

- `docker` (or `podman`) to scan a local image by name; `--archive` scans a
  saved image tarball without either.
- `go` and `cargo` for call analysis (whether your code actually reaches the
  vulnerable function), which is skipped when they are missing.

## Shell completion

Upstream ships no shell completion scripts and no man page; use
`osv-scanner <command> --help`.

## Updates

osv-scanner has no self-updater. Updates come through apt.

**[Read the documentation](https://google.github.io/osv-scanner/)**
