//
//  Entry.swift
//  FoodTracker
//
//  Created by Kai Becker on 09.09.24.
//

import Foundation

struct Entry: Identifiable {
    var id = UUID()
    var title: String
    var date: Date
    var calories: Int
}
