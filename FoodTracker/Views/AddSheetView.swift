//
//  AddSheetView.swift
//  FoodTracker
//
//  Created by Kai Becker on 10.09.24.
//

import SwiftUI

struct AddSheetView: View {
    
    @State private var addSheet = false
    @State private var calroriesInput = ""
    @State private var nameInput = ""
    
    @State var entries: [Entry] = [
        .init(title: "Reispfanne", date: Date(), calories: 620),
        .init(title: "Gemüsepfanne", date: Date(), calories: 300)]
    
    var body: some View {
        
        
        Form {
            Section("Eintrag") {
                TextField("Name", text: $nameInput)
                TextField("Kalorien", text: $calroriesInput)

            }
            Section{
                Button("Hinzufügen"){
                    entries.append(Entry(title: nameInput, date: Date(), calories: Int(calroriesInput)!))
                    calroriesInput = ""
                    nameInput = ""
                    addSheet = false
                }
            }
            }
    }
}

#Preview {
    AddSheetView()
}
