public import Google_FirebaseMessaging_Types

extension Google.FirebaseMessaging.Path {
    public struct Projects: Sendable {
        package let contract: GoogleFirebaseMessagingContracts.API
    }
}

extension Google.FirebaseMessaging.Path {
    public var projects: Google.FirebaseMessaging.Path.Projects { .init(contract: contract) }
}
