import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.FirebaseMessaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AndroidFcmOptions: Hashable, Sendable, JSON.Coded {
        @Named("analyticsLabel")
        public var analyticsLabel: String?

        public init(analyticsLabel: String? = nil) {
            self.analyticsLabel = analyticsLabel
        }
    }
}
