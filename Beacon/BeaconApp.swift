//
//  BeaconApp.swift
//  Beacon
//
//  Created by Nicolas Moreau on 3/7/26.
//

import SwiftUI

@main
struct BeaconApp: App {
    @State private var statusManager = StatusManager()

    var body: some Scene {
        MenuBarExtra {
            ContentView()
                .environment(statusManager)
        } label: {
            // L'emoji reflète l'état courant directement dans la barre de menu
            Text(statusManager.currentStatus.menuBarIcon)
        }
        .menuBarExtraStyle(.menu)
    }
}
