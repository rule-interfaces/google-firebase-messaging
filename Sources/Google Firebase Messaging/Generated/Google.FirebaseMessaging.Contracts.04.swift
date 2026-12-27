public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleFirebaseMessagingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var messages: GoogleFirebaseMessagingContracts.API.Projects.Messages { get }
            var registrations: GoogleFirebaseMessagingContracts.API.Projects.Registrations { get }
        }
    }
}

extension GoogleFirebaseMessagingContracts.API.Projects: HTTP.Interface {}
