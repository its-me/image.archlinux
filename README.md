# Arch Linux container images

Arch Linux container images built on the [official `archlinux/archlinux` image](https://hub.docker.com/r/archlinux/archlinux), with the [paru](https://github.com/Morganamilo/paru) AUR helper pre-installed. Comes as a base image plus ansible, builder, Python, ruff and uv images on top of it, rebuilt daily.

## Images

### Base

**Dockerfile:** [`Dockerfile`](Dockerfile)\
**Base:** `archlinux/archlinux`

Minimal Arch Linux image with paru, installed prebuilt from the [`aur-packages`](https://github.com/its-me/arch-linux-repository) repository, which stays configured in `/etc/pacman.conf`. Intended as a foundation for other images.

```
docker pull ghcr.io/its-me/archlinux:latest
```

### ansible

**Dockerfile:** [`Dockerfile.ansible`](Dockerfile.ansible)\
**Base:** the Python image

Adds [ansible](https://github.com/ansible-collections/ansible-build-data) (the community package bundle, including `ansible-core`), installed via paru from the `extra` repo.

```
docker pull ghcr.io/its-me/archlinux:ansible
```

### Builder

**Dockerfile:** [`Dockerfile.builder`](Dockerfile.builder)\
**Base:** the base image

Adds AUR build tools (`base-devel`, `github-cli`, `jq`, `namcap`, `openssh`, `pacman-contrib`, `rsync`) for building AUR packages with `makepkg` and `paru`.

```
docker pull ghcr.io/its-me/archlinux:builder
```

### Python

**Dockerfile:** [`Dockerfile.python`](Dockerfile.python)\
**Base:** the base image

Adds `python` and `python-pip`.

```
docker pull ghcr.io/its-me/archlinux:python
```

### ruff

**Dockerfile:** [`Dockerfile.ruff`](Dockerfile.ruff)\
**Base:** the Python image

Adds [ruff](https://github.com/astral-sh/ruff), installed via paru from the `extra` repo.

```
docker pull ghcr.io/its-me/archlinux:ruff
```

### uv

**Dockerfile:** [`Dockerfile.uv`](Dockerfile.uv)\
**Base:** the Python image

Adds [uv](https://github.com/astral-sh/uv), installed via paru from the `extra` repo.

```
docker pull ghcr.io/its-me/archlinux:uv
```

## Tags

| Tag | Description |
|-----|-------------|
| `latest` | Base image |
| `YYMMDD` | Date-stamped base image |
| `ansible` | ansible image |
| `ansible-YYMMDD` | Date-stamped ansible image |
| `builder` | Builder image |
| `builder-YYMMDD` | Date-stamped builder image |
| `python` | Python image |
| `python-YYMMDD` | Date-stamped Python image |
| `ruff` | ruff image |
| `ruff-YYMMDD` | Date-stamped ruff image |
| `uv` | uv image |
| `uv-YYMMDD` | Date-stamped uv image |

## Platforms

`linux/amd64`

## Registries

| Registry | Image |
|----------|-------|
| GitHub Container Registry | [`ghcr.io/its-me/archlinux`](https://ghcr.io/its-me/archlinux) |
| Docker Hub | [`1tsme/archlinux`](https://hub.docker.com/r/1tsme/archlinux) |
| Quay.io | [`quay.io/itsme/archlinux`](https://quay.io/repository/itsme/archlinux) |

## How it's built

- `daily-images.yaml` rebuilds and republishes every image daily at 09:30 UTC; `build-images.yaml` does the same on pushes to `main` and on manual dispatch
- Each image is built and pushed to GHCR, then copied to Docker Hub and Quay.io
- Arch is rolling-release, so there is no upstream version to tag; each image instead carries an `org.opencontainers.image.version` label set to a hash of its installed package list (visible via `docker inspect`)

## License

[MIT](LICENSE)
