
import SwiftUI

struct DashboardView: View {
    @State private var caloriesTotal: Int = 800
    @State private var mealsTotal: Int = 5
    
    var body: some View {

            VStack(spacing: 20) {
                Text("Dashoboard")
                    .font(.title2)
                    .fontWeight(.semibold)
                Image("foodPlaceholder")
                    . resizable()
                    .frame(width: 360,height: 220)
                    .cornerRadius(20)

                HStack {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Mahlzeiten Gesamt")
                            .font(.subheadline)
                            .fontWeight(.bold)
                        Text("\(mealsTotal) Meals")
                            .font(.system(size: 22, weight: .semibold, design: .monospaced))
                            .foregroundColor(mealsTotal >= 3 ? .red : .green)
                    }
                    Spacer()
                    Image(systemName: "fork.knife.circle")
                        .resizable()
                        .frame(width: 35, height: 35)
                        .foregroundColor(.blue)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(30)
                .shadow(radius: 10)
                HStack {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Kalorien Gesamt")
                            .font(.subheadline)
                            .fontWeight(.bold)
                        Text("\(caloriesTotal) Cal")
                            .font(.system(size: 22, weight: .semibold, design: .monospaced))
                            .foregroundColor(caloriesTotal >= 1200 ? .red : .green)
                    }
                    Spacer()
                    Image(systemName: "flame.circle")
                        .resizable()
                        .frame(width: 35, height: 35)
                        .foregroundColor(.blue)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(30)
                .shadow(radius: 10)
                
                Text("Durchschnitt pro Mahlzeit")
                    .font(.title3)
                    .fontWeight(.bold)
                    .padding()
                HStack{
                    Text("\(caloriesTotal/mealsTotal) kcal")
                        .foregroundColor(caloriesTotal >= 330 ? .red : .green)
                        .font(.system(size: 22, weight: .semibold, design: .monospaced))
                    Image(systemName: "bolt")
                        .resizable()
                        .frame(width: 20, height: 20)
                        .foregroundColor(.yellow)
                }
                
            }
            .background(.gray)
            .cornerRadius(30)

                .padding(10)
                .shadow(radius: 5)
            }
    
        }
        
    

#Preview {
    DashboardView()
}
