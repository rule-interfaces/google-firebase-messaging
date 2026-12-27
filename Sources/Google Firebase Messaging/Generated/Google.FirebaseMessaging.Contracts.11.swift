public import Google_FirebaseMessaging_Types

extension Google.FirebaseMessaging.Path.Project {
    public struct Registration: Sendable {
        package let contract: GoogleFirebaseMessagingContracts.API
        package let projectId: String
        package let registrationId: String
    }
}

extension Google.FirebaseMessaging.Path.Project {
    public func registration(_ registrationId: String) -> Google.FirebaseMessaging.Path.Project.Registration { .init(contract: contract, projectId: projectId, registrationId: registrationId) }
}
