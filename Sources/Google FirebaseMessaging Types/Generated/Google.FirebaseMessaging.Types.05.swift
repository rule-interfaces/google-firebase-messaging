public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.FirebaseMessaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AndroidConfigV2: Hashable, Sendable, JSON.Coded {
        @Named("backgroundSync")
        public var backgroundSync: JSON?
        @Named("bandwidthConstrainedOk")
        public var bandwidthConstrainedOk: Bool?
        @Named("collapseKey")
        public var collapseKey: String?
        public var data: [String: String]?
        @Named("directBootOk")
        public var directBootOk: Bool?
        @Named("fcmOptions")
        public var fcmOptions: Google.FirebaseMessaging.AndroidFcmOptions?
        @Named("remoteNotification")
        public var remoteNotification: Google.FirebaseMessaging.AndroidRemoteNotification?
        @Named("restrictedPackageName")
        public var restrictedPackageName: String?
        @Named("restrictedSatelliteOk")
        public var restrictedSatelliteOk: Bool?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(
            backgroundSync: JSON? = nil,
            bandwidthConstrainedOk: Bool? = nil,
            collapseKey: String? = nil,
            data: [String: String]? = nil,
            directBootOk: Bool? = nil,
            fcmOptions: Google.FirebaseMessaging.AndroidFcmOptions? = nil,
            remoteNotification: Google.FirebaseMessaging.AndroidRemoteNotification? = nil,
            restrictedPackageName: String? = nil,
            restrictedSatelliteOk: Bool? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil
        ) {
            self.backgroundSync = backgroundSync
            self.bandwidthConstrainedOk = bandwidthConstrainedOk
            self.collapseKey = collapseKey
            self.data = data
            self.directBootOk = directBootOk
            self.fcmOptions = fcmOptions
            self.remoteNotification = remoteNotification
            self.restrictedPackageName = restrictedPackageName
            self.restrictedSatelliteOk = restrictedSatelliteOk
            self.ttl = ttl
        }
    }
}
