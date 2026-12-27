public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.FirebaseMessaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirebaseFcmV1AndroidNotificationV2LightSettings: Hashable, Sendable, JSON.Coded {
        public var color: Google.FirebaseMessaging.Color?
        @Named("lightOffDuration")
        public var lightOffDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("lightOnDuration")
        public var lightOnDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(
            color: Google.FirebaseMessaging.Color? = nil,
            lightOffDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            lightOnDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil
        ) {
            self.color = color
            self.lightOffDuration = lightOffDuration
            self.lightOnDuration = lightOnDuration
        }
    }
}
