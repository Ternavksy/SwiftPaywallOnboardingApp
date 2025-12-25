import SwiftUI

struct PaywallView: View {
    @EnvironmentObject var subs: SubscriptionManager
    @State private var isLoading = false
    @State private var message: String?

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                Spacer()

                Text("Оформите подписку")
                    .font(.title)
                    .bold()

                Text("Доступ ко всему контенту")
                    .foregroundColor(.secondary)

                VStack(spacing: 12) {
                    ForEach(SubscriptionManager.Plan.allCases, id: \.self) { plan in
                        Button(action: {
                            subs.selectedPlan = plan
                        }) {
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(plan.rawValue)
                                        .font(.headline)

                                    Text(plan.displayName)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }

                                Spacer()

                                if subs.selectedPlan == plan {
                                    Image(systemName: "checkmark.circle.fill")
                                }
                            }
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke()
                            )
                        }
                    }
                }
                .padding(.horizontal)

                if let message = message {
                    Text(message)
                        .foregroundColor(.green)
                }

                Spacer()

                Button(action: {
                    isLoading = true
                    subs.purchase(subs.selectedPlan) { success in
                        isLoading = false
                        message = success
                            ? "Покупка прошла успешно"
                            : "Ошибка покупки"
                    }
                }) {
                    HStack {
                        if isLoading {
                            ProgressView()
                                .padding(.trailing, 8)
                        }

                        Text("Продолжить")
                            .bold()
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.accentColor)
                            .opacity(0.1)
                    )
                }
                .disabled(isLoading)
                .padding()

                HStack {
                    Button("Восстановить") {
                        subs.restorePurchases { restored in
                            message = restored
                                ? "Восстановлено"
                                : "Ничего не найдено"
                        }
                    }

                    Spacer()

                    Button("Тест: сбросить подписку") {
                        subs.signOut()
                    }
                }
                .padding(.horizontal)
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
