
kitas <- sf::st_read("data/kindertageseinrichtungen.gpkg")
stadtbezirke <- sf::st_read("data/stadtbezirke.gpkg")
str(kitas)

library(sf)
library(ggplot2)

ggplot(kitas) +
  geom_sf(aes(color = freie_plaetze_total), size = 2, alpha = 0.8) +
  scale_color_viridis_c(option = "plasma", na.value = "grey80") +
  labs(
    title = "Kitas in Freiburg",
    subtitle = "Farbe = Anzahl freier Plätze",
    color = "Freie Plätze"
  ) +
  theme_minimal()

library(ggplot2)

ggplot() +
  geom_sf(data = stadtbezirke, fill = "grey95", color = "grey60") +
  geom_sf(data = kitas,
          aes(size = freie_plaetze_total,
              color = freie_plaetze_total)) +
  scale_color_viridis_c() +
  theme_void()
