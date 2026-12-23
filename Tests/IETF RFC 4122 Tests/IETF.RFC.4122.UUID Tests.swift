import IETF_RFC_4122
import Testing

@Suite
struct `IETF.RFC.4122.UUID Tests` {
    @Test
    func `IETF.RFC.9562.UUID is IETF.RFC.4122.UUID`() throws {
        let rfc9562uuid: IETF.RFC.`9562`.UUID = try IETF.RFC.`9562`.UUID("550e8400-e29b-41d4-a716-446655440000")
        let rfc4122uuid: IETF.RFC.`4122`.UUID = rfc9562uuid
        #expect(rfc4122uuid == rfc9562uuid)
    }
}
