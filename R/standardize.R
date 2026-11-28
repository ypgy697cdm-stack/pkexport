standardize_pk_data <- function(doses, levels, covariates) {
  if (!is.numeric(doses$DOSE_TIME_HR) | !is.numeric(levels$DRAW_TIME_HR)) {
    stop("DOSE_TIME_HR and DRAW_TIME_HR must be numbers (hours).")
  }
  doses2 <- dplyr::mutate(doses, CLOCK = DOSE_TIME_HR, EVENT = "dose",
                          AMT = AMT_MG, DUR = INF_DUR_HR, CONC = NA)
  levels2 <- dplyr::mutate(levels, CLOCK = DRAW_TIME_HR, EVENT = "level",
                           AMT = NA, DUR = NA, CONC = CONC_MGL)
  keep <- c("ID", "CLOCK", "EVENT", "AMT", "DUR", "CONC")
  doses2 <- doses2[, keep]
  levels2 <- levels2[, keep]
  
  all_rows <- rbind(doses2, levels2)

  all_rows <- dplyr::arrange(all_rows, ID, CLOCK)

  all_rows <- dplyr::group_by(all_rows, ID)
  all_rows <- dplyr::mutate(all_rows, TIME = CLOCK - min(CLOCK[EVENT == "dose"]))
  all_rows <- dplyr::ungroup(all_rows)

  all_rows$TAD <- NA
  last_dose <- NA
  for (i in 1:nrow(all_rows)) {
    if (i == 1 || all_rows$ID[i] != all_rows$ID[i - 1]) {
      last_dose <- NA
    }
    if (all_rows$EVENT[i] == "dose") {
      last_dose <- all_rows$TIME[i] 
    } else {
      all_rows$TAD[i] <- all_rows$TIME[i] - last_dose
    }
  }

  all_rows <- dplyr::left_join(all_rows, covariates, by = "ID")

  all_rows <- dplyr::select(all_rows, ID, TIME, EVENT, AMT, DUR, CONC, TAD,
                            AGE, SEX, WT_KG, SCR_MGDL)
  as.data.frame(all_rows)
}
