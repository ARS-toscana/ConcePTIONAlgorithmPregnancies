# Test of the orange records (DANREG): input of step_05_02
# groups_of_pregnancies is NOT written by hand: it is the output of step_05_01 run in test mode
# (i_test/05_01_test_DANREG_orange/g_output). Run step_05_01 with TEST <- T before this test.
# D3_PERSONS is read from i_input_csv.

file_05_01 <- file.path(dirtest, "05_01_test_DANREG_orange", "g_output", "groups_of_pregnancies.RData")
if (!file.exists(file_05_01)) {
  stop("Run step_05_01 with TEST <- T first: ", file_05_01, " not found")
}
load(file_05_01)
save(groups_of_pregnancies, file = paste0(thisdirinput, "groups_of_pregnancies.RData"))

D3_PERSONS <- fread(paste0(thisdirinput, "i_input_csv/D3_PERSONS.csv"), colClasses = list(character = "person_id"))
save(D3_PERSONS, file = paste0(thisdirinput, "D3_PERSONS.RData"))

# data source of the test: parameters depending on the data source are updated
thisdatasource <- "DANREG"
source(paste0(thisdir, "/p_parameters_pregnancy/04_algorithms_pregnancy.R"))
