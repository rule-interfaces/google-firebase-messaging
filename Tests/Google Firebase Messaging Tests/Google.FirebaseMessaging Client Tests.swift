#if HTTPClient
    import Byte
    import Google_Firebase_Messaging
    import Google_Firebase_Messaging_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Google.FirebaseMessaging Client Tests` {}

    extension `Google.FirebaseMessaging Client Tests` {
        @Test
        func `a message is sent in one request with its method, address, token and body`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"name":"projects/p/messages/1"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let access = try IETF.RFC.`6750`.Bearer(token: "invented")
            let client = try Google.FirebaseMessaging.client(access: access, over: network)

            let sent = try await Google.FirebaseMessaging.Path(Google.FirebaseMessaging.API(over: client)).project("p").messages
                .send(message: .init(topic: "news"))

            #expect(sent.name == "projects/p/messages/1")
            #expect(asked.withLock { $0.count } == 1)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://fcm.googleapis.com/v1/projects/p/messages:send")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"message":{"topic":"news"}}"#)
        }
    }
#endif
