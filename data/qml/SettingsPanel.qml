/*
 * Stellarium
 * Copyright (C) 2013 Fabien Chereau
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License
 * as published by the Free Software Foundation; either version 2
 * of the License, or (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software
 * Foundation, Inc., 51 Franklin Street, Suite 500, Boston, MA  02110-1335, USA.
 */

import QtQuick 2.2

StelDialog {
	id: root
	title: qsTr("Menú")
	width: Math.min(parent.width * 0.82, 350 * rootStyle.scale)
	height: childrenRect.height
	Rectangle { width: parent.width; height: rows.height; color: "#f218222f" }
    Column {
        id: rows
		width: parent.width
		Repeater {
			model: settingsModel
			StelListItem {
				text: qsTr(title)
				withArrow: true
				onClicked: root.openPage(page)
			}
		}
	}

	ListModel {
		id: settingsModel
		ListElement {
			title: QT_TR_NOOP("Fecha y hora")
			page: "TimeDialog.qml"
		}
		ListElement {
			title: QT_TR_NOOP("Paisaje")
			page: "LandscapesDialog.qml"
		}
		ListElement {
			title: QT_TR_NOOP("Ubicación")
			page: "LocationDialog.qml"
        }
        ListElement {
            title: QT_TR_NOOP("Vista del cielo")
            page: "ViewDialog.qml"
        }
		ListElement {
			title: QT_TR_NOOP("Culturas del cielo")
			page: "StarloreDialog.qml"
		}
		ListElement {
			title: QT_TR_NOOP("Ajustes avanzados")
			page: "AdvancedDialog.qml"
		}
        
		ListElement {
			title: QT_TR_NOOP("Acerca de")
			page: "AboutDialog.qml"
		}
	}
}
