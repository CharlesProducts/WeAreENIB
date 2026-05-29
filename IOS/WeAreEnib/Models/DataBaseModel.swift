//
//  DataBaseModel.swift
//  WeAreEnib
//
//  Created by Charles on 20/05/2024.
//

import CoreData
import Foundation

struct PersistenceController {
    static let shared = PersistenceController()

    let container: NSPersistentContainer

    init() {
        container = NSPersistentContainer(name: "DataBase")
        container.loadPersistentStores { (_, error) in
            if let error = error {
                fatalError("Erreur de chargement du store CoreData: \(error.localizedDescription)")
            }
        }
    }
}
