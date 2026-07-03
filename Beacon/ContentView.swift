//
//  ContentView.swift
//  Beacon
//
//  Created by Nicolas Moreau on 3/7/26.
//

import SwiftUI

/// Contenu du menu affiché en cliquant sur l'icône de la barre de menu
struct ContentView: View {
    @Environment(StatusManager.self) private var statusManager

    var body: some View {
        // Un bouton par état, avec une coche sur l'état actif
        ForEach(BeaconStatus.allCases) { status in
            Button {
                statusManager.manualStatus = status
            } label: {
                if statusManager.currentStatus == status {
                    Text("✓ \(status.menuBarIcon) \(status.label)")
                } else {
                    Text("\(status.menuBarIcon) \(status.label)")
                }
            }
        }

        Divider()

        Button("Quitter Beacon") {
            NSApplication.shared.terminate(nil)
        }
        .keyboardShortcut("q")
    }
}
