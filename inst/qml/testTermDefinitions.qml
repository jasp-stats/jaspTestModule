//
// Copyright (C) 2013-2026 University of Amsterdam
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public
// License along with this program.  If not, see
// <http://www.gnu.org/licenses/>.
//
import QtQuick
import JASP.Controls
import JASP
import "./common"

// The term specification as a separate control (TermsSpecification, jasp-stats/jasp-desktop#6490) that gives its terms to a
// FactorsForm. The analysis extends the default catalogue with its own specification.
Form
{
	ExplanationText
	{
		text:
			"<b>TermsSpecification</b> (jasp-desktop#6490): the terms of models are specified in a control of its own.<ul>" +
			"<li>Assign predictors: they go into the first model, next to the intercept. Every model starts with the intercept as a term.</li>" +
			"<li>Click <i>Specify variables</i>: every predictor has a row that cannot be removed, and further rows can be added with +. " +
			"Each row gives a term, which the models below offer.</li>" +
			"<li>Put terms (also interactions) into the models, then change a specification or a parameter: the term must keep its place in every model, also inside an interaction.</li>" +
			"<li>This analysis adds its own specification, <i>Cube</i>, and offers <i>Rank</i> and <i>Offset</i> (opt-in) and a constant offset (chosen as the variable of an added row).</li>" +
			"<li>The intercept and offsets cannot be in an interaction.</li>" +
			"<li>Two rows giving the same term show an error, and the specifications cannot stay hidden then.</li>" +
			"<li>Reset makes every predictor a plain term again, and removes the added rows.</li>" +
			"<li>The output shows the models and columns R makes of the terms, and the options it gets.</li></ul>"
	}

	VariablesForm
	{
		AvailableVariablesList	{ name: "allVariables" }
		AssignedVariablesList	{ name: "predictors"; title: qsTr("Predictors") }
	}

	Button
	{
		text:		termSpecifications.visible ? qsTr("Hide specifications") : qsTr("Specify variables")
		onClicked:	termSpecifications.visible = !termSpecifications.visible
	}

	TermsSpecification
	{
		id:							termSpecifications
		name:						"termSpecifications"
		variables:					["predictors"]
		continuousSpecifications:	["default", "rank", "offset"]	// "default": those JASP offers to every analysis, and Cube
		constantSpecifications:		["offsetConstant"]
		// its term is built in R/testTermDefinitions.R
		extraSpecifications:		[ { name: "cube", kind: "continuous", "default": true, title: qsTr("Cube: x\u00B3"), label: "Cube({x})" } ]
	}

	FactorsForm
	{
		name:							"models"
		allowInteraction:				true
		initNumberFactors:				2
		baseName:						"model"
		baseTitle:						qsTr("Model")
		allowedColumns:					[]
		availableVariablesListName:		"availableTerms"
		availableVariablesList.source:	termSpecifications.termsSource
		initialTerms:					termSpecifications.initialTerms
		termsWithoutInteraction:		termSpecifications.termsWithoutInteraction
		assignAvailableVariablesToList:	termSpecifications.addingTerm ? -1 : 0	// a new variable goes into the first model, an added term does not
	}
}
