#' Radioactive decay
#'
#' @param A0 Initial activity (MBq)
#' @param t_minutes Elapsed time (min)
#' @param T12 Half-life (min)
#'
#' @return Remaining activity A(t)
#' @export
decay <- function(A0, t_minutes, T12) {
  lambda <- log(2) / T12
  A_t <- A0 * exp(-lambda * t_minutes)
  return(A_t)
}
