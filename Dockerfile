## Emacs, make this -*- mode: sh; -*-
##
## Container for altdoc use with mkdocs / mkdocs-material

FROM rocker/r2u

LABEL org.label-schema.license="GPL-2.0" \
      org.label-schema.vcs-url="https://github.com/rocker-org/" \
      org.label-schema.vendor="Rocker Project" \
      maintainer="Dirk Eddelbuettel <edd@debian.org>"

## Tell altdoc to use a non-standard location
ENV ALTDOC_VENV=/opt/venv/altdoc

## Each time we install quarto without having an apt repo, an angle looses its wings
COPY quarto.deb /tmp

## Install what we use and need:
##   - quarto (via a locally fetched .deb as there is nothing better)
##   - altdoc and its dependencies (via r2u)
##   - mkdocs and mkdocs-material (in a venv as we must)
RUN apt update -qq -y \
    && apt upgrade -y --no-install-recommends \
    && dpkg -i /tmp/quarto.deb \
    && rm /tmp/quarto.deb \
    && install.r altdoc \
    && apt install -y python3-venv \
    && python3 -m venv /opt/venv/altdoc \
    && /opt/venv/altdoc/bin/pip3 install mkdocs mkdocs-material

## Until the current main branch gets to CRAN, fetch it locally
RUN installGithub.r etiennebacher/altdoc                  

