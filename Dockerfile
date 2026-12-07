FROM archlinux/archlinux:latest

# paru comes prebuilt from its-me/arch-linux-repository instead of being built
# from the AUR. The repository stays configured (after the official ones, so
# they win on any name clash), which lets "pacman -Syu" / "paru -Syu" keep paru
# up to date. Its packages are unsigned, hence "SigLevel = Optional TrustAll".
RUN printf '\n[aur-packages]\nSigLevel = Optional TrustAll\nServer = https://github.com/its-me/arch-linux-repository/releases/download/latest\n' >> /etc/pacman.conf && \
    pacman -Syu --noconfirm && \
    pacman -S --noconfirm sudo paru && \
    yes | paru -Scc

# Placed last so it doesn't invalidate the cache for the RUN layers above when
# VERSION changes between the hash-resolving build and the labeled push.
ARG VERSION
LABEL org.opencontainers.image.version=$VERSION
LABEL org.opencontainers.image.source=https://github.com/its-me/image.archlinux
LABEL org.opencontainers.image.title="archlinux"
LABEL org.opencontainers.image.description="Arch Linux image with paru (AUR helper) installed"
LABEL org.opencontainers.image.licenses="MIT"
LABEL org.opencontainers.image.authors="Sergey Kanafyev <sergeykanafyev@gmail.com>"
