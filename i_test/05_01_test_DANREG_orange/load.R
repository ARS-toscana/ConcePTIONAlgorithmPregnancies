# Test of the orange records (DANREG): input of step_05_01
# The streams D3_Stream_CONCEPTSETS_check (EVENTS) and D3_Stream_ITEMSETS_check (MEDICAL_OBSERVATIONS)
# are read from i_input_csv and saved as RData in this folder, where step_05_01 reads them.
# The column test_note only describes the case of each record (it is dropped by step_05_01).

# list of datasets
listdatasets <- c("D3_Stream_CONCEPTSETS_check", "D3_Stream_ITEMSETS_check")

# dates
listdates <- list()

listdates[["D3_Stream_CONCEPTSETS_check"]] <- c("record_date",
                                                "pregnancy_start_date",
                                                "pregnancy_ongoing_date",
                                                "pregnancy_end_date")

listdates[["D3_Stream_ITEMSETS_check"]] <- c("record_date",
                                             "pregnancy_start_date",
                                             "pregnancy_ongoing_date",
                                             "pregnancy_end_date")

# streams not used in this test: the RData files are removed so that step_05_01 creates them empty
for (dataset in c("D3_Stream_PROMPTS_check", "D3_Stream_EUROCAT_check")) {
  suppressWarnings(file.remove(paste0(thisdirinput, dataset, ".RData")))
}

# load datasets
for (dataset in listdatasets) {
  data <- fread(paste0(thisdirinput, "i_input_csv/", dataset, ".csv"), colClasses = "character")

  for (var_date in listdates[[dataset]]) {
    data[, (var_date) := as.Date(get(var_date))]
  }

  for (var_num in c("imputed_start_of_pregnancy", "imputed_end_of_pregnancy")) {
    data[, (var_num) := as.numeric(get(var_num))]
  }

  for (var_chr in names(data)) {
    if (is.character(data[[var_chr]])) data[get(var_chr) == "", (var_chr) := NA]
  }

  assign(dataset, data)
  save(list = dataset, file = paste0(thisdirinput, dataset, ".RData"))
}

# data source of the test: parameters depending on the data source are updated
thisdatasource <- "DANREG"
source(paste0(thisdir, "/p_parameters_pregnancy/04_algorithms_pregnancy.R"))
