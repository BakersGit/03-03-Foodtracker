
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
            List{
                Image("foodPlaceholder")
                    . resizable()
                    .frame(width: 320,height: 120)
                Section("Heute") {
                    ForEach(entries) { entry in
                        NavigationLink(destination: DetailSheetView(entry: entry)) {
                            MealListItemView(meal: entry)
                        }
                            .buttonStyle(PlainButtonStyle())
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
                .buttonStyle(PlainButtonStyle())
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
        }
    }
}
#Preview {
    EntryListView()
}
/*
 .foregroundColor(.white)
 .padding(.horizontal, 10)
 .padding(.vertical,3)
 .frame(maxWidth: .infinity)
 .background(Color(.systemRed).opacity(0.8))
 .cornerRadius(7)
 .shadow(radius: 10)
 */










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
         .init(title: "Sandwich", date: Date(), calories: 310, picture: "sandwich"),
         .init(title: "Gemüsepfanne", date: Date(), calories: 300, picture: "gemüsepfanne")]
     
     var body: some View {
         NavigationStack{
             List{
                 Section("Heute") {
                     ForEach(entries) { entry in
                         Button(action: {
                             details = true
                             selection = entry
                         })
                         {MealListItemView(meal: entry)}
                             .buttonStyle(PlainButtonStyle())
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
                 .buttonStyle(PlainButtonStyle())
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
         }
     }
 }
 #Preview {
     EntryListView()
 }
 */
