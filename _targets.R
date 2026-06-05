## For more information about targets see https://books.ropensci.org/targets
## Load your packages, e.g. library(targets).
source("./packages.R")
# load environment variables
dotenv::load_dot_env()

# Set target options with targets::tar_option_set() - useful for tuning performance and setting up pipelines on HPCs

## Load functions stored in /R 
targets::tar_source()


floral_choice <- tar_plan(
  # get the data
   tar_target(data, get_data(arg)),
  # clean the data
    tar_target(data_cleaned, clean_data(data)),
  # model the data
   tar_target(glm_landing, make_glm(data_cleaned)),
  # make figures
   tar_target(prob_landing_figure, plot_landing(glm_landing, data_cleaned)),
  # combine everything into an R markdown notebook
   tar_render(floral_choice_markdown,path = "notebooks/floral_choice.rmd")
)

# add tar_plan outputs to this list to have targets make them.
list(
  floral_choice
)
