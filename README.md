# Weak density dependence and strong effects of winter temperature on wintering great cormorants in Sweden
This repo contains R code for fitting spatiotemporal models to January and September counts of great cormorants from the Swedish Bird Survey (1966–2025), to derive standardized national and regional indices of abundance, and for fitting state-space Gompertz models to the regional January indices to estimate density dependence, carrying capacity and the effect of winter temperature.

### Reproducing Results

To reproduce our results you can either:

1. Fork the repository, clone it, open a new RStudio project with version control, and paste the repo url

2. Download a zip and work locally on your computer

We use [`renv`](https://rstudio.github.io/renv/articles/renv.html) to manage package versions. Once you've downloaded the project, run `renv::restore()` in your current working directory. This will install the package versions we used when this repository was archived. Note that packages are installed in a stand-alone project library for this paper, and will not affect your installed R packages anywhere else! `renv` does *not* help with different versions of R. We used R version 4.6.1.

The raw count data from the [Swedish Bird Survey](https://www.fageltaxering.lu.se/) at Lund University are not yet included in this repository, as we are waiting for approval to share them. The gridded monthly mean air temperature is available from the [Swedish Meteorological and Hydrological Institute (SMHI)](https://www.smhi.se/). Fitted models (`.rds`) and the predictions per sector are not included because of their size, but are recreated by the scripts.

### Repository structure

`R/prepare-data`: code to clean the counts (`01`) and extract winter temperature to each survey sector (`02`)

`R/main-analysis`: code to fit models and produce figures, run in order: workflow figure (`00`), choice of observation model (`01`), spatiotemporal models (`02`), indices of abundance (`03`), state-space Gompertz models (`04`), index figures (`05`) and maps (`06`)

`R/explainers`: an explanation of the state-space Gompertz model with simulated data (not part of the analysis)

`R/functions`: helper functions for plotting maps

`data`: cleaned count and temperature data, and the shapefile of survey sectors

`output`: model outputs, indices of abundance and parameter estimates

`figures`: figures, including figures for supporting information (`figures/supp`)
