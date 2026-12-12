<!-- Arch Linux images with paru, plus ansible, builder, Python, ruff and uv variants, rebuilt daily -->

# Arch Linux container images

Arch Linux container images built on the [official `archlinux/archlinux` image](https://hub.docker.com/r/archlinux/archlinux), with the [paru](https://github.com/Morganamilo/paru) AUR helper pre-installed. Comes as a base image plus ansible, builder, Python, ruff and uv images on top of it, rebuilt daily.

Source: [github.com/its-me/image.archlinux](https://github.com/its-me/image.archlinux)

## Images

### Base

**Base:** `archlinux/archlinux`

Minimal Arch Linux image with paru, installed prebuilt from the [`aur-packages`](https://github.com/its-me/arch-linux-repository) repository, which stays configured in `/etc/pacman.conf`. Intended as a foundation for other images.

```
docker pull 1tsme/archlinux:latest
```

### ansible

**Base:** the Python image

Adds [ansible](https://github.com/ansible-collections/ansible-build-data) (the community package bundle, including `ansible-core`), installed via paru from the `extra` repo.

```
docker pull 1tsme/archlinux:ansible
```

### Builder

**Base:** the base image

Adds AUR build tools (`base-devel`, `github-cli`, `jq`, `namcap`, `openssh`, `pacman-contrib`, `rsync`) for building AUR packages with `makepkg` and `paru`.

```
docker pull 1tsme/archlinux:builder
```

### Python

**Base:** the base image

Adds `python` and `python-pip`.

```
docker pull 1tsme/archlinux:python
```

### ruff

**Base:** the Python image

Adds [ruff](https://github.com/astral-sh/ruff), installed via paru from the `extra` repo.

```
docker pull 1tsme/archlinux:ruff
```

### uv

**Base:** the Python image

Adds [uv](https://github.com/astral-sh/uv), installed via paru from the `extra` repo.

```
docker pull 1tsme/archlinux:uv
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

## License

[MIT](https://github.com/its-me/image.archlinux/blob/main/LICENSE)
