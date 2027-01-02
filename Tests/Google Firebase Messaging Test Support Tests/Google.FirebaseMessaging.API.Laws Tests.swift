import Google_Firebase_Messaging
import Google_Firebase_Messaging_Test_Support
import Testing

@Suite struct `Google.FirebaseMessaging.API.Laws Tests` {}

extension `Google.FirebaseMessaging.API.Laws Tests` {
    static let calls: [(call: Google.FirebaseMessaging.API.Call, method: HTTP.Method, target: String)] = [
        (.projects(.messages(.send(.init(projectId: "p", .init(), .init(message: .init(topic: "news")))))), .post, "/v1/projects/p/messages:send"),
        (
            .projects(.registrations(.topicSubscriptions(.list(.init(projectId: "p", registrationId: "r", .init(pageSize: 2)))))),
            .get,
            "/v1/projects/p/registrations/r/topicSubscriptions?pageSize=2"
        ),
        (
            .projects(.registrations(.topicSubscriptions(.get(.init(projectId: "p", registrationId: "r", topicSubscriptionId: "t", .init()))))),
            .get,
            "/v1/projects/p/registrations/r/topicSubscriptions/t"
        ),
    ]

    @Test(arguments: calls)
    func `a call type is named, sent to its address and read back through the public import`(
        call: Google.FirebaseMessaging.API.Call,
        method: HTTP.Method,
        target: String
    ) throws {
        let request = try Google.FirebaseMessaging.API.router.request(for: call)
        #expect(request.method == method)
        #expect(request.target.reference == target)
        #expect(try Google.FirebaseMessaging.API.Laws.reads(call))
    }
}

extension `Google.FirebaseMessaging.API.Laws Tests` {
    @Test
    func `a call of each nested interface is read back by its own router`() throws {
        #expect(try Google.FirebaseMessaging.API.Projects.Laws.reads(.messages(.send(.init(projectId: "p", .init(), .init(message: .init(topic: "news")))))))
        #expect(try Google.FirebaseMessaging.API.Projects.Messages.Laws.reads(.send(.init(projectId: "p", .init(), .init(message: .init(topic: "news"))))))
        #expect(try Google.FirebaseMessaging.API.Projects.Registrations.Laws.reads(.topicSubscriptions(.list(.init(projectId: "p", registrationId: "r", .init())))))
        #expect(try Google.FirebaseMessaging.API.Projects.Registrations.TopicSubscriptions.Laws.reads(.list(.init(projectId: "p", registrationId: "r", .init()))))
    }
}
