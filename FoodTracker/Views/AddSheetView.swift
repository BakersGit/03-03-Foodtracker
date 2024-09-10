//
//  AddSheetView.swift
//  FoodTracker
//
//  Created by Kai Becker on 10.09.24.
//

import SwiftUI

struct AddSheetView: View {
    
    @State private var calroriesInput = ""
    @State private var nameInput = ""
    @Binding var entries: [Entry]
    @Binding var addSheet: Bool

    var body: some View {
        
        
        Form {
            Section("Eintrag") {
                TextField("Name", text: $nameInput)
                TextField("Kalorien", text: $calroriesInput)

            }
            Section{
                Button("Hinzufügen"){
                    entries.append(Entry(title: nameInput, date: Date(), calories: Int(calroriesInput) ?? 0, picture: ""))
                    calroriesInput = ""
                    nameInput = ""
                    addSheet = false
                }
            }
            }
    }
}

#Preview {
    AddSheetView(entries: .constant([]), addSheet: .constant(false))
}

