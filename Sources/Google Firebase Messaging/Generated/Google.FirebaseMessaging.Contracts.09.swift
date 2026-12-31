public import Google_FirebaseMessaging_Types

extension Google.FirebaseMessaging.Path.Project {
    public struct Messages: Sendable {
        package let contract: GoogleFirebaseMessagingContracts.API
        package let projectId: String
    }
}

extension Google.FirebaseMessaging.Path.Project {
    public var messages: Google.FirebaseMessaging.Path.Project.Messages { .init(contract: contract, projectId: projectId) }
}

extension Google.FirebaseMessaging.Path.Project.Messages {
    public func send(message: Google.FirebaseMessaging.Message, fields: String? = nil, validateOnly: Bool? = nil) async throws(Google.FirebaseMessaging.Failure) -> Google.FirebaseMessaging.Message {
        try await self.contract.projects.messages.send(
            projectId: self.projectId,
            GoogleFirebaseMessagingContracts.API.Projects.Messages.Request.SendQuery(fields: fields),
            GoogleFirebaseMessagingContracts.API.Projects.Messages.Request.Send(message: message, validateOnly: validateOnly)
        )
    }
}
