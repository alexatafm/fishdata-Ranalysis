library(ggplot2)
library(randomForest)

library(scales)

load("data/rf_models.RData")
calculate_pdp <- function(rf_model, predictors_data, var_name, n_grid = 50) {
  var_range <- range(predictors_data[[var_name]], na.rm = TRUE)
  grid_vals <- seq(var_range[1], var_range[2], length.out = n_grid)
  
  pdp_values <- numeric(length(grid_vals))
  pdp_individual <- matrix(0, nrow = length(grid_vals), ncol = nrow(predictors_data))
  
  for (i in 1:length(grid_vals)) {
    pred_data <- predictors_data
    pred_data[[var_name]] <- grid_vals[i]
    predictions <- predict(rf_model, pred_data, predict.all = TRUE)
    pdp_values[i] <- mean(predictions$aggregate)
    pdp_individual[i, ] <- predictions$aggregate
  }
  
  pdp_se <- apply(pdp_individual, 1, sd) / sqrt(nrow(predictors_data))
  
  data.frame(
    x = grid_vals,
    yhat = pdp_values,
    se = pdp_se,
    lower = pdp_values - 1.96 * pdp_se,
    upper = pdp_values + 1.96 * pdp_se
  )
}
var_name <- "CI coral 500 m"
pd_data <- calculate_pdp(rf_distinctness, predictors, var_name)
actual_data <- data.frame(x = predictors[[var_name]])

p <- ggplot(pd_data, aes(x = x, y = yhat)) +
  geom_ribbon(aes(ymin = lower, ymax = upper), fill = "orange", alpha = 0.3) +
  geom_line(color = "orange", linewidth = 1) +
  geom_rug(data = actual_data, aes(x = x), sides = "b", alpha = 0.3, inherit.aes = FALSE) +
  labs(x = var_name, y = "Partial effect", title = "") +
  theme_minimal() +
  theme(axis.text = element_text(size = 8), axis.title = element_text(size = 9),
        plot.margin = margin(5, 5, 5, 5)) +
  scale_y_continuous(limits = c(45.5, 47.25)) +
  scale_x_continuous(labels = scales::comma)
ggsave("08_pdp_ci_coral_500m_distinctness.png", p, width = 4, height = 4, dpi = 300)
