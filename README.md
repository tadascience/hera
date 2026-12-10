# hera

<!-- badges: start -->
[![Lifecycle: experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
[![R-CMD-check](https://github.com/tadascience/hera/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/tadascience/hera/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

hera is the R package for extending [xeus-r](https://github.com/jupyter-xeus/xeus-r),
the Jupyter kernel for R. Packages and notebooks use it to give R objects
rich representations, publish display data, and communicate with the
front end through comms.

The kernel works without hera: hera adds extension points. Loading it has
no side effects, and its functions degrade gracefully outside a kernel, so
packages can depend on it.

hera is being moved here from xeus-r, where it was the kernel's own R code
([jupyter-xeus/xeus-r#314](https://github.com/jupyter-xeus/xeus-r/issues/314)).
Its extension points will arrive gradually.

## Installation

Install the development version from GitHub:

``` r
# install.packages("pak")
pak::pak("tadascience/hera")
```

## Example

``` r
library(hera)

# TRUE in a xeus-r notebook, FALSE elsewhere
is_xeusr()
```

## Compatibility with xeus-r

hera calls the kernel through an API that xeus-r provides to R code. Its
version changes only when the API changes in ways that break hera, and the
kernel lists what it supports, so hera and xeus-r are released
independently. Outside a kernel, or in a kernel that is too old, hera's
functions fall back, or signal an error that says so.

| hera | Kernel API | First xeus-r release with it |
| --- | --- | --- |
| 0.7.0 | 1 | 0.12.0 |
