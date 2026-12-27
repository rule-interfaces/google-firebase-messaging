public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleFirebaseMessagingContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Registrations: Registrations.Interface, Sendable {
        public protocol Interface {
            var topicSubscriptions: GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions { get }
        }
    }
}

extension GoogleFirebaseMessagingContracts.API.Projects.Registrations: HTTP.Interface {}
