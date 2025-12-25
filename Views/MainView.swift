import SwiftUI

struct MainView: View {
    @EnvironmentObject var subs: SubscriptionManager

    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Контент")) {
                    ForEach(0..<20) { i in
                        HStack {
                            Image("ronaldich")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 44, height: 44)
                                .clipShape(RoundedRectangle(cornerRadius: 8))

                            VStack(alignment: .leading) {
                                Text("Элемент \(i + 1)")
                                    .font(.headline)

                                Text("Краткое описание")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding(.vertical, 8)
                    }
                }
            }
            .listStyle(InsetGroupedListStyle())
            .navigationTitle("Главный экран")
        }
    }
}
