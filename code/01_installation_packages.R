install.packages("C:/Users/BirkeLu/Downloads/ragg_1.5.2.tar.gz", repos = NULL, type = "source")
install.packages("C:/Users/BirkeLu/Downloads/stringi_1.8.7.tar.gz", repos = NULL, type = "source")
install.packages("C:/Users/BirkeLu/Downloads/tidyverse_2.0.0.tar.gz", repos = NULL, type = "source")
install.packages("C:/Users/BirkeLu/Downloads/proxy_0.4-29.tar.gz", repos = NULL, type = "source")
install.packages("C:/Users/BirkeLu/Downloads/e1071_1.7-17.tar.gz", repos = NULL, type = "source")
install.packages("C:/Users/BirkeLu/Downloads/classInt_0.4-11.tar.gz", repos = NULL, type = "source")
install.packages("C:/Users/BirkeLu/Downloads/Rcpp_1.1.1-1.1.tar.gz", repos = NULL, type = "source")
install.packages("C:/Users/BirkeLu/Downloads/wk_0.9.5.tar.gz", repos = NULL, type = "source")
install.packages("C:/Users/BirkeLu/Downloads/s2_1.1.11.tar.gz", repos = NULL, type = "source")
install.packages("C:/Users/BirkeLu/Downloads/units_1.0-1.tar.gz", repos = NULL, type = "source")
install.packages("C:/Users/BirkeLu/Downloads/sf_1.1-1.tar.gz", repos = NULL, type = "source")



library(sf)

base <- "https://geoportal.freiburg.de/wfs/gut_parken/gut_parken"

base <- "https://geoportal.freiburg.de/wfs/gut_parken/gut_parken"
cap_url <- paste0(
  base,
  "?SERVICE=WFS&VERSION=2.0.0&REQUEST=GetCapabilities"
)

download.file(cap_url, "capabilities.xml", mode = "wb", method = "libcurl")

library(sf)

dat <- st_read("gut_parken.gml")  # oder .geojson/.xml, je nachdem was du speicherst
