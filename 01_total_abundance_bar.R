library(randomForest)
library(ggplot2)
library(dplyr)

load("data/rf_models.RData")

imp_abundance <- importance(rf_abundance, type = 1)
imp_abundance_df <- data.frame(
  Variable = rownames(imp_abundance),
  Importance = as.numeric(imp_abundance[, 1])
) %>%
  arrange(desc(Importance))

max_imp <- max(imp_abundance_df$Importance)
imp_abundance_df$Importance_norm <- (imp_abundance_df$Importance / max_imp) * 0.10

imp_abundance_df$Variable <- factor(imp_abundance_df$Variable, 
                                     levels = rev(imp_abundance_df$Variable))

get_variable_color <- function(var_name) {
  local_habitat <- c("Structural complexity", "% Consolidated substrate", 
                     "% Hard coral", "% Branching/plating coral", "% Encrusting coral",
                     "% Foliose coral", "% Massive coral", "% Macroalgae",
                     "% Canopy macroalgae", "% Understory macroalgae",
                     "Sargassum height", "Sargassum density")
  seascape <- c("CI coral 200 m", "CI coral 500 m", "CI macroalgae 200 m",
                "CI macroalgae 500 m", "CAI mangrove bay", "CI sand 200 m",
                "CI sand 500 m", "PA intertidal 200 m", "PA intertidal 500 m")
  environmental <- c("Depth", "Turbidity", "Wave height", "Water temperature",
                     "Water velocity")
  biotic <- c("Predator abundance")
  
  if (var_name %in% local_habitat) {
    return("#1E3A8A")
  } else if (var_name %in% seascape) {
    return("#60A5FA")
  } else if (var_name %in% environmental) {
    return("#10B981")
  } else if (var_name %in% biotic) {
    return("#F59E0B")
  } else {
    return("#6B7280")
  }
}

imp_abundance_df$Color <- sapply(imp_abundance_df$Variable, get_variable_color)

p <- ggplot(imp_abundance_df, aes(x = Importance_norm, y = Variable)) +
  geom_bar(stat = "identity", fill = imp_abundance_df$Color, alpha = 0.8) +
  labs(x = "Variable importance", y = "Total abundance", title = "") +
  theme_minimal() +
  theme(axis.text.y = element_text(size = 8), axis.text.x = element_text(size = 8),
        axis.title = element_text(size = 10), plot.margin = margin(5, 5, 5, 5)) +
  scale_x_continuous(expand = c(0, 0), limits = c(0, 0.10))

ggsave("01_total_abundance_bar.png", p, width = 6, height = 8, dpi = 300)

