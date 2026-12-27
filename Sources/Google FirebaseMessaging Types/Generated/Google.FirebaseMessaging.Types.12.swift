import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.FirebaseMessaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AndroidRemoteNotification: Hashable, Sendable, JSON.Coded {
        @Named("mutableContent")
        public var mutableContent: Bool?
        public var notification: Google.FirebaseMessaging.AndroidNotificationV2?
        @Named("useAsV1DataMessage")
        public var useAsV1DataMessage: Bool?

        public init(mutableContent: Bool? = nil, notification: Google.FirebaseMessaging.AndroidNotificationV2? = nil, useAsV1DataMessage: Bool? = nil) {
            self.mutableContent = mutableContent
            self.notification = notification
            self.useAsV1DataMessage = useAsV1DataMessage
        }
    }
}
