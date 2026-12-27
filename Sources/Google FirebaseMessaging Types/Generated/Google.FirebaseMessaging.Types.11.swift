public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.FirebaseMessaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AndroidNotification: Hashable, Sendable, JSON.Coded {
        public var body: String?
        @Named("bodyLocArgs")
        public var bodyLocArgs: [String]?
        @Named("bodyLocKey")
        public var bodyLocKey: String?
        @Named("bypassProxyNotification")
        public var bypassProxyNotification: Bool?
        @Named("channelId")
        public var channelId: String?
        @Named("clickAction")
        public var clickAction: String?
        public var color: String?
        @Named("defaultLightSettings")
        public var defaultLightSettings: Bool?
        @Named("defaultSound")
        public var defaultSound: Bool?
        @Named("defaultVibrateTimings")
        public var defaultVibrateTimings: Bool?
        @Named("eventTime")
        public var eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var icon: String?
        public var image: String?
        @Named("lightSettings")
        public var lightSettings: Google.FirebaseMessaging.LightSettings?
        @Named("localOnly")
        public var localOnly: Bool?
        @Named("notificationCount")
        public var notificationCount: Int32?
        @Named("notificationPriority")
        public var notificationPriority: Google.FirebaseMessaging.AndroidNotification.NotificationPriority?
        public var proxy: Google.FirebaseMessaging.AndroidNotification.Proxy?
        public var sound: String?
        public var sticky: Bool?
        public var tag: String?
        public var ticker: String?
        public var title: String?
        @Named("titleLocArgs")
        public var titleLocArgs: [String]?
        @Named("titleLocKey")
        public var titleLocKey: String?
        @Named("vibrateTimings")
        public var vibrateTimings: [Coder::Coder.Text<Google.ProtocolBuffers.Duration>]?
        public var visibility: Google.FirebaseMessaging.AndroidNotification.Visibility?

        public init(
            body: String? = nil,
            bodyLocArgs: [String]? = nil,
            bodyLocKey: String? = nil,
            bypassProxyNotification: Bool? = nil,
            channelId: String? = nil,
            clickAction: String? = nil,
            color: String? = nil,
            defaultLightSettings: Bool? = nil,
            defaultSound: Bool? = nil,
            defaultVibrateTimings: Bool? = nil,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            icon: String? = nil,
            image: String? = nil,
            lightSettings: Google.FirebaseMessaging.LightSettings? = nil,
            localOnly: Bool? = nil,
            notificationCount: Int32? = nil,
            notificationPriority: Google.FirebaseMessaging.AndroidNotification.NotificationPriority? = nil,
            proxy: Google.FirebaseMessaging.AndroidNotification.Proxy? = nil,
            sound: String? = nil,
            sticky: Bool? = nil,
            tag: String? = nil,
            ticker: String? = nil,
            title: String? = nil,
            titleLocArgs: [String]? = nil,
            titleLocKey: String? = nil,
            vibrateTimings: [Coder::Coder.Text<Google.ProtocolBuffers.Duration>]? = nil,
            visibility: Google.FirebaseMessaging.AndroidNotification.Visibility? = nil
        ) {
            self.body = body
            self.bodyLocArgs = bodyLocArgs
            self.bodyLocKey = bodyLocKey
            self.bypassProxyNotification = bypassProxyNotification
            self.channelId = channelId
            self.clickAction = clickAction
            self.color = color
            self.defaultLightSettings = defaultLightSettings
            self.defaultSound = defaultSound
            self.defaultVibrateTimings = defaultVibrateTimings
            self.eventTime = eventTime
            self.icon = icon
            self.image = image
            self.lightSettings = lightSettings
            self.localOnly = localOnly
            self.notificationCount = notificationCount
            self.notificationPriority = notificationPriority
            self.proxy = proxy
            self.sound = sound
            self.sticky = sticky
            self.tag = tag
            self.ticker = ticker
            self.title = title
            self.titleLocArgs = titleLocArgs
            self.titleLocKey = titleLocKey
            self.vibrateTimings = vibrateTimings
            self.visibility = visibility
        }
    }
}

extension Google.FirebaseMessaging.AndroidNotification.NotificationPriority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRIORITY_UNSPECIFIED": .priorityUnspecified
            case "PRIORITY_MIN": .priorityMin
            case "PRIORITY_LOW": .priorityLow
            case "PRIORITY_DEFAULT": .priorityDefault
            case "PRIORITY_HIGH": .priorityHigh
            case "PRIORITY_MAX": .priorityMax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .priorityUnspecified: "PRIORITY_UNSPECIFIED"
        case .priorityMin: "PRIORITY_MIN"
        case .priorityLow: "PRIORITY_LOW"
        case .priorityDefault: "PRIORITY_DEFAULT"
        case .priorityHigh: "PRIORITY_HIGH"
        case .priorityMax: "PRIORITY_MAX"
        case .other(let value): value
        }
    }
}

extension Google.FirebaseMessaging.AndroidNotification.Proxy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROXY_UNSPECIFIED": .proxyUnspecified
            case "ALLOW": .allow
            case "DENY": .deny
            case "IF_PRIORITY_LOWERED": .ifPriorityLowered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .proxyUnspecified: "PROXY_UNSPECIFIED"
        case .allow: "ALLOW"
        case .deny: "DENY"
        case .ifPriorityLowered: "IF_PRIORITY_LOWERED"
        case .other(let value): value
        }
    }
}

extension Google.FirebaseMessaging.AndroidNotification.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VISIBILITY_UNSPECIFIED": .visibilityUnspecified
            case "PRIVATE": .`private`
            case "PUBLIC": .`public`
            case "SECRET": .secret
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .visibilityUnspecified: "VISIBILITY_UNSPECIFIED"
        case .`private`: "PRIVATE"
        case .`public`: "PUBLIC"
        case .secret: "SECRET"
        case .other(let value): value
        }
    }
}

extension Google.FirebaseMessaging.AndroidNotification {
    public enum NotificationPriority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case priorityUnspecified
        case priorityMin
        case priorityLow
        case priorityDefault
        case priorityHigh
        case priorityMax
        case other(String)
    }
}

extension Google.FirebaseMessaging.AndroidNotification {
    public enum Proxy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case proxyUnspecified
        case allow
        case deny
        case ifPriorityLowered
        case other(String)
    }
}

extension Google.FirebaseMessaging.AndroidNotification {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case visibilityUnspecified
        case `private`
        case `public`
        case secret
        case other(String)
    }
}
