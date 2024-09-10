//
//  DetailSheetView.swift
//  FoodTracker
//
//  Created by Kai Becker on 10.09.24.
//

import SwiftUI

struct DetailSheetView: View {
    
    let entry: Entry
    
    var body: some View {
        
        VStack(spacing: 20) {
        Text("\(entry.date, style: .date)")
            HStack{
                Text(entry.title)
                Text("\(entry.calories) Kalorien")
                    .foregroundColor(entry.calories >= 500 ? .red : .black)
            }
            Image("\(entry.picture)")
                .resizable()
                .frame(width: 320, height: 350)
            Spacer()
        }
        .padding()    }
}

#Preview {
    DetailSheetView(entry: Entry(title: "", date: Date(), calories: 123, picture: ""))
}
