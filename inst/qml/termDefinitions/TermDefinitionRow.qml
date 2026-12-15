import QtQuick
import QtQuick.Layouts
import JASP.Controls
import "termSpecifications.js" as Specs

// PROTOTYPE (review of jasp-stats/jasp-desktop#6404): one row of a term-definitions ComponentsList, built only from
// existing JASP controls. Its option row: variable (unless fixedVariable), specification, one value per catalogue
// parameter (shown when the specification uses it, kept when it does not, so switching back restores it) and label,
// the term the models get (a hidden, computed field; read by a source "<list>.label").
RowLayout
{
	id: row

	property string	fixedVariable:	""		// a base row: the row's own variable (rowValue), not editable
	property string	fixedType:		""
	property string	variablesSource: ""		// the list whose variables an added row can choose
	property var	optInSpecifications: []	// e.g. ["rank", "offset"]: the ones that are not offered by default

	readonly property string variableName:	fixedVariable !== "" ? fixedVariable : variable.value
	readonly property string variableType:	fixedVariable !== "" ? fixedType : variable.currentColumnType

	spacing: 6

	Label
	{
		visible:				fixedVariable !== ""
		text:					fixedVariable
		Layout.preferredWidth:	110
		elide:					Text.ElideRight
	}

	DropDown
	{
		id:						variable
		name:					"variable"
		visible:				fixedVariable === ""
		source:					fixedVariable === "" && variablesSource !== "" ? [variablesSource] : []
		addEmptyValue:			true
		placeholderText:		qsTr("<variable>")
		Layout.preferredWidth:	110
	}

	DropDown
	{
		id:				specification
		name:			"specification"
		values:			Specs.namesFor(row.variableType, row.optInSpecifications)
		fieldWidth:		190
	}

	Repeater // numbers and locations (mean, median or a number)
	{
		id:		textParameters
		model:	Specs.parametersOfType(["number", "location", "level"])
		TextField
		{
			name:				modelData.name
			label:				modelData.title
			value:				modelData["default"]
			placeholderText:	modelData.type === "level" ? qsTr("first level") : ""
			fieldWidth:			modelData.type === "level" ? 70 : 45
			visible:			Specs.uses(specification.value, modelData.name)
		}
	}

	Repeater
	{
		id:		integerParameters
		model:	Specs.parametersOfType(["integer"])
		IntegerField
		{
			name:		modelData.name
			label:		modelData.title
			defaultValue: Number(modelData["default"])
			fieldWidth:	35
			visible:	Specs.uses(specification.value, modelData.name)
		}
	}

	Repeater
	{
		id:		choiceParameters
		model:	Specs.parametersOfType(["choice"])
		DropDown
		{
			name:		modelData.name
			label:		modelData.title
			values:		modelData.choices.map(function(c) { return { label: c.title, value: c.value }; })
			startValue:	modelData["default"]
			visible:	Specs.uses(specification.value, modelData.name)
		}
	}

	// the term: computed from the row, never taken from a loaded option (a file, R syntax or RPC may carry a stale one)
	readonly property string computedLabel:
	{
		var values = {};
		for (var repeater of [textParameters, integerParameters, choiceParameters])
			for (var i = 0; i < repeater.count; i++)
			{
				var field = repeater.itemAt(i);
				if (field) values[field.name] = field.value;
			}
		return Specs.label(row.variableName, specification.value, values);
	}

	TextField
	{
		id:				label
		name:			"label"
		visible:		false
		value:			row.computedLabel
		onValueChanged:	if (value !== row.computedLabel) Qt.callLater(function() { label.value = Qt.binding(function() { return row.computedLabel; }); })	// a loaded value replaced the binding: restore it
	}

	Text // what the models get
	{
		text:			label.value === "" ? "" : "→  " + label.value
		color:			jaspTheme.textDisabled
		font:			jaspTheme.font
		Layout.leftMargin: 8
	}
}
