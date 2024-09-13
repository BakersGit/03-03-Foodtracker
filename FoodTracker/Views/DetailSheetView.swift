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
        ScrollView{
            VStack(spacing: 20) {
                Text("\(entry.date, style: .date)")
                HStack{
                    Text(entry.title)
                    Text("\(entry.calories) Kalorien")
                        .foregroundColor(.black)
                        .padding(.horizontal, 10)
                        .padding(.vertical,3)
                        .frame(width: 120, height: 30)
                        .background(entry.calories >= 500 ? .red : .green)
                        .cornerRadius(7)
                        .shadow(radius: 10)
                }
                Image("\(entry.picture)")
                    .resizable()
                    .frame(width: 250, height: 240)
                    .cornerRadius(45)
                HStack {
                    Text("Zutatenliste - ")
                    Image(systemName: "arrowshape.down")
                }
                .foregroundColor(.black)
                .padding(.horizontal, 10)
                .padding(.vertical,3)
                .frame(width: 180, height: 30)
                .background(Color(.systemMint).opacity(0.1))
                .cornerRadius(7)
                .shadow(radius: 10)
                
                Image("zutaten")
                    .resizable()
                    .frame(width: 250, height: 240)
                    .cornerRadius(45)
                Text("Zutatenliste - ")
                Image(systemName: "arrowshape.down")
                Image("zutaten")
                    .resizable()
                    .frame(width: 250, height: 240)
                    .cornerRadius(45)
            }
            .padding()
        }
        .scrollContentBackground(.hidden).background(Image("back2").resizable().scaledToFill().ignoresSafeArea())
    }
    
}

#Preview {
    DetailSheetView(entry: Entry(title: "", date: Date(), calories: 123, picture: "reispfanne"))
}
