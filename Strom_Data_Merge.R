# Load necessary libraries
library(dplyr)
library(readr)

# Define the folder path
folder_path <-"/Users/liammeyers/Downloads/DAT511_FinalProject"

# Define the file paths for the unzipped CSV files
details_file <- file.path(folder_path, "StormEvents_details-ftp_v1.0_d2024_c20260728.csv")
fatalities_file <- file.path(folder_path, "StormEvents_fatalities-ftp_v1.0_d2024_c20260728.csv")
locations_file <- file.path(folder_path, "StormEvents_locations-ftp_v1.0_d2024_c20260728.csv")

# Load the CSV files into R
details <- read_csv(details_file)
fatalities <- read_csv(fatalities_file)
locations <- read_csv(locations_file)

# Join the datasets by EVENT_ID
joined_data <- details %>%
  left_join(locations, by = "EVENT_ID") %>%
  left_join(fatalities, by = "EVENT_ID")

# Subset data set to 2024 entries only
joined_data <- subset(joined_data, BEGIN_YEARMONTH > 202399)
joined_data <- subset(joined_data, BEGIN_YEARMONTH < 202500)

# Save the joined data to a new CSV file
output_file <- file.path(folder_path, "StormEvents_joined_data.csv")
write_csv(joined_data, output_file)

# Inform the user
message("Joined data saved to: ", output_file)

# Optional: View the first few rows of the joined data
print(head(joined_data))
