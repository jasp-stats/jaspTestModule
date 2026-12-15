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
import "./termDefinitions"

// PROTOTYPE (review of jasp-stats/jasp-desktop#6404): the term specification as separate controls next to a stock
// FactorsForm. The definitions are two ComponentsLists (a base row per predictor, and added rows), whose computed
// `label` row controls are the source of the FactorsForm's available terms. No FactorsForm change; the catalogue is a
// JS file of this module (termDefinitions/termSpecifications.js).
Form
{
	ExplanationText
	{
		text:
			"<b>Prototype of the term specification as separate controls</b> (review of jasp-desktop#6404).<ul>" +
			"<li>Assign predictors. Check <i>Specify terms</i>: every predictor gets a base row, and further rows can be added with +. " +
			"Each row gives a term (shown after the arrow), which the models below offer instead of the predictors.</li>" +
			"<li>Put terms (also interactions) into the models, then change a specification or a parameter: the term must keep its place in every model, also inside an interaction.</li>" +
			"<li>Uncheck <i>Specify terms</i>: the base terms that are the plain variable go back to being the variables.</li>" +
			"<li>The output shows the options R gets.</li></ul>"
	}

	VariablesForm
	{
		AvailableVariablesList	{ name: "allVariables" }
		AssignedVariablesList	{ name: "predictors"; title: qsTr("Predictors") }
	}

	CheckBox
	{
		id:		specifyTerms
		name:	"specifyTerms"
		label:	qsTr("Specify terms")
	}

	ComponentsList
	{
		id:				baseTerms
		name:			"baseTerms"
		title:			qsTr("Terms of the predictors")
		visible:		specifyTerms.checked
		source:			"predictors"
		rowComponent:	TermDefinitionRow { fixedVariable: rowValue; fixedType: rowType }
	}

	ComponentsList
	{
		name:				"addedTerms"
		title:				qsTr("Further terms")
		visible:			specifyTerms.checked
		addItemManually:	true
		newItemValue:		"term"
		rowComponent:		TermDefinitionRow { variablesSource: "predictors"; optInSpecifications: ["rank", "normalScores", "offset"] }
	}

	FactorsForm
	{
		id:								modelsForm
		name:							"models"
		allowInteraction:				true
		initNumberFactors:				2
		baseName:						"model"
		baseTitle:						qsTr("Model")
		assignAvailableVariablesToList:	-1	// a new term is offered, not put into a model by itself
		availableVariablesListName:		"availableTerms"
		availableVariablesList.source:	specifyTerms.checked
											? [ { values: ["(Intercept)"] }, "baseTerms.label", { name: "addedTerms.label", discard: { values: [""] } } ]
											: [ "predictors" ]
		allowedColumns:					[]
	}
}
