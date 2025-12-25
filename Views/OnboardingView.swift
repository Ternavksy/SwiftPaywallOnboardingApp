import SwiftUI

struct OnboardingView: View {
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false

    var body: some View {
        TabView {
            OnboardingPage(
                image: "sparkles",
                title: "Добро пожаловать",
                text: "Краткое описание приложения. Используйте нейросети чтобы автоматизировать рутинные задачи.",
                action: completeOnboarding
            )

            OnboardingPage(
                image: "brain.head.profile",
                title: "Используй AI",
                text: "На каждом этапе можно подсказывать и генерировать контент с помощью нейросетей.",
                action: completeOnboarding
            )
        }
        .tabViewStyle(PageTabViewStyle())
    }

    private func completeOnboarding() {
        hasSeenOnboarding = true
    }
}

private struct OnboardingPage: View {
    let image: String
    let title: String
    let text: String
    let action: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            Spacer()

            Image(systemName: image)
                .resizable()
                .scaledToFit()
                .frame(width: 120, height: 120)

            Text(title)
                .font(.largeTitle.weight(.bold))

            Text(text)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Spacer()

            Button(action: action) {
                Text("Продолжить")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .strokeBorder()
                    )
            }
            .padding()
        }
        .padding()
    }
}
