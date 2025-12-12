#' Complete analysis of an FDG PET exam
#'
#' @param params List containing: dose_MBq_kg, weight, residual_activity, t_acq, T12
#' @param plot Display the plot?
#' @param times_seq Time sequence for plotting
#'
#' @return List: A_prepared, A_injected, A_at_acq
#' @export
analyze_and_plot <- function(params, plot = TRUE, times_seq = seq(0, 240, 1)) {
  # calculations
  pi <- prepare_inject(params$dose_MBq_kg, params$weight, params$residual_activity)
  A_prepared <- pi$A_prepared
  A_injected <- pi$A_injected
  A_at_acq <- decay(A_injected, params$t_acq, params$T12)

  # display
  message("FDG PET Analysis")
  message("Prepared activity: ", A_prepared, " MBq")
  message("Injected activity: ", A_injected, " MBq")
  message("Activity at acquisition: ", round(A_at_acq, 2), " MBq")

  # plot
  if (plot) {
    curve <- decay(A_injected, times_seq, params$T12)
    plot(times_seq, curve, type = "l", lwd = 2,
         xlab = "Time (min)", ylab = "Activity (MBq)",
         main = "FDG Radioactive Decay")
    abline(v = params$t_acq, lty = 2)
  }

  return(list(A_prepared = A_prepared, A_injected = A_injected, A_at_acq = A_at_acq))
}
