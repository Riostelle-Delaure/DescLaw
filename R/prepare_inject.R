#' Calculation of prepared and injected activity
#'
#' @param dose_MBq_kg Activity per kg (MBq/kg)
#' @param weight Patient weight (kg)
#' @param residual_activity Residual activity in the syringe (MBq)
#'
#' @return A list: A_prepared, A_injected
#' @export
prepare_inject <- function(dose_MBq_kg, weight, residual_activity) {
  A_prepared <- dose_MBq_kg * weight
  A_injected <- A_prepared - residual_activity
  return(list(A_prepared = A_prepared, A_injected = A_injected))
}
