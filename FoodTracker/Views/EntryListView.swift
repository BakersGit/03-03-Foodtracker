//
//  EntryListView.swift
//  FoodTracker
//
//  Created by Kai Becker on 09.09.24.
//

import SwiftUI

struct EntryListView: View {
    
    var entries: [Entry] = [
        .init(title: "Reispfanne", date: Date(), calories: 100),
        .init(title: "Bircher-Müsli", date: Date(), calories: 100),
        .init(title: "Porrrige", date: Date(), calories: 100),
        .init(title: "Gemüsepfanne", date: Date(), calories: 100)]
    
    var body: some View {
        
        List(entries) { entry in
            HStack{
                VStack(alignment: .leading){
                    Text(entry.title)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    Text(entry.date, style: .date)
                        .font(.caption2)
                }
                    Spacer()
                    Text("\(entry.calories) cal")
                    .font(.subheadline)
                    .foregroundColor(.red)
            }
            .padding(.horizontal, 10)
            .padding(.vertical,3)
            .background(Color(.systemMint))
            .cornerRadius(7)
            .shadow(radius: 10)

        }
    }
}

#Preview {
    EntryListView()
}
