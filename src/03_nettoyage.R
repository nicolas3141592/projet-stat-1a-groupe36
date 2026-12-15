source("src/01_initialisation.R")

loto <- loto_raw |>
  mutate(
    date_de_tirage = lubridate::dmy(date_de_tirage), # conversion en format date
    annee_numero_de_tirage = paste0(
      year(date_de_tirage),
      stringr::str_sub(as.character(annee_numero_de_tirage), -3)
    )
  ) |>
  rename(id = annee_numero_de_tirage)

loto <- loto |>
  mutate(jour_de_tirage = stringr::str_trim(jour_de_tirage))

loto <- loto |> 
  select(-(33:50), -date_de_forclusion)

aws.s3::s3write_using(
  loto,
  FUN = write.csv,
  bucket = "nicolas3141592",
  object = "loto.csv",
  row.names = FALSE
)