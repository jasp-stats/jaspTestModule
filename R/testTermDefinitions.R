# Shows the options TermsSpecification (jasp-stats/jasp-desktop#6490) gives R, and the
# model formulas a reader like jaspBase::prepareModelTerms() would build from them (labels -> definitions).
testTermDefinitionsInternal <- function(jaspResults, dataset, options) {

  definitions <- c(options[["terms"]], options[["termsAdded"]])
  byLabel     <- list()
  for (d in definitions)
    if (!is.null(d[["label"]]) && nzchar(d[["label"]])) byLabel[[d[["label"]]]] <- d

  describe <- function(label) {
    d <- byLabel[[label]]
    if (is.null(d)) return(label)
    variable <- if (is.list(d[["variable"]])) d[["variable"]][["value"]] else unlist(d[["value"]][["value"]] %||% d[["value"]])
    if (length(variable) == 0 || identical(variable, "")) variable <- "constant"
    sprintf("%s = %s(%s)", label, d[["specification"]], variable)
  }

  rows <- list()
  for (model in options[["models"]]) {
    terms <- model[["components"]]
    terms <- if (is.list(terms) && !is.null(terms[["value"]])) terms[["value"]] else terms
    labels <- vapply(terms, function(t) paste(unlist(t), collapse = " * "), character(1))
    rows[[length(rows) + 1]] <- data.frame(
      model = model[["title"]],
      terms = paste(labels, collapse = " + "),
      definitions = paste(unique(unlist(lapply(unlist(terms), describe))), collapse = "; "),
      stringsAsFactors = FALSE)
  }

  table <- createJaspTable(title = "Models", dependencies = c("models", "terms", "termsAdded", "specifyTerms", "predictors"))
  table$addColumnInfo(name = "model",       title = "Model",       type = "string")
  table$addColumnInfo(name = "terms",       title = "Terms",       type = "string")
  table$addColumnInfo(name = "definitions", title = "Definitions", type = "string")
  if (length(rows) > 0) table$setData(do.call(rbind, rows))
  jaspResults[["models"]] <- table

  jaspResults[["options"]] <- createJaspHtml(
    text = paste0("<pre>", jsonlite::toJSON(options[c("specifyTerms", "terms", "termsAdded", "models")], auto_unbox = TRUE, pretty = TRUE), "</pre>"),
    title = "Options", dependencies = c("models", "terms", "termsAdded", "specifyTerms"))
}
