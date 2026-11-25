//
//  DataController.swift
//  HEIN
//
//  Created by Odai Tmrawe on 24/11/2026.
//

import Foundation
internal import CoreData
import Combine


class DataController: ObservableObject {
    let container = NSPersistentContainer(name: "ProductDC")
    init() {
        container.loadPersistentStores { description, error in

            if let error = error {
                print("Core Data error: \(error.localizedDescription)")
            }
        }
    }
    
 
}
