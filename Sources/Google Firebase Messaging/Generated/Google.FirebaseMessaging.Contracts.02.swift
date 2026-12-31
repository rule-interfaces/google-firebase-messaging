public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_FirebaseMessaging_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleFirebaseMessagingContracts.API.Projects.Registrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TopicSubscriptions: TopicSubscriptions.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                registrationId: String,
                _ query: GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.ListQuery
            ) async throws(Google.FirebaseMessaging.Failure) -> Google.FirebaseMessaging.ListTopicSubscriptionsResponse
            func create(
                projectId: String,
                registrationId: String,
                _ query: GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.CreateQuery,
                _ request: GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.Create
            ) async throws(Google.FirebaseMessaging.Failure) -> Google.FirebaseMessaging.TopicSubscription
            func get(
                projectId: String,
                registrationId: String,
                topicSubscriptionId: String,
                _ query: GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.GetQuery
            ) async throws(Google.FirebaseMessaging.Failure) -> Google.FirebaseMessaging.TopicSubscription
            func update(
                projectId: String,
                registrationId: String,
                topicSubscriptionId: String,
                _ query: GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.UpdateQuery,
                _ request: GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.Update
            ) async throws(Google.FirebaseMessaging.Failure) -> Google.FirebaseMessaging.TopicSubscription
            func delete(
                projectId: String,
                registrationId: String,
                topicSubscriptionId: String,
                _ query: GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.DeleteQuery
            ) async throws(Google.FirebaseMessaging.Failure)
        }
    }
}

extension GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions: HTTP.Interface {}

extension GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "registrations"
        \.registrationId
        "topicSubscriptions"
        HTTP.Query.form(GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.ListQuery.self)
    }
}

extension GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "registrations"
        \.registrationId
        "topicSubscriptions"
        HTTP.Query.form(GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.CreateQuery.self)
        HTTP.Body.json(GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.Create.self)
    }
}

extension GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "registrations"
        \.registrationId
        "topicSubscriptions"
        \.topicSubscriptionId
        HTTP.Query.form(GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.GetQuery.self)
    }
}

extension GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "registrations"
        \.registrationId
        "topicSubscriptions"
        \.topicSubscriptionId
        HTTP.Query.form(GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.Update.self)
    }
}

extension GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "registrations"
        \.registrationId
        "topicSubscriptions"
        \.topicSubscriptionId
        HTTP.Query.form(GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.DeleteQuery.self)
    }
}

extension GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions {
    public enum Request {}
}

extension GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("topicName")
        public var topicName: String?
        public var fields: String?

        public init(topicName: String? = nil, fields: String? = nil) {
            self.topicName = topicName
            self.fields = fields
        }
    }
}

extension GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("allowMissing")
        public var allowMissing: Bool?
        public var fields: String?

        public init(allowMissing: Bool? = nil, fields: String? = nil) {
            self.allowMissing = allowMissing
            self.fields = fields
        }
    }
}

extension GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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

extension GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("allowMissing")
        public var allowMissing: Bool?

        public init(allowMissing: Bool? = nil) {
            self.allowMissing = allowMissing
        }
    }
}
