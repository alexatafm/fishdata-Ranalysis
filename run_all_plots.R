# Master script to run all plot generation scripts
# Run this to generate all 10 plots

cat("Starting plot generation...\n\n")

# Step 1: Prepare data
cat("Step 1: Preparing data...\n")
source("00_prepare_data.R")
cat("\n")

# Step 2: Generate bar charts
cat("Step 2: Generating bar charts...\n")
source("01_total_abundance_bar.R")
source("02_taxonomic_distinctness_bar.R")
cat("\n")

# Step 3: Generate partial dependence plots for Total Abundance
cat("Step 3: Generating partial dependence plots for Total Abundance...\n")
source("03_pdp_water_velocity_abundance.R")
source("04_pdp_wave_height_abundance.R")
source("05_pdp_pa_intertidal_200m_abundance.R")
source("06_pdp_structural_complexity_abundance.R")
cat("\n")

# Step 4: Generate partial dependence plots for Taxonomic Distinctness
cat("Step 4: Generating partial dependence plots for Taxonomic Distinctness...\n")
source("07_pdp_water_velocity_distinctness.R")
source("08_pdp_ci_coral_500m_distinctness.R")
source("09_pdp_sargassum_density_distinctness.R")
source("10_pdp_wave_height_distinctness.R")
cat("\n")

cat("All plots generated successfully!\n")
cat("Generated files:\n")
cat("  - 01_total_abundance_bar.png\n")
cat("  - 02_taxonomic_distinctness_bar.png\n")
cat("  - 03_pdp_water_velocity_abundance.png\n")
cat("  - 04_pdp_wave_height_abundance.png\n")
cat("  - 05_pdp_pa_intertidal_200m_abundance.png\n")
cat("  - 06_pdp_structural_complexity_abundance.png\n")
cat("  - 07_pdp_water_velocity_distinctness.png\n")
cat("  - 08_pdp_ci_coral_500m_distinctness.png\n")
cat("  - 09_pdp_sargassum_density_distinctness.png\n")
cat("  - 10_pdp_wave_height_distinctness.png\n")

