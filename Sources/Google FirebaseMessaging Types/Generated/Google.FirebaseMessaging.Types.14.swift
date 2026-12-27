import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.FirebaseMessaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebpushFcmOptions: Hashable, Sendable, JSON.Coded {
        @Named("analyticsLabel")
        public var analyticsLabel: String?
        public var link: String?

        public init(analyticsLabel: String? = nil, link: String? = nil) {
            self.analyticsLabel = analyticsLabel
            self.link = link
        }
    }
}
