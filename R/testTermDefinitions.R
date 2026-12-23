# Shows the options the QML control TermsSpecification (jasp-stats/jasp-desktop#6490) gives R, and the models and columns
# jaspBase makes of them, with a specification ("Cube") that only this analysis knows.
testTermDefinitionsInternal <- function(jaspResults, dataset, options) {

  dependencies <- c("models", "predictors", "termSpecifications", "termSpecificationsActive")

  jaspResults[["options"]] <- createJaspHtml(
    text  = paste0("<pre>", jsonlite::toJSON(options[c("termSpecificationsActive", "termSpecifications", "models")], auto_unbox = TRUE, pretty = TRUE), "</pre>"),
    title = "Options", dependencies = dependencies, position = 3)

  if (length(options[["predictors"]]) == 0)
    return()

  dataset  <- dataset[stats::complete.cases(dataset[unlist(options[["predictors"]])]), , drop = FALSE] # most specifications need finite values

  # The models have their terms by label: give them the definitions of these terms, and build them
  models   <- jaspBase::specifiedModelTerms(options[["models"]], options, "termSpecifications")
  prepared <- jaspBase::prepareModelTerms(models, dataset, extraSpecifications = .testTermDefinitionsExtraSpecifications())

  .testTermDefinitionsModelsTable( jaspResults, prepared, dependencies)
  .testTermDefinitionsColumnsTable(jaspResults, prepared, dependencies)
}

# The R side of `extraSpecifications` in the form
.testTermDefinitionsExtraSpecifications <- function() {
  list(
    list(name = "cube", kind = "continuous", build = function(variable, parameters, values) bquote(.(variable)^3))
  )
}

.testTermDefinitionsModelsTable <- function(jaspResults, prepared, dependencies) {

  table <- createJaspTable(title = "Models", dependencies = dependencies, position = 1)
  table$addColumnInfo(name = "model",   title = "Model",     type = "string")
  table$addColumnInfo(name = "terms",   title = "Terms",     type = "string")
  table$addColumnInfo(name = "formula", title = "R formula", type = "string")
  jaspResults[["models"]] <- table

  for (model in prepared[["models"]])
    table$addRows(list(
      model   = model[["title"]],
      terms   = paste(c(if (model[["intercept"]]) "(Intercept)", model[["terms"]][["label"]]), collapse = " + "),
      formula = jaspBase::decodeColNames(paste(trimws(deparse(jaspBase::modelTermsFormula(prepared, model[["name"]]))), collapse = " "))
    ))
}

# The columns a fit of the models would use, so that also the values of the terms can be checked
.testTermDefinitionsColumnsTable <- function(jaspResults, prepared, dependencies) {

  table <- createJaspTable(title = "Columns of the Models", dependencies = dependencies, position = 2)
  table$addColumnInfo(name = "model",  title = "Model",  type = "string", combine = TRUE)
  table$addColumnInfo(name = "column", title = "Column", type = "string")
  table$addColumnInfo(name = "mean",   title = "Mean",   type = "number")
  table$addColumnInfo(name = "sd",     title = "SD",     type = "number")
  jaspResults[["columns"]] <- table

  for (model in prepared[["models"]]) {
    design <- jaspBase::modelTermsDesign(prepared, model[["name"]])
    for (i in seq_along(design))
      table$addRows(list(model = model[["title"]], column = attr(design, "labels")[i], mean = mean(design[[i]]), sd = stats::sd(design[[i]])))
  }

  table$addFootnote("Offsets have no column: their coefficient is fixed at 1.")
}
