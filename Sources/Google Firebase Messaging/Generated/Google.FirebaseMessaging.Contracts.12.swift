public import Google_FirebaseMessaging_Types

extension Google.FirebaseMessaging.Path.Project.Registration {
    public struct TopicSubscriptions: Sendable {
        package let contract: GoogleFirebaseMessagingContracts.API
        package let projectId: String
        package let registrationId: String
    }
}

extension Google.FirebaseMessaging.Path.Project.Registration {
    public var topicSubscriptions: Google.FirebaseMessaging.Path.Project.Registration.TopicSubscriptions { .init(contract: contract, projectId: projectId, registrationId: registrationId) }
}

extension Google.FirebaseMessaging.Path.Project.Registration.TopicSubscriptions {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.FirebaseMessaging.Failure) -> Google.FirebaseMessaging.ListTopicSubscriptionsResponse {
        try await self.contract.projects.registrations.topicSubscriptions.list(
            projectId: self.projectId,
            registrationId: self.registrationId,
            GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        _ query: GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.CreateQuery,
        _ request: GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.Create
    ) async throws(Google.FirebaseMessaging.Failure) -> Google.FirebaseMessaging.TopicSubscription {
        try await self.contract.projects.registrations.topicSubscriptions.create(projectId: self.projectId, registrationId: self.registrationId, query, request)
    }
}
