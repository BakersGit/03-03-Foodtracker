//
//  Entry.swift
//  FoodTracker
//
//  Created by Kai Becker on 09.09.24.
//

import Foundation

struct Entry: Identifiable {
    let id = UUID()
    var title: String
    var date: Date
    var calories: Int
    var picture: String
}
