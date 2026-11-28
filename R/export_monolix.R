to_monolix <- function(data, file = NULL) {

  stopifnot(is.data.frame(data))
  needed <- c("ID", "TIME", "EVENT", "AMT", "DUR", "CONC")
  missing_cols <- needed[!(needed %in% names(data))]
  if (length(missing_cols) > 0) {
    stop("data is missing these columns: ", paste(missing_cols, collapse = ", "))
  }
  if (!all(data$EVENT %in% c("dose", "level"))) {
    stop("EVENT must be \"dose\" or \"level\" in every row")
  }

  out <- data %>%
    mutate(EVID = ifelse(EVENT == "dose", 1, 0),
           MDV  = ifelse(EVENT == "dose", 1, 0))

  out <- out %>%
    rename(DV = CONC, TINF = DUR)

  monolix_cols <- c("ID", "TIME", "AMT", "TINF", "DV", "EVID", "MDV")
  drop_cols <- c("EVENT", "TAD")
  cov_cols <- names(out)[!(names(out) %in% c(monolix_cols, drop_cols))]

  out <- out %>%
    select(all_of(monolix_cols), all_of(cov_cols))

  if (!is.null(file)) {
    write_csv(out, file, na = ".")
  }

  out
}
