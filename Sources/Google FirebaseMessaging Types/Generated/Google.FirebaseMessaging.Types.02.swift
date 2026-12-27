import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.FirebaseMessaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTopicSubscriptionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("topicSubscriptions")
        public var topicSubscriptions: [Google.FirebaseMessaging.TopicSubscription]?

        public init(nextPageToken: String? = nil, topicSubscriptions: [Google.FirebaseMessaging.TopicSubscription]? = nil) {
            self.nextPageToken = nextPageToken
            self.topicSubscriptions = topicSubscriptions
        }
    }
}
