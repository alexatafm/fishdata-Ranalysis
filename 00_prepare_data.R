# load data and fit models.

library(randomForest)
library(ggplot2)
library(dplyr)

data <- read.csv("data/MultivariateRandomForest.csv", stringsAsFactors = FALSE)
predictor_cols <- c(
  "StructuralComplexity",
  "PercentConsolidatedSubstrate",
  "PercentHardCoral",
  "PercentBranchingPlatingCoral",
  "PercentEncrustingCoral",
  "PercentFolioseCoral",
  "PercentMassiveCoral",
  "PercentMacroalgae",
  "PercentCanopyMacroalgae",
  "PercentUnderstoryMacroalgae",
  "SargassumHeight",
  "SargassumDensity",
  "CI_Coral_200m",
  "CI_Coral_500m",
  "CI_Macroalgae_200m",
  "CI_Macroalgae500m",
  "CAI_Mangrove",
  "CI_Sand_200m",
  "CI_Sand_500m",
  "PropArea_Intertidal_200m",
  "PropArea_Intertidal_500m",
  "Depth",
  "Turbidity",
  "WaveHeight",
  "WaterTemperature",
  "WaterVelocity",
  "PredatorAbundance"
)

# only macroalgae sites (Whatever the fuck this means)
data_clean <- data %>%
  filter(Habitat == "Macroalgae") %>%
  filter(!is.na(TotalAbudance) & !is.na(TaxonomicDistinctness))

predictors <- data_clean[, predictor_cols]
predictors[is.na(predictors)] <- 0

complete_cases <- complete.cases(predictors)
predictors <- predictors[complete_cases, ]
data_clean <- data_clean[complete_cases, ]
colnames(predictors) <- c(
  "Structural complexity",
  "% Consolidated substrate",
  "% Hard coral",
  "% Branching/plating coral",
  "% Encrusting coral",
  "% Foliose coral",
  "% Massive coral",
  "% Macroalgae",
  "% Canopy macroalgae",
  "% Understory macroalgae",
  "Sargassum height",
  "Sargassum density",
  "CI coral 200 m",
  "CI coral 500 m",
  "CI macroalgae 200 m",
  "CI macroalgae 500 m",
  "CAI mangrove bay",
  "CI sand 200 m",
  "CI sand 500 m",
  "PA intertidal 200 m",
  "PA intertidal 500 m",
  "Depth",
  "Turbidity",
  "Wave height",
  "Water temperature",
  "Water velocity",
  "Predator abundance"
)

# fit the models
set.seed(123)
rf_abundance <- randomForest(
  x = predictors,
  y = data_clean$TotalAbudance,
  ntree = 1000,
  importance = TRUE,
  keep.forest = TRUE
)

set.seed(123)
rf_distinctness <- randomForest(
  x = predictors,
  y = data_clean$TaxonomicDistinctness,
  ntree = 1000,
  importance = TRUE,
  keep.forest = TRUE
)

save(predictors, data_clean, rf_abundance, rf_distinctness, file = "data/rf_models.RData")
cat("done\n")

