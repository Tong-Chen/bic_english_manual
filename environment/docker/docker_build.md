# Docker environment

## Docker build

With `Dockerfile` and `renv.lock` file in current directory.

```
cd docker
docker buildx build --platform linux/amd64 --progress=plain \
  -t imagegp:r4.4.2_renv --load .
```

## Docker export

```
docker save imagegp:r4.4.2_renv \
  -o imagegp-r4.4.2_renv.tar
  
```

## Using Docker tar file

```
docker load -i imagegp-r4.4.2_renv.tar
docker run --rm -it imagegp-r4.4.2_renv
```

## Docker to singularity (apptainer)

```
apptainer build \
  imagegp-r4.4.2_renv.sif \
  docker-archive://imagegp-r4.4.2_renv.tar

```


## Using singularity (apptainer)

```

```

## Docker build (initial)


Before running, make sure `DESCRIPTION` and `scripts/install_dependencies_renv.R`
in current working directory.

First, construct a base environment.

```
docker buildx build --platform linux/amd64 \
  --progress=plain  -t imagegp:r4.4.2_renv \
  -f docker/Dockerfile_init.Dockerfile
  --load .
```

Second, start this base environment

```
docker run \
  --name imagegp-install \
  --platform linux/amd64 \
  -it \
  imagegp:r4.4.2 \
  bash
```

Troubleshooting 1: If there is a running `imagegp-install`, stop and rm it with the following commands:

```
docker stop imagegp-install
docker rm imagegp-install
```


Copy the following command into the running container:

```
R -q -e '
renv::load("/opt/ImageGP")
renv::install(
  "https://cran.r-project.org/src/contrib/Archive/Deriv/Deriv_4.2.0.tar.gz",
  rebuild = TRUE
)
'

R -q -e '
options(repos = c(CRAN = Sys.getenv("CRAN_MIRROR")))
options(BioC_mirror = Sys.getenv("BIOC_MIRROR"))

renv::load("/opt/ImageGP")
renv::settings$bioconductor.version("3.20")

if (file.exists("renv.lock")) {
  renv::restore(prompt = FALSE)
} else {
  source("scripts/install_dependencies_renv.R")
}
renv::snapshot(type = "implicit", prompt = FALSE)
'
```




