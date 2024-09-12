//
//  AddSheetView.swift
//  FoodTracker
//
//  Created by Kai Becker on 10.09.24.
//

import SwiftUI

struct AddSheetView: View {
    @State private var selectedDate = Date()
    @State private var calroriesInput = ""
    @State private var nameInput = ""
    @Binding var entries: [Entry]
    @Binding var addSheet: Bool

    var body: some View {
            Form {
                Section("Datum") {
                    DatePicker("Datum", selection: $selectedDate, displayedComponents: .date)
                        .datePickerStyle(WheelDatePickerStyle())
                }
                Section("Mahlzeit") {
                    
                    TextField("Name", text: $nameInput)
                    TextField("Kalorien", text: $calroriesInput)
                    
                }
                Section("Aktion") {
                    Button("Hinzufügen"){
                        entries.append(Entry(title: nameInput, date: selectedDate, calories: Int(calroriesInput) ?? 0, picture: "foodPlaceholder"))
                        calroriesInput = ""
                        nameInput = ""
                        addSheet = false
                    }
                }
            }
            .scrollContentBackground(.hidden).background(Image("back5").resizable().scaledToFill().ignoresSafeArea())
        }
            
    }


#Preview {
    AddSheetView(entries: .constant([]), addSheet: .constant(false))
}

