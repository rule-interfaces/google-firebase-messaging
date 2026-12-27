public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.FirebaseMessaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AndroidConfig: Hashable, Sendable, JSON.Coded {
        @Named("bandwidthConstrainedOk")
        public var bandwidthConstrainedOk: Bool?
        @Named("collapseKey")
        public var collapseKey: String?
        public var data: [String: String]?
        @Named("directBootOk")
        public var directBootOk: Bool?
        @Named("fcmOptions")
        public var fcmOptions: Google.FirebaseMessaging.AndroidFcmOptions?
        public var notification: Google.FirebaseMessaging.AndroidNotification?
        public var priority: Google.FirebaseMessaging.AndroidConfig.Priority?
        @Named("restrictedPackageName")
        public var restrictedPackageName: String?
        @Named("restrictedSatelliteOk")
        public var restrictedSatelliteOk: Bool?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(
            bandwidthConstrainedOk: Bool? = nil,
            collapseKey: String? = nil,
            data: [String: String]? = nil,
            directBootOk: Bool? = nil,
            fcmOptions: Google.FirebaseMessaging.AndroidFcmOptions? = nil,
            notification: Google.FirebaseMessaging.AndroidNotification? = nil,
            priority: Google.FirebaseMessaging.AndroidConfig.Priority? = nil,
            restrictedPackageName: String? = nil,
            restrictedSatelliteOk: Bool? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil
        ) {
            self.bandwidthConstrainedOk = bandwidthConstrainedOk
            self.collapseKey = collapseKey
            self.data = data
            self.directBootOk = directBootOk
            self.fcmOptions = fcmOptions
            self.notification = notification
            self.priority = priority
            self.restrictedPackageName = restrictedPackageName
            self.restrictedSatelliteOk = restrictedSatelliteOk
            self.ttl = ttl
        }
    }
}

extension Google.FirebaseMessaging.AndroidConfig.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NORMAL": .normal
            case "HIGH": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "NORMAL"
        case .high: "HIGH"
        case .other(let value): value
        }
    }
}

extension Google.FirebaseMessaging.AndroidConfig {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case high
        case other(String)
    }
}
