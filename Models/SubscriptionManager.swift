import Foundation
import Combine

@MainActor
final class SubscriptionManager: ObservableObject {
    static let shared = SubscriptionManager()

    @Published private(set) var isSubscribed: Bool
    @Published var selectedPlan: Plan = .monthly

    private let storage: SubscriptionStorage

    enum Plan: String, CaseIterable {
        case monthly = "Monthly"
        case yearly  = "Yearly"

        var displayName: String {
            switch self {
            case .monthly: return "Месяц — 199 ₽"
            case .yearly:  return "Год — 999 ₽ (экономия)"
            }
        }
    }

    // MARK: - Init

    private init(storage: SubscriptionStorage = UserDefaultsSubscriptionStorage()) {
        self.storage = storage
        self.isSubscribed = storage.load()
    }

    // MARK: - Public API

    func purchase(_ plan: Plan, completion: @escaping (Bool) -> Void) {
        guard !isSubscribed else {
            completion(true) // уже активна
            return
        }

        simulateNetwork(delay: 1.0) { [weak self] in
            guard let self else { return }
            self.applySubscription(plan: plan)
            completion(true)
        }
    }

    func restorePurchases(completion: @escaping (Bool) -> Void) {
        simulateNetwork(delay: 0.6) { [weak self] in
            guard let self else { return }
            let restored = self.storage.load()
            self.isSubscribed = restored
            completion(restored)
        }
    }

    func signOut() {
        isSubscribed = false
        storage.clear()
    }


    private func applySubscription(plan: Plan) {
        selectedPlan = plan
        isSubscribed = true
        storage.save(true)
    }

    private func simulateNetwork(delay: TimeInterval, _ action: @escaping () -> Void) {
        DispatchQueue.global().asyncAfter(deadline: .now() + delay) {
            Task { @MainActor in action() }
        }
    }
}

// MARK: - Storage Layer

protocol SubscriptionStorage {
    func load() -> Bool
    func save(_ value: Bool)
    func clear()
}

struct UserDefaultsSubscriptionStorage: SubscriptionStorage {
    private let key = "isSubscribed"
    private let defaults = UserDefaults.standard

    func load() -> Bool {
        defaults.bool(forKey: key)
    }

    func save(_ value: Bool) {
        defaults.set(value, forKey: key)
    }

    func clear() {
        defaults.removeObject(forKey: key)
    }
}
