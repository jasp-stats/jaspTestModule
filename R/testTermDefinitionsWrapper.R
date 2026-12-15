# PROTOTYPE wrapper (written by hand, in the shape of the generated ones).

#' Test Term Definitions (prototype)
#'
testTermDefinitions <- function(
          data = NULL,
          version = "1",
          specifyTerms = FALSE,
          predictors = list(types = list(), value = list()),
          baseTerms = list(),
          addedTerms = list(),
          models = list(list(components = list(), name = "model1", title = "Model 1"), list(components = list(), name = "model2", title = "Model 2"))) {

   defaultArgCalls <- formals(jaspTestModule::testTermDefinitions)
   defaultArgs <- lapply(defaultArgCalls, eval)
   options <- as.list(match.call())[-1L]
   options <- lapply(options, eval)
   defaults <- setdiff(names(defaultArgs), names(options))
   options[defaults] <- defaultArgs[defaults]
   options[["data"]] <- NULL
   options[["version"]] <- NULL

   if (!jaspBase::jaspResultsCalledFromJasp() && !is.null(data)) {
      jaspBase::storeDataSet(data)
   }

   return(jaspBase::runWrappedAnalysis("jaspTestModule", "testTermDefinitions", "testTermDefinitions.qml", options, version, FALSE))
}
