library(randomForest)
library(ggplot2)
library(dplyr)

load("data/rf_models.RData")

imp_distinctness <- importance(rf_distinctness, type = 1)
imp_distinctness_df <- data.frame(
  Variable = rownames(imp_distinctness),
  Importance = as.numeric(imp_distinctness[, 1])
) %>%
  arrange(desc(Importance))

max_abs_imp <- max(abs(imp_distinctness_df$Importance))
imp_distinctness_df$Importance_norm <- (imp_distinctness_df$Importance / max_abs_imp) * 0.02

imp_distinctness_df$Variable <- factor(imp_distinctness_df$Variable, 
                                        levels = rev(imp_distinctness_df$Variable))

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

imp_distinctness_df$Color <- sapply(imp_distinctness_df$Variable, get_variable_color)

p <- ggplot(imp_distinctness_df, aes(x = Importance_norm, y = Variable)) +
  geom_bar(stat = "identity", fill = imp_distinctness_df$Color, alpha = 0.8) +
  geom_vline(xintercept = 0, linetype = "solid", color = "black", linewidth = 0.5) +
  labs(x = "Variable importance", y = "Taxonomic distinctness", title = "") +
  theme_minimal() +
  theme(axis.text.y = element_text(size = 8), axis.text.x = element_text(size = 8),
        axis.title = element_text(size = 10), plot.margin = margin(5, 5, 5, 5)) +
  scale_x_continuous(expand = c(0, 0), limits = c(-0.02, 0.02))

ggsave("02_taxonomic_distinctness_bar.png", p, width = 6, height = 8, dpi = 300)

