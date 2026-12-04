testColorPickerInternal <- function(jaspResults, dataset, options)
{
  tableOfOptions(jaspResults, options, dataset)

  colorTable <- createJaspTable(title = "Colors", dependencies = c("defaultColor", "pointColor", "lineColor", "useColor", "nestedColor"))
  colorTable$addColumnInfo(name = "option", title = "Option", type = "string")
  colorTable$addColumnInfo(name = "color",  title = "Color",  type = "string")
  colorTable$addColumnInfo(name = "valid",  title = "Valid R color", type = "string")

  colorOptions <- c("defaultColor", "pointColor", "lineColor", "nestedColor")
  colors       <- vapply(colorOptions, function(name) as.character(options[[name]]), character(1))
  colorTable$setData(data.frame(option = colorOptions, color = colors, valid = vapply(colors, .testColorPickerIsColor, character(1))))
  jaspResults[["colorTable"]] <- colorTable

  colorPlot <- createJaspPlot(title = "Plot with the chosen colors", width = 480, height = 320,
                              dependencies = c("pointColor", "lineColor", "useColor", "nestedColor"))
  jaspResults[["colorPlot"]] <- colorPlot

  if (!all(vapply(colors, .testColorPickerIsColor, character(1)) == "yes"))
  {
    colorPlot$setError("Not every chosen color is a valid R color")
    return()
  }

  useColor <- isTRUE(options[["useColor"]])
  xs <- seq_len(10)
  df <- data.frame(x = xs, y = xs + sin(xs))
  colorPlot$plotObject <- ggplot2::ggplot(df, ggplot2::aes(x = x, y = y)) +
    ggplot2::geom_line(color  = if (useColor) options[["lineColor"]]  else "black") +
    ggplot2::geom_point(color = if (useColor) options[["pointColor"]] else "black", size = 4) +
    ggplot2::theme(panel.background = ggplot2::element_rect(fill = if (useColor) options[["nestedColor"]] else "white"))
}

.testColorPickerIsColor <- function(color)
{
  if (tryCatch(is.matrix(grDevices::col2rgb(color)), error = function(e) FALSE)) "yes" else "no"
}
