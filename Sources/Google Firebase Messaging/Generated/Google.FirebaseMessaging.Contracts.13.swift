public import Coder
public import Google_FirebaseMessaging_Types
public import IETF_RFC_3339

extension Google.FirebaseMessaging.Path.Project.Registration {
    public struct TopicSubscription: Sendable {
        package let contract: GoogleFirebaseMessagingContracts.API
        package let projectId: String
        package let registrationId: String
        package let topicSubscriptionId: String
    }
}

extension Google.FirebaseMessaging.Path.Project.Registration {
    public func topicSubscription(_ topicSubscriptionId: String) -> Google.FirebaseMessaging.Path.Project.Registration.TopicSubscription {
        .init(contract: contract, projectId: projectId, registrationId: registrationId, topicSubscriptionId: topicSubscriptionId)
    }
}

extension Google.FirebaseMessaging.Path.Project.Registration.TopicSubscription {
    public func get(fields: String? = nil) async throws(Google.FirebaseMessaging.Failure) -> Google.FirebaseMessaging.TopicSubscription {
        try await self.contract.projects.registrations.topicSubscriptions.get(
            projectId: self.projectId,
            registrationId: self.registrationId,
            topicSubscriptionId: self.topicSubscriptionId,
            GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        allowMissing: Bool? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        topicName: String? = nil
    ) async throws(Google.FirebaseMessaging.Failure) -> Google.FirebaseMessaging.TopicSubscription {
        try await self.contract.projects.registrations.topicSubscriptions.update(
            projectId: self.projectId,
            registrationId: self.registrationId,
            topicSubscriptionId: self.topicSubscriptionId,
            GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.UpdateQuery(allowMissing: allowMissing, fields: fields),
            GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.Update(createTime: createTime, name: name, topicName: topicName)
        )
    }

    public func delete(allowMissing: Bool? = nil) async throws(Google.FirebaseMessaging.Failure) {
        try await self.contract.projects.registrations.topicSubscriptions.delete(
            projectId: self.projectId,
            registrationId: self.registrationId,
            topicSubscriptionId: self.topicSubscriptionId,
            GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.DeleteQuery(allowMissing: allowMissing)
        )
    }
}
