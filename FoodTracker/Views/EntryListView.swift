//
//  EntryListView.swift
//  FoodTracker
//
//  Created by Kai Becker on 09.09.24.
//

import SwiftUI

struct EntryListView: View {
    
   @State var entries: [Entry] = [
        .init(title: "Reispfanne", date: Date(), calories: 620),
        .init(title: "Porrrige", date: Date(), calories: 250),
        .init(title: "Bircher-Müsli", date: Date(), calories: 510),
        .init(title: "Gemüsepfanne", date: Date(), calories: 400)]
    
    var body: some View {
        
        List{
            Section("Today") {
                ForEach(entries) { entry in
                    MealListItemView(meal: entry)
                    .swipeActions{
                        Button(role: .destructive, action: {entries.removeAll(where: {$0.id == entry.id})}, label: {Text("Entfernen...")
                        }
                        )
                    }
                }
            }
            
        }
    }
}
#Preview {
    EntryListView()
}


