#' @rdname db_getter_backend
#' @export
get_calpal <- function(db_url = get_db_url("calpal")) {

  check_connection_to_url(db_url)

  # read data
  calpal <- db_url %>%
    data.table::fread(
      sep = ",",
      na.strings = c("", "nd", "--", "n/a", "NoCountry"),
      encoding = "UTF-8",
      drop = c(
        "TABLE",
        "ID",
        "PHASE",
        "LOCUS",
        "CALAGE",
        "CALSTD",
        "SITEINFO",
        "SUBPERIOD",
        "DELTAR",
        "DELTAR_STD"
      ),
      colClasses = "character",
      showProgress = FALSE
    ) %>%
    dplyr::transmute(
      method = .data[["METHOD"]],
      labnr = .data[["LABNR"]],
      c14age = .data[["C14AGE"]],
      c14std = .data[["C14STD"]],
      c13val = .data[["C13"]],
      site = .data[["SITE"]],
      sitetype = .data[["SITETYPE"]],
      period = .data[["PERIOD"]],
      culture = .data[["CULTURE"]],
      material = .data[["MATERIAL"]],
      species = .data[["SPECIES"]],
      country = .data[["COUNTRY"]],
      lat = .data[["LATITUDE"]],
      lon = .data[["LONGITUDE"]],
      shortref = .data[["REFERENCE"]],
      comment = ifelse(
        is.na(.data[["DATABASE"]]),
        NA_character_,
        paste("source database:", .data[["DATABASE"]])
      )
    ) %>%
    add_sourcedb_columns("calpal") %>%
    as.c14_date_list()

  return(calpal)
}
