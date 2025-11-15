//
//  JoyantaTaskApp.swift
//  JoyantaTask
//
//  Created by Joyanta Mondal on 15/11/25.
//

import SwiftUI
import CoreData

@main
struct JoyantaTaskApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
