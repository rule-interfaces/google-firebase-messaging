import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.FirebaseMessaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApnsFcmOptions: Hashable, Sendable, JSON.Coded {
        @Named("analyticsLabel")
        public var analyticsLabel: String?
        public var image: String?

        public init(analyticsLabel: String? = nil, image: String? = nil) {
            self.analyticsLabel = analyticsLabel
            self.image = image
        }
    }
}
