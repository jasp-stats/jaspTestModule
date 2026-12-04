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
import JASP
import JASP.Controls
import "./common"

Form
{
	columns: 1
	ExplanationText
	{
		text:
		"This analysis tests the ColorPicker control: the chosen colors are shown in the table of options, " +
		"and a plot is drawn with them. Change a color (by typing it or with the color dialog) and check that the plot is redrawn.<br>" +
		"It is also used to check that jaspSyntax can parse a form with a ColorPicker."
	}

	ColorPicker
	{
		name:		"defaultColor"
		label:		qsTr("Default color")
	}

	ColorPicker
	{
		name:		"pointColor"
		label:		qsTr("Point color")
		value:		"red"
	}

	ColorPicker
	{
		name:			"lineColor"
		label:			qsTr("Line color")
		defaultValue:	"#00ff00"
		setButtonOnder:	true
	}

	CheckBox
	{
		name:		"useColor"
		label:		qsTr("Use colors in plot")
		checked:	true

		ColorPicker
		{
			name:		"nestedColor"
			label:		qsTr("Background color")
			value:		"lightyellow"
		}
	}
}
