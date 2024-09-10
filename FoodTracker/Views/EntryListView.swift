//
//  EntryListView.swift
//  FoodTracker
//
//  Created by Kai Becker on 09.09.24.
//

import SwiftUI

struct EntryListView: View {
    @State private var calroriesInput = ""
    @State private var nameInput = ""
    @State private var addSheet = false
    @State private var alert = false
    @State var entries: [Entry] = [
        .init(title: "Reispfanne", date: Date(), calories: 620),
        .init(title: "Porrrige", date: Date(), calories: 250),
        .init(title: "Bircher-Müsli", date: Date(), calories: 410),
        .init(title: "Lachs-Nudeln", date: Date(), calories: 710),
        .init(title: "Sandwich", date: Date(), calories: 310),
        .init(title: "Gemüsepfanne", date: Date(), calories: 300)]
    
    var body: some View {
        
        List{
            Section("Heute") {
                ForEach(entries) { entry in
                    MealListItemView(meal: entry)
// Swipe - Entfernen
                .swipeActions{
                    Button(role: .destructive, action: {entries.removeAll(where: {$0.id == entry.id})}, label: {Text("Entfernen")})
                        }
                }
            }
// Button - Hinzufügen
            Button(action: {addSheet = true}) {
                    Label("Hinzufügen", systemImage: "text.badge.plus")}
            .frame(width: 315, height: 35)
            .background(Color.green)
            .foregroundColor(.black)
            .cornerRadius(7)
            .shadow(radius: 10)
            
            .sheet(isPresented: $addSheet) {
                AddSheetView()
            }
// Button - Alle Entfernen
            Button(action: { alert = true }) {
                            Label("Alle Einträge Entfernen", systemImage: "trash.fill")
                        }
            .foregroundColor(.white)
            .padding(.horizontal, 10)
            .padding(.vertical,3)
            .frame(maxWidth: .infinity)
            .background(Color(.systemRed).opacity(0.8))
            .cornerRadius(7)
            .shadow(radius: 10)
            
// Alert - Alle Entfernen
            .alert("Alle Einträge Entfernen", isPresented: $alert) {
                Button("Abbrechen", role: .cancel) {}
                Button("Entfernen", role: .destructive)
                {entries.removeAll()}
            } message: {
                Text("Sind Sie sich sicher?")
            }
        }
    }
}
#Preview {
    EntryListView()
}
