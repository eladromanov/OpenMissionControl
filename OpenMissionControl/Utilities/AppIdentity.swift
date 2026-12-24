import Foundation

enum AppIdentity {
    // Only the two local variants should replace one another on launch.
    private static let releaseIdentifier = "dev.local.OpenMissionControl"
    static let localBundleIdentifiers = [releaseIdentifier, releaseIdentifier + ".debug"]

    static let bundleIdentifier = Bundle.main.bundleIdentifier ?? releaseIdentifier
    static let displayName =
        Bundle.main.object(forInfoDictionaryKey: "CFBundleDisplayName") as? String
        ?? "Open Mission Control Local"
}
