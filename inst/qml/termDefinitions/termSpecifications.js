.pragma library
// PROTOTYPE (review of jasp-stats/jasp-desktop#6404): the catalogue of term specifications, owned by the module.
// Generated from jaspBase inst/modelTermSpecifications.json (jasp-stats/jaspBase#232); a module, or jaspBase itself,
// could ship this file, so a new specification needs no desktop release.

var specifications = [
 {
  "name": "none",
  "kind": "continuous",
  "default": true,
  "title": "Not transformed",
  "label": "{x}"
 },
 {
  "name": "center",
  "kind": "continuous",
  "default": true,
  "title": "Center: x − c",
  "label": "Center({x}[, {center}])",
  "parameters": [
   {
    "name": "center",
    "type": "location",
    "default": "mean",
    "title": "At"
   }
  ]
 },
 {
  "name": "scale",
  "kind": "continuous",
  "default": true,
  "title": "Scale: (x − mean) / sd",
  "label": "Scale({x})"
 },
 {
  "name": "log",
  "kind": "continuous",
  "default": true,
  "title": "Natural log: ln(x)",
  "label": "log({x})"
 },
 {
  "name": "logShift",
  "kind": "continuous",
  "default": true,
  "title": "Shifted log: ln(x + c)",
  "label": "log({x}{shift|signed})",
  "parameters": [
   {
    "name": "shift",
    "type": "number",
    "default": "1",
    "title": "c"
   }
  ]
 },
 {
  "name": "logBase",
  "kind": "continuous",
  "default": true,
  "title": "General log: c · log_b(x)",
  "label": "[{logMultiplier}·]log({x}, base = {logBase})",
  "parameters": [
   {
    "name": "logBase",
    "type": "number",
    "default": "10",
    "title": "Base"
   },
   {
    "name": "logMultiplier",
    "type": "number",
    "default": "1",
    "title": "Multiplier"
   }
  ]
 },
 {
  "name": "reciprocal",
  "kind": "continuous",
  "default": true,
  "title": "Reciprocal: 1/x",
  "label": "1/{x}"
 },
 {
  "name": "power",
  "kind": "continuous",
  "default": true,
  "title": "Power: x^p",
  "label": "{x}^{exponent|paren}",
  "parameters": [
   {
    "name": "exponent",
    "type": "number",
    "default": "2",
    "title": "Exponent"
   }
  ]
 },
 {
  "name": "root",
  "kind": "continuous",
  "default": true,
  "title": "Root: x^(1/d)",
  "label": "Root({x}, {rootDegree})",
  "parameters": [
   {
    "name": "rootDegree",
    "type": "number",
    "default": "2",
    "title": "Degree"
   }
  ]
 },
 {
  "name": "boxCox",
  "kind": "continuous",
  "default": true,
  "title": "Box-Cox: (x^λ − 1) / λ",
  "label": "Box-Cox({x}, λ = {lambda})",
  "parameters": [
   {
    "name": "lambda",
    "type": "number",
    "default": "0.5",
    "title": "λ"
   }
  ]
 },
 {
  "name": "yeoJohnson",
  "kind": "continuous",
  "default": true,
  "title": "Yeo-Johnson",
  "label": "Yeo-Johnson({x}, λ = {lambda})",
  "parameters": [
   {
    "name": "lambda",
    "type": "number",
    "default": "0.5",
    "title": "λ"
   }
  ]
 },
 {
  "name": "asinh",
  "kind": "continuous",
  "default": true,
  "title": "Inverse hyperbolic sine: asinh(x)",
  "label": "asinh({x})"
 },
 {
  "name": "logit",
  "kind": "continuous",
  "default": true,
  "title": "Logit: ln(x / (1 − x))",
  "label": "logit({x})"
 },
 {
  "name": "probit",
  "kind": "continuous",
  "default": true,
  "title": "Probit: Φ⁻¹(x)",
  "label": "probit({x})"
 },
 {
  "name": "arcsineSqrt",
  "kind": "continuous",
  "default": true,
  "title": "Arcsine square root: asin(√x)",
  "label": "asin(sqrt({x}))"
 },
 {
  "name": "polynomial",
  "kind": "continuous",
  "default": true,
  "title": "Polynomial (orthogonal)",
  "label": "Polynomial({x}, degree = {polynomialDegree})",
  "parameters": [
   {
    "name": "polynomialDegree",
    "type": "integer",
    "default": "2",
    "min": 1,
    "title": "Degree"
   }
  ]
 },
 {
  "name": "rawPolynomial",
  "kind": "continuous",
  "default": true,
  "title": "Polynomial (raw): x, x², …",
  "label": "Raw polynomial({x}, degree = {polynomialDegree})",
  "parameters": [
   {
    "name": "polynomialDegree",
    "type": "integer",
    "default": "2",
    "min": 1,
    "title": "Degree"
   }
  ]
 },
 {
  "name": "naturalSpline",
  "kind": "continuous",
  "default": true,
  "title": "Natural cubic spline",
  "label": "Natural cubic spline({x}, df = {splineDf})",
  "parameters": [
   {
    "name": "splineDf",
    "type": "integer",
    "default": "3",
    "min": 1,
    "title": "df"
   }
  ]
 },
 {
  "name": "bSpline",
  "kind": "continuous",
  "default": true,
  "title": "B-spline",
  "label": "B-spline({x}, df = {splineDf}, degree = {splineDegree})",
  "parameters": [
   {
    "name": "splineDf",
    "type": "integer",
    "default": "4",
    "min": 1,
    "title": "df"
   },
   {
    "name": "splineDegree",
    "type": "integer",
    "default": "3",
    "min": 1,
    "title": "Degree"
   }
  ]
 },
 {
  "name": "hinge",
  "kind": "continuous",
  "default": true,
  "title": "Hinge: max(x − k, 0)",
  "label": "Hinge({x}, {knot})",
  "parameters": [
   {
    "name": "knot",
    "type": "location",
    "default": "median",
    "title": "Knot"
   }
  ]
 },
 {
  "name": "threshold",
  "kind": "continuous",
  "default": true,
  "title": "Threshold: x > k",
  "label": "{x} > {cutoff}",
  "parameters": [
   {
    "name": "cutoff",
    "type": "location",
    "default": "median",
    "title": "Cutoff"
   }
  ]
 },
 {
  "name": "binning",
  "kind": "continuous",
  "default": true,
  "title": "Bins (quantile groups)",
  "label": "Bins({x}, {bins})",
  "parameters": [
   {
    "name": "bins",
    "type": "integer",
    "default": "4",
    "min": 2,
    "title": "Bins"
   }
  ]
 },
 {
  "name": "fourier",
  "kind": "continuous",
  "default": true,
  "title": "Fourier: sin and cos of 2πx / P",
  "label": "Fourier({x}, period = {period}[, harmonics = {harmonics}])",
  "parameters": [
   {
    "name": "period",
    "type": "number",
    "default": "12",
    "title": "Period"
   },
   {
    "name": "harmonics",
    "type": "integer",
    "default": "1",
    "min": 1,
    "title": "Harmonics"
   }
  ]
 },
 {
  "name": "rank",
  "kind": "continuous",
  "default": false,
  "title": "Rank",
  "label": "rank({x})"
 },
 {
  "name": "normalScores",
  "kind": "continuous",
  "default": false,
  "title": "Normal scores",
  "label": "Normal scores({x})"
 },
 {
  "name": "arrhenius",
  "kind": "continuous",
  "default": false,
  "title": "Arrhenius: 1/(k_B T)",
  "label": "Arrhenius({x}, {temperatureUnit|choice})",
  "parameters": [
   {
    "name": "temperatureUnit",
    "type": "choice",
    "default": "celsius",
    "title": "From",
    "choices": [
     {
      "value": "kelvin",
      "title": "Kelvin",
      "short": "K"
     },
     {
      "value": "celsius",
      "title": "Celsius",
      "short": "°C"
     },
     {
      "value": "fahrenheit",
      "title": "Fahrenheit",
      "short": "°F"
     }
    ]
   }
  ]
 },
 {
  "name": "offset",
  "kind": "continuous",
  "default": false,
  "title": "Offset (coefficient 1)",
  "label": "offset({x})"
 },
 {
  "name": "treatment",
  "kind": "categorical",
  "default": true,
  "title": "Treatment (dummy)",
  "label": "{x}[ (reference {referenceLevel})]",
  "parameters": [
   {
    "name": "referenceLevel",
    "type": "level",
    "default": "",
    "title": "Reference"
   }
  ]
 },
 {
  "name": "simple",
  "kind": "categorical",
  "default": true,
  "title": "Simple (vs. reference, centered)",
  "label": "{x} (simple[, reference {referenceLevel}])",
  "parameters": [
   {
    "name": "referenceLevel",
    "type": "level",
    "default": "",
    "title": "Reference"
   }
  ]
 },
 {
  "name": "sum",
  "kind": "categorical",
  "default": true,
  "title": "Sum",
  "label": "{x} (sum)"
 },
 {
  "name": "helmert",
  "kind": "categorical",
  "default": true,
  "title": "Helmert (vs. previous levels)",
  "label": "{x} (Helmert)"
 },
 {
  "name": "reverseHelmert",
  "kind": "categorical",
  "default": true,
  "title": "Reverse Helmert (vs. later levels)",
  "label": "{x} (reverse Helmert)"
 },
 {
  "name": "successiveDifferences",
  "kind": "categorical",
  "default": true,
  "title": "Successive differences: b − a, c − b, …",
  "label": "{x} (successive differences)"
 },
 {
  "name": "forwardDifference",
  "kind": "categorical",
  "default": true,
  "title": "Forward differences: a − b, b − c, …",
  "label": "{x} (forward differences)"
 },
 {
  "name": "orthogonalPolynomial",
  "kind": "categorical",
  "default": true,
  "title": "Orthogonal polynomial",
  "label": "{x} (polynomial)"
 },
 {
  "name": "sas",
  "kind": "categorical",
  "default": true,
  "title": "SAS",
  "label": "{x} (SAS)"
 },
 {
  "name": "indicator",
  "kind": "categorical",
  "default": false,
  "title": "Indicators (no intercept)",
  "label": "{x} (indicators)"
 },
 {
  "name": "offsetConstant",
  "kind": "constant",
  "default": false,
  "title": "Constant offset",
  "label": "offset({value|number})",
  "parameters": [
   {
    "name": "value",
    "type": "number",
    "default": "",
    "title": "Value",
    "placeholder": "e.g. 2"
   }
  ]
 }
];

