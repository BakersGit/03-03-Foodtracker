
import SwiftUI

struct EntryListView: View {
    
    @State private var selection: Entry? = nil
    @State private var details = false
    @State private var addSheet = false
    @State private var alert = false
    @State var entries: [Entry] = [
        .init(title: "Reispfanne", date: Date(), calories: 620, picture: "reispfanne"),
        .init(title: "Porrrige", date: Date(), calories: 250, picture: "porridge"),
        .init(title: "Bircher-Müsli", date: Date(), calories: 410, picture: "birchermüsli"),
        .init(title: "Lachs-Nudeln", date: Date(), calories: 710, picture: "lachsnudeln"),
               .init(title: "Sandwich", date: Date(), calories: 310, picture: "sandwich"),
        .init(title: "Gemüsepfanne", date: Date(), calories: 300, picture: "gemüsepfanne")]
    
    var body: some View {
            NavigationStack{
                VStack{
                    Image("foodPlaceholder")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 330,height: 170)
                        .cornerRadius(15)
                        .overlay(RoundedRectangle(cornerRadius: 15).stroke(Color.white, lineWidth: 7))
                    List{
                        Section("Heute") {
                            ForEach(entries) { entry in
                                NavigationLink(destination: DetailSheetView(entry: entry)) {
                                    MealListItemView(meal: entry)
                                }
                                // Swipe - Entfernen
                                .swipeActions{
                                    Button(role: .destructive, action: {entries.removeAll(where: {$0.id == entry.id})}, label: {Text("Entfernen")})
                                }
                            }
                        }
                        .padding(.top)
                    }
                    .cornerRadius(10)
                    VStack{
                        // Button - Hinzufügen
                        HStack{
                            Button(action: {addSheet = true}) {
                                Label("Hinzufügen", systemImage: "text.badge.plus")}
                            // Add - Sheet
                            .sheet(isPresented: $addSheet) {
                                AddSheetView(entries: $entries, addSheet: $addSheet)
                            }
                        }
                        .foregroundColor(.blue)
                        .frame(width: 230, height: 35)
                        .background(.white)
                        .cornerRadius(10)
                        .padding(.top)
                        // Button - Alle Entfernen
                        HStack{
                            Button(action: { alert = true }) {
                                Label("Alle Einträge Entfernen", systemImage: "trash.fill")
                            }
                        }
                        .foregroundColor(.red)
                        .frame(width: 230, height: 35)
                        .background(.white)
                        .cornerRadius(10)
                        .padding()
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
                .navigationTitle("Einträge")
                .sheet(item: $selection) { entry in
                    DetailSheetView(entry: entry)
                        .presentationDetents([.fraction(0.7), .large])
                }
                .background(Image("back1").resizable().scaledToFill().ignoresSafeArea(edges: [.top, .leading, .trailing]))
            .scrollContentBackground(.hidden)
            .frame(maxWidth: 360)
        }
    }
}
#Preview {
    EntryListView()
}


/*
 
 struct EntryListView: View {
     
     @State private var selection: Entry? = nil
     @State private var details = false
     @State private var addSheet = false
     @State private var alert = false
     @State var entries: [Entry] = [
         .init(title: "Reispfanne", date: Date(), calories: 620, picture: "reispfanne"),
         .init(title: "Porrrige", date: Date(), calories: 250, picture: "porridge"),
         .init(title: "Bircher-Müsli", date: Date(), calories: 410, picture: "birchermüsli"),
         .init(title: "Lachs-Nudeln", date: Date(), calories: 710, picture: "lachsnudeln"),
         //        .init(title: "Sandwich", date: Date(), calories: 310, picture: "sandwich"),
         .init(title: "Gemüsepfanne", date: Date(), calories: 300, picture: "gemüsepfanne")]
     
     var body: some View {
             NavigationStack{
                 List{
                     Image("foodPlaceholder")
                         . resizable()
                         .scaledToFill()
                         .frame(width: 360,height: 170)
                     Section("Heute") {
                         ForEach(entries) { entry in
                             NavigationLink(destination: DetailSheetView(entry: entry)) {
                                 MealListItemView(meal: entry)
                             }
                             // Swipe - Entfernen
                             .swipeActions{
                                 Button(role: .destructive, action: {entries.removeAll(where: {$0.id == entry.id})}, label: {Text("Entfernen")})
                             }
                         }
                     }
                     // Button - Hinzufügen
                     Button(action: {addSheet = true}) {
                         Label("Hinzufügen", systemImage: "text.badge.plus")}
                     // Add - Sheet
                     .sheet(isPresented: $addSheet) {
                         AddSheetView(entries: $entries, addSheet: $addSheet)
                     }
                     // Button - Alle Entfernen
                     Button(action: { alert = true }) {
                         Label("Alle Einträge Entfernen", systemImage: "trash.fill")
                     }
                     .foregroundColor(.red)
                     // Alert - Alle Entfernen
                     .alert("Alle Einträge Entfernen", isPresented: $alert) {
                         Button("Abbrechen", role: .cancel) {}
                         Button("Entfernen", role: .destructive)
                         {entries.removeAll()}
                     } message: {
                         Text("Sind Sie sich sicher?")
                     }
                 }
                 
                 .navigationTitle("Einträge")
  
                 .sheet(item: $selection) { entry in
                     DetailSheetView(entry: entry)
                         .presentationDetents([.fraction(0.7), .large])
                 }
                 .background(Image("back1").resizable().scaledToFill().ignoresSafeArea())
             .scrollContentBackground(.hidden)
             .frame(maxWidth: 360)
         }
     }
 }
 #Preview {
     EntryListView()
 }
 */
