public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.FirebaseMessaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopicSubscription: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        @Named("topicName")
        public var topicName: String?

        public init(createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, name: String? = nil, topicName: String? = nil) {
            self.createTime = createTime
            self.name = name
            self.topicName = topicName
        }
    }
}