function specification(name)
{
	for (var i = 0; i < specifications.length; i++)
		if (specifications[i].name === name) return specifications[i];
	return null;
}

// the specifications offered for a column type ("scale" and an unknown type: continuous)
function namesFor(columnType, optIn)
{
	var kind = (columnType === "nominal" || columnType === "ordinal") ? "categorical" : "continuous";
	return specifications.filter(function(s) { return s.kind === kind && (s["default"] || (optIn || []).indexOf(s.name) >= 0); })
						 .map(function(s) { return { value: s.name, label: s.title }; });
}

// every parameter of the catalogue, once (no constant offset in this prototype: its `value` would clash with the row key): {name, type, title, default, choices}
function allParameters()
{
	var seen = {}, result = [];
	specifications.filter(function(s) { return s.kind !== "constant"; }).forEach(function(s) { (s.parameters || []).forEach(function(p)
	{
		if (!seen[p.name]) { seen[p.name] = true; result.push({ name: p.name, type: p.type || "number", title: p.title || p.name, "default": p["default"] || "", choices: p.choices || [] }); }
	}); });
	return result;
}

function parametersOfType(types)	{ return allParameters().filter(function(p) { return types.indexOf(p.type) >= 0; }); }

function uses(specificationName, parameterName)
{
	var s = specification(specificationName);
	return !!s && (s.parameters || []).some(function(p) { return p.name === parameterName; });
}

