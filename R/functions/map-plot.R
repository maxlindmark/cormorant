# Define plotting theme for facet_wrap map with years (as in pred-prey-overlap/R/functions/map-plot.R)
theme_facet_map <- function(base_size = 11, base_family = "") {
  theme_sleek(base_size = base_size, base_family = "") +
    theme(
      axis.text.x = element_text(angle = 90),
      legend.direction = "horizontal",
      legend.margin = margin(1, 1, 1, 1),
      legend.box.margin = margin(0, 0, 0, 0),
      legend.spacing.x = unit(0.1, "cm"),
      legend.position.inside = c(0.82, 0.04),
      legend.key.width = unit(1, "cm"),
      legend.key.height = unit(0.3, "cm"),
      legend.text = element_text(size = 6),
      legend.title = element_text(size = 8)
    )
}
