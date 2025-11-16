# R Setup and Script Execution Guide

## Installing R on macOS

### Option 1: Using Homebrew (Recommended)
```bash
brew install r
```

### Option 2: Download R from CRAN
1. Visit https://cran.r-project.org/bin/macosx/
2. Download the latest R installer for macOS
3. Install the .pkg file
4. After installation, you may need to add R to your PATH

### Option 3: Using MacPorts
```bash
sudo port install R
```

## Verifying Installation

After installation, verify R is available:
```bash
which R
which Rscript
```

If R is installed but not in PATH, you may need to add it:
```bash
# For Homebrew installation
echo 'export PATH="/opt/homebrew/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc

# Or for standard installation
echo 'export PATH="/usr/local/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

## Installing Required R Packages

Once R is installed, open R (type `R` in terminal) and run:

```r
install.packages(c("randomForest", "ggplot2", "dplyr", "patchwork"))
```

Or run this in a single command:
```bash
Rscript -e "install.packages(c('randomForest', 'ggplot2', 'dplyr', 'patchwork'), repos='https://cran.rstudio.com/')"
```

## Running the Script

After R and packages are installed:

```bash
Rscript multivariate_rf_plots.R
```

This will:
- Generate `multivariate_rf_plots.png` with all the plots
- Print top variables to the console

## Alternative: Run in R Interactive Mode

If you prefer to run interactively:

```bash
R
```

Then in R:
```r
source("multivariate_rf_plots.R")
```

