public import Google_FirebaseMessaging_Types

extension Google.FirebaseMessaging.Path.Project {
    public struct Registrations: Sendable {
        package let contract: GoogleFirebaseMessagingContracts.API
        package let projectId: String
    }
}

extension Google.FirebaseMessaging.Path.Project {
    public var registrations: Google.FirebaseMessaging.Path.Project.Registrations { .init(contract: contract, projectId: projectId) }
}
