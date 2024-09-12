
import SwiftUI

struct DashboardView: View {
    @State private var caloriesTotal: Int = 800
    @State private var mealsTotal: Int = 5
    
    var body: some View {
        ZStack(alignment: .center){
            Image("back2")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea(.container, edges: .top)
            VStack(spacing: 20) {
                
                Text("Dashboard")
                    .font(.title)
                    .fontWeight(.semibold)
                    .foregroundColor(.black)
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
                .frame(maxWidth: 200)
                .padding(.horizontal, 50)
                .padding(.vertical, 15)
                .background(Color(.systemGray5))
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
                        .foregroundColor(.red)
                }
                .frame(maxWidth: 200)
                .padding(.horizontal, 50)
                .padding(.vertical, 15)                .background(Color(.systemGray5))
                .cornerRadius(30)
                .shadow(radius: 10)
                
                Text("Durchschnitt pro Mahlzeit")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                
                    .padding()
                HStack{
                    Text("\(caloriesTotal/mealsTotal) kcal")
                        .foregroundColor(caloriesTotal >= 330 ? .red : .green)
                        .font(.system(size: 22, weight: .semibold, design: .monospaced))
                    Image(systemName: "bolt")
                        .resizable()
                        .frame(width: 20, height: 20)
                        .foregroundColor(.orange)
                }
                .padding(.horizontal, 50)
                .padding(.vertical, 15)                .background(Color(.systemGray5))
                .cornerRadius(30)
                .shadow(radius: 10)
                Spacer()
                
            }
            .padding()
            
        }
    }
}
#Preview {
    DashboardView()
}
