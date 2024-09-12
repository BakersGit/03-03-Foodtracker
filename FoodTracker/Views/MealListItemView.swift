//
//  MealListItemView.swift
//  FoodTracker
//
//  Created by Kai Becker on 09.09.24.
//

import SwiftUI

struct MealListItemView: View {
    
    let meal: Entry
    
    var body: some View {
            HStack{
                VStack(alignment: .leading){
                    Text(meal.title)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    Text(meal.date, style: .date)
                        .font(.caption2)
                }
                Spacer()
                Text("\(meal.calories) cal")
                    .font(.subheadline)
                    .foregroundColor(meal.calories >= 500 ? .red : .black)
            }
            .background(
                Image("back3")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea())
            .padding(.horizontal, 10)
            .padding(.vertical,3)
            .cornerRadius(7)
            .shadow(radius: 10)
        
    }
}

#Preview {
    MealListItemView(meal: Entry(title: "asdff", date: Date(), calories: 123, picture: ""))
}

