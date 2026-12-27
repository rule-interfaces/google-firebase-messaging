#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_Firebase_Messaging
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleFirebaseMessagingContracts.API.Projects.Messages.Send.route", expected: 3) { Benchmark.consume(GoogleFirebaseMessagingContracts.API.Projects.Messages.Send.route) }
            Self.record("GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.List.route", expected: 4) {
                Benchmark.consume(GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.List.route)
            }
            Self.record("GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Create.route", expected: 4) {
                Benchmark.consume(GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Create.route)
            }
            Self.record("GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Get.route", expected: 4) {
                Benchmark.consume(GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Get.route)
            }
            Self.record("GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Update.route", expected: 4) {
                Benchmark.consume(GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Update.route)
            }
            Self.record("GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Delete.route", expected: 4) {
                Benchmark.consume(GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Delete.route)
            }
        }
    }
#endif
