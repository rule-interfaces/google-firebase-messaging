public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleFirebaseMessagingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var projects: GoogleFirebaseMessagingContracts.API.Projects { get }
        }
    }
}

extension GoogleFirebaseMessagingContracts.API: HTTP.Interface {}