function _shortest(v)	{ var n = Number(v); return isFinite(n) && String(v).trim() !== "" ? String(n) : String(v); }
function _isNumber(v)	{ return /^-?[0-9]*\.?[0-9]+(e-?[0-9]+)?$/i.test(String(v).trim()); }

// The term of a definition: the label pattern of its specification filled in, as jaspBase does in R.
function label(variable, specificationName, values)
{
	var s = specification(specificationName);
	if (!s || (s.kind !== "constant" && !variable)) return "";
	var params = s.parameters || [];
	function param(n)	{ for (var i = 0; i < params.length; i++) if (params[i].name === n) return params[i]; return null; }
	function valueOf(n)	{ var v = values[n]; return (v === undefined || v === null || String(v) === "") ? (param(n) ? param(n)["default"] : "") : String(v); }
	function isDefault(n) { var p = param(n); return !p || valueOf(n) === p["default"]; }
	function fill(text)
	{
		return text.replace(/\{([A-Za-z]+)(\|([a-z]+))?\}/g, function(m, n, _, filter)
		{
			if (n === "x") return variable;
			var v = valueOf(n);
			if (filter === "signed")	return Number(v) < 0 ? " - " + _shortest(-Number(v)) : " + " + _shortest(v);
			if (filter === "paren")		return _isNumber(v) && Number(v) >= 0 ? _shortest(v) : "(" + v + ")";
			if (filter === "number")	return _shortest(v);
			if (filter === "choice")	{ var c = (param(n).choices || []).filter(function(c) { return c.value === v; })[0]; return c ? c["short"] : v; }
			return v;
		});
	}
	// [ ... ] is left out while every parameter in it has its default
	var withOptional = s.label.replace(/\[([^\]]*)\]/g, function(m, inner)
	{
		var used = (inner.match(/\{[A-Za-z]+/g) || []).map(function(a) { return a.substring(1); });
		return used.every(isDefault) ? "" : inner;
	});
	return fill(withOptional);
}
