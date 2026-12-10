#' Is R running in a xeus-r kernel?
#'
#' Tests whether the current R session is embedded in a running xeus-r
#' Jupyter kernel. hera's functions forward to the kernel when it is, and
#' fall back otherwise.
#'
#' @return `TRUE` in a xeus-r kernel, `FALSE` otherwise.
#'
#' @examples
#' is_xeusr()
#'
#' @export
is_xeusr <- function() {
  embedding <- getLoadedDLLs()[["(embedding)"]]

  !is.null(embedding) &&
    "xeusr_kernel_info_request" %in%
      names(getDLLRegisteredRoutines(embedding)$.Call)
}
