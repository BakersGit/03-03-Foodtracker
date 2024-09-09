//
//  Entry.swift
//  FoodTracker
//
//  Created by Kai Becker on 09.09.24.
//

import Foundation

struct Entry: Identifiable {
    var id: String
    var title: String
    var date: Date
    var calories: Int
}
