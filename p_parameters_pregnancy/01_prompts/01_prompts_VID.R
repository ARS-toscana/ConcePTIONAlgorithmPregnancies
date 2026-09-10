# date: 28-07-2026
# datasource: VID
# DAP: FISABIO
# author: Elisa Correcher
# version: 2.1
# changelog: 

####### LOAD MEANING_OF_SURVEY for VID

meaning_of_survey_pregnancy <- vector(mode="list")

meaning_of_survey_pregnancy[["VID"]][["livebirth_or_stillbirth"]] <- list()
meaning_of_survey_pregnancy[["VID"]][["ongoing_pregnancy"]] <- list()
meaning_of_survey_pregnancy[["VID"]][["spontaneous_abortion"]] <- list()
meaning_of_survey_pregnancy[["VID"]][["induced_termination"]] <- list()
meaning_of_survey_pregnancy[["VID"]][["other"]] <- list()


meaning_of_survey_pregnancy_child <- vector(mode="list")
meaning_of_relationship_child <- vector(mode="list")

meaning_of_survey_pregnancy_child[["VID"]] <- NA
meaning_of_relationship_child[["VID"]] <-  list()