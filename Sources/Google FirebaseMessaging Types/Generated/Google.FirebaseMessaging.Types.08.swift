public import JSON
public import JSON_Macros

extension Google.FirebaseMessaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notification: Hashable, Sendable, JSON.Coded {
        public var body: String?
        public var image: String?
        public var title: String?

        public init(body: String? = nil, image: String? = nil, title: String? = nil) {
            self.body = body
            self.image = image
            self.title = title
        }
    }
}
