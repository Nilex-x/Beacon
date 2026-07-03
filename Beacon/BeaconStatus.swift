//
//  BeaconStatus.swift
//  Beacon
//
//  Created by Nicolas Moreau on 3/7/26.
//

import SwiftUI

/// Les états de disponibilité, alignés sur le protocole BLE
/// (la rawValue sera envoyée telle quelle à l'ESP32 : 0=dispo, 1=occupé, 2=en appel)
enum BeaconStatus: UInt8, CaseIterable, Identifiable {
    case available = 0
    case busy = 1
    case onCall = 2

    var id: UInt8 { rawValue }

    var label: String {
        switch self {
        case .available: "Disponible"
        case .busy: "Occupé"
        case .onCall: "En appel"
        }
    }

    /// Emoji affiché dans la barre de menu (rendu en couleur, contrairement aux SF Symbols)
    var menuBarIcon: String {
        switch self {
        case .available: "🟢"
        case .busy: "🔴"
        case .onCall: "🔵"
        }
    }

    var color: Color {
        switch self {
        case .available: .green
        case .busy: .red
        case .onCall: .blue
        }
    }
}

/// Source de vérité de l'état courant.
/// Plus tard : fusion entre override manuel et détection d'appel (micro/caméra + process).
@Observable
final class StatusManager {
    /// État choisi manuellement depuis le menu
    var manualStatus: BeaconStatus = .available

    /// État effectif affiché (pour l'instant = manuel ; la détection d'appel
    /// viendra le surcharger avec la priorité : appel > manuel)
    var currentStatus: BeaconStatus {
        manualStatus
    }
}
