import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.FirebaseMessaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApnsConfig: Hashable, Sendable, JSON.Coded {
        @Named("fcmOptions")
        public var fcmOptions: Google.FirebaseMessaging.ApnsFcmOptions?
        public var headers: [String: String]?
        @Named("liveActivityToken")
        public var liveActivityToken: String?
        public var payload: [String: JSON]?

        public init(fcmOptions: Google.FirebaseMessaging.ApnsFcmOptions? = nil, headers: [String: String]? = nil, liveActivityToken: String? = nil, payload: [String: JSON]? = nil) {
            self.fcmOptions = fcmOptions
            self.headers = headers
            self.liveActivityToken = liveActivityToken
            self.payload = payload
        }
    }
}
