public import Google_FirebaseMessaging_Types

extension Google.FirebaseMessaging.Path {
    public struct Project: Sendable {
        package let contract: GoogleFirebaseMessagingContracts.API
        package let projectId: String
    }
}

extension Google.FirebaseMessaging.Path {
    public func project(_ projectId: String) -> Google.FirebaseMessaging.Path.Project { .init(contract: contract, projectId: projectId) }
}
