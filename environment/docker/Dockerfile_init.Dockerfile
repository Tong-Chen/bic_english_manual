#FROM docker.xuanyuan.run/rocker/r-ver:4.4.3
FROM rocker/r-ver:4.4.2

ARG CRAN_MIRROR=https://cloud.r-project.org
ARG BIOC_MIRROR=https://bioconductor.org

ENV DEBIAN_FRONTEND=noninteractive
ENV RENV_PROJECT=/opt/ImageGP
ENV RENV_CONFIG_AUTOLOADER_ENABLED=TRUE
ENV RENV_PATHS_CACHE=/opt/renv/cache

WORKDIR /opt/ImageGP

RUN apt-get update && apt-get install -y --no-install-recommends \
    software-properties-common \
    && add-apt-repository universe \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
    build-essential \
    gfortran \
    git \
    curl \
    ca-certificates \
    wget \
    pkg-config \
    libcurl4-openssl-dev \
    libssl-dev \
    libxml2-dev \
    libgit2-dev \
    libfontconfig1-dev \
    libfreetype6-dev \
    libharfbuzz-dev \
    libfribidi-dev \
    libpng-dev \
    libjpeg-dev \
    libtiff-dev \
    libcairo2-dev \
    libxt-dev \
    libglpk-dev \
    libgsl-dev \
    libsqlite3-dev \
    ghostscript \
    pandoc \
    fonts-dejavu \
    fonts-liberation \
    cmake \
    libuv1-dev \
    libmagick++-dev \
    libmagickwand-dev \
    libmagickcore-dev \
    imagemagick \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

RUN export PATH="$HOME/.cargo/bin:$PATH"

COPY . /opt/ImageGP



CMD ["R"]

