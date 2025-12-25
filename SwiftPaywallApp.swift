import SwiftUI


@main
struct SwiftPaywallApp: App {
@StateObject private var subs = SubscriptionManager.shared
@AppStorage("hasSeenOnboarding") private var hasSeenOnboarding: Bool = false


var body: some Scene {
WindowGroup {
Group {
if subs.isSubscribed {
    MainView()
} else {
    if hasSeenOnboarding {
        PaywallView()
} else {
    OnboardingView()
    }
    }
    }
    .environmentObject(subs)
    }
    }
    }
