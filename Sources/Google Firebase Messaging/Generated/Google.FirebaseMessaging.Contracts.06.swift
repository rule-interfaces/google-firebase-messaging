public import Google_FirebaseMessaging_Types

extension Google.FirebaseMessaging {
    public struct Path: Sendable {
        package let contract: GoogleFirebaseMessagingContracts.API

        public init(_ api: GoogleFirebaseMessagingContracts.API) { contract = api }
    }
}
