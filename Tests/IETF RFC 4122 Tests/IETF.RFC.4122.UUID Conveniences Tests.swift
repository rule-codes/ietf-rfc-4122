import Testing

@testable import IETF_RFC_4122

@Suite
struct `IETF.RFC.4122.UUID Conveniences Tests` {

    let hash = IETF.RFC.`4122`.Hash(
        md5: { _ in (0..<16).map { UInt8($0) } },
        sha1: { _ in (0..<20).map { UInt8($0) } }
    )

    @Test
    func `v3 takes its bytes from the given MD5 and sets version 3`() {
        let uuid = IETF.RFC.`4122`.UUID.v3(namespace: .dns, name: "x", using: hash)
        #expect(uuid.description == "00010203-0405-3607-8809-0a0b0c0d0e0f")
    }

    @Test
    func `v5 takes its bytes from the given SHA-1 and sets version 5`() {
        let uuid = IETF.RFC.`4122`.UUID.v5(namespace: .dns, name: "x", using: hash)
        #expect(uuid.description == "00010203-0405-5607-8809-0a0b0c0d0e0f")
    }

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
    func `Setting a byte changes that byte alone`() throws {
        var uuid = try IETF.RFC.`4122`.UUID("00000000-0000-0000-0000-000000000000")
        uuid[3 as Ordinal] = 0xab
        #expect(uuid.description == "000000ab-0000-0000-0000-000000000000")
    }

    @Test
    func `Converts to a string and to bytes`() throws {
        let uuid = try IETF.RFC.`4122`.UUID("550e8400-e29b-41d4-a716-446655440000")
        #expect(String(uuid) == "550e8400-e29b-41d4-a716-446655440000")
        #expect([UInt8](uuid) == uuid.byteArray)
    }

    @Test
    func `Gives its bytes to a buffer and takes changes back`() throws {
        var uuid = try IETF.RFC.`4122`.UUID("550e8400-e29b-41d4-a716-446655440000")
        let first = unsafe uuid.withUnsafeBytes { buffer in unsafe buffer[0] }
        #expect(first == 0x55)
        unsafe uuid.withUnsafeMutableBytes { buffer in unsafe buffer[0] = 0x66 }
        #expect(uuid[0 as Ordinal] == 0x66)
    }
}
