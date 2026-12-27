import Byte
import Google_Firebase_Messaging
import JSON
import Testing

@Suite struct `Google.FirebaseMessaging.Values Tests` {
    @Test(arguments: ["3.5s", "-3.5s", "1.000000001s"])
    func `a duration is made, written and read with the package's one import`(text: String) throws {
        let ttl = Coder.Text<Google.ProtocolBuffers.Duration>(text: text)
        #expect(ttl.value != nil)
        let android = Google.FirebaseMessaging.AndroidConfig(ttl: ttl)
        let again = try Google.FirebaseMessaging.AndroidConfig.coder.parse(json: try Google.FirebaseMessaging.AndroidConfig.coder.json(android))
        #expect(again.ttl?.text == text)
        #expect(again.ttl?.value == ttl.value)
    }

    @Test
    func `a message keeps its priority, its data and a priority the description does not name`() throws {
        let message = Google.FirebaseMessaging.Message(
            android: .init(priority: .high),
            data: ["score": "3"],
            token: "registration"
        )
        let again = try Google.FirebaseMessaging.Message.coder.parse(json: try Google.FirebaseMessaging.Message.coder.json(message))
        #expect(again == message)
        let bytes = #"{"android":{"priority":"SOONER"}}"#.utf8.map(Byte.init(bitPattern:))
        #expect(try Google.FirebaseMessaging.Message.coder.parse(bytes.span).android?.priority == .other("SOONER"))
    }
}
