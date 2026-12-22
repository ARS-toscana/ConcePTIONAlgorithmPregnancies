# date: TO_ADD
# datasource: ValPadana_LHU_IT
# DAP: ValPadana_LHU_IT
# author: TO_ADD
# version: 1.0
# changelog: 

####### LOAD MEANING_OF_SURVEY for ValPadana_LHU_IT

meaning_of_survey_pregnancy <- vector(mode="list")

meaning_of_survey_pregnancy[["ValPadana_LHU_IT"]][["livebirth_or_stillbirth"]]<-list("birth_registry")
meaning_of_survey_pregnancy[["ValPadana_LHU_IT"]][["ongoing_pregnancy"]]<-list()
meaning_of_survey_pregnancy[["ValPadana_LHU_IT"]][["spontaneous_abortion"]]<-list() 
meaning_of_survey_pregnancy[["ValPadana_LHU_IT"]][["induced_termination"]]<-list() 
meaning_of_survey_pregnancy[["ValPadana_LHU_IT"]][["other"]]<-list()


meaning_of_survey_pregnancy_child <- vector(mode="list")
meaning_of_relationship_child <- vector(mode="list")

meaning_of_survey_pregnancy_child[["ValPadana_LHU_IT"]] <- NA
meaning_of_relationship_child[["ValPadana_LHU_IT"]] <- list("gestational_mother")
####### LOAD MEANING_OF_VISIT for ValPadana_LHU_IT

#meaning_of_visit_pregnancy <- vector(mode="list")
#meaning_of_visit_pregnancy[["ValPadana_LHU_IT"]]<-list("first_encounter_for_ongoing_pregnancy", "service_before_termination","service_for_ongoing_pregnancy")
