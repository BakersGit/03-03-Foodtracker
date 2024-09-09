//
//  EntryListView.swift
//  FoodTracker
//
//  Created by Kai Becker on 09.09.24.
//

import SwiftUI

struct EntryListView: View {
    
    var entries: [Entry] = [
Entry(title: "Reispfanne", date: Date(), calories: 100),
Entry(title: "Bircher-Müsli", date: Date(), calories: 100),
Entry(title: "Porrrige", date: Date(), calories: 100),
Entry(title: "Gemüsepfanne", date: Date(), calories: 100)
]
    
    var body: some View {
        
        List(entries) { entry in
            HStack{
                Text(entry.title)
                Spacer()
                Text("\(entry.calories) cal")
            }
        }
    }
}

#Preview {
    EntryListView()
}
