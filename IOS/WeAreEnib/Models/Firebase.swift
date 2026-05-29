//
//  Firebase.swift
//  WeAreEnib
//
//  Created by Charles on 29/05/2024.
//

import Firebase
import FirebaseFirestore


final class FireDataManager {
    
    static let shared = FireDataManager()
    private init() {}
    
    let id = UUID().uuidString
    
    public func userAsFoundEverybody(userName: String) {
        let actionData: [String: Any] = [
            "userName": userName,
            "timestamp": Timestamp(date: Date())
        ]

        let ref = Firestore.firestore().collection("userFinished").document(id)
        ref.setData(actionData) { error in
            if let error = error {
                print("DEBUG : Error while sending data \(error.localizedDescription)")
            } else {
                // Handle success
            }
        }
    }
}
