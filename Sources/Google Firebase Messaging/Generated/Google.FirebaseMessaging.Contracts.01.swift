import Coder_Macros
public import Form
public import Form_Macros
public import Google_FirebaseMessaging_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleFirebaseMessagingContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func send(
                projectId: String,
                _ query: GoogleFirebaseMessagingContracts.API.Projects.Messages.Request.SendQuery,
                _ request: GoogleFirebaseMessagingContracts.API.Projects.Messages.Request.Send
            ) async throws(Google.FirebaseMessaging.Failure) -> Google.FirebaseMessaging.Message
        }
    }
}

extension GoogleFirebaseMessagingContracts.API.Projects.Messages: HTTP.Interface {}

extension GoogleFirebaseMessagingContracts.API.Projects.Messages.Send: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "messages:send"
        HTTP.Query.form(GoogleFirebaseMessagingContracts.API.Projects.Messages.Request.SendQuery.self)
        HTTP.Body.json(GoogleFirebaseMessagingContracts.API.Projects.Messages.Request.Send.self)
    }
}

extension GoogleFirebaseMessagingContracts.API.Projects.Messages {
    public enum Request {}
}

extension GoogleFirebaseMessagingContracts.API.Projects.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SendQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirebaseMessagingContracts.API.Projects.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Send: Hashable, Sendable, JSON.Coded {
        public var message: Google.FirebaseMessaging.Message
        @Named("validateOnly")
        public var validateOnly: Bool?

        @inline(never)
        public init(message: Google.FirebaseMessaging.Message, validateOnly: Bool? = nil) {
            self.message = message
            self.validateOnly = validateOnly
        }
    }
}
