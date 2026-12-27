import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.FirebaseMessaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebpushConfig: Hashable, Sendable, JSON.Coded {
        public var data: [String: String]?
        @Named("fcmOptions")
        public var fcmOptions: Google.FirebaseMessaging.WebpushFcmOptions?
        public var headers: [String: String]?
        public var notification: [String: JSON]?

        public init(data: [String: String]? = nil, fcmOptions: Google.FirebaseMessaging.WebpushFcmOptions? = nil, headers: [String: String]? = nil, notification: [String: JSON]? = nil) {
            self.data = data
            self.fcmOptions = fcmOptions
            self.headers = headers
            self.notification = notification
        }
    }
}
