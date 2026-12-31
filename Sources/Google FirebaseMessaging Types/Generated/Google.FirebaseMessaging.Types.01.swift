import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.FirebaseMessaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var android: Google.FirebaseMessaging.AndroidConfig?
        @Named("androidV2")
        public var androidV2: Google.FirebaseMessaging.AndroidConfigV2?
        public var apns: Google.FirebaseMessaging.ApnsConfig?
        public var condition: String?
        public var data: [String: String]?
        @Named("fcmOptions")
        public var fcmOptions: Google.FirebaseMessaging.FcmOptions?
        public var fid: String?
        public var name: String?
        public var notification: Google.FirebaseMessaging.Notification?
        public var token: String?
        public var topic: String?
        public var webpush: Google.FirebaseMessaging.WebpushConfig?

        @inline(never)
        public init(
            android: Google.FirebaseMessaging.AndroidConfig? = nil,
            androidV2: Google.FirebaseMessaging.AndroidConfigV2? = nil,
            apns: Google.FirebaseMessaging.ApnsConfig? = nil,
            condition: String? = nil,
            data: [String: String]? = nil,
            fcmOptions: Google.FirebaseMessaging.FcmOptions? = nil,
            fid: String? = nil,
            name: String? = nil,
            notification: Google.FirebaseMessaging.Notification? = nil,
            token: String? = nil,
            topic: String? = nil,
            webpush: Google.FirebaseMessaging.WebpushConfig? = nil
        ) {
            self.android = android
            self.androidV2 = androidV2
            self.apns = apns
            self.condition = condition
            self.data = data
            self.fcmOptions = fcmOptions
            self.fid = fid
            self.name = name
            self.notification = notification
            self.token = token
            self.topic = topic
            self.webpush = webpush
        }
    }
}
