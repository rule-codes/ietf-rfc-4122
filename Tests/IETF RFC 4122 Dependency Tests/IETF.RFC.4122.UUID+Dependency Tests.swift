import IETF_RFC_4122_Dependency
import Testing

@Suite
struct `IETF.RFC.4122.UUID+Dependency Tests` {

    @Test
    func `v4 without a bound random source is refused`() {
        #expect(throws: IETF.RFC.`4122`.Random.Error.unbound) { try IETF.RFC.`4122`.UUID.v4() }
    }

    @Test
    func `v4 with the test source takes its bytes in order and sets version 4`() throws {
        let uuid = try IETF.RFC.`4122`.UUID.v4(using: IETF.RFC.`4122`.Random.testValue)
        #expect(uuid.description == "00010203-0405-4607-8809-0a0b0c0d0e0f")
    }

    @Test
    func `v4 with the unbound live random throws instead of trapping`() {
        #expect(throws: IETF.RFC.`4122`.Random.Error.unbound) {
            try IETF.RFC.`4122`.UUID.v4(using: IETF.RFC.`4122`.Random.liveValue)
        }
    }
}
