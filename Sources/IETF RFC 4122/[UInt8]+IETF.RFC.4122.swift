extension Array where Element == UInt8 {

    public init(_ uuid: IETF.RFC.`4122`.UUID) {
        self = uuid.byteArray
    }
}

extension IETF.RFC.`4122`.UUID {

    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the declaration is a raw-pointer accessor by name and purpose
    public func withUnsafeBytes<R, E: Swift::Error>(
        _ body: (UnsafeRawBufferPointer) throws(E) -> R
    ) throws(E) -> R {
        try Swift::withUnsafeBytes(of: bytes, body)
    }

    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the declaration is a raw-pointer accessor by name and purpose
    public mutating func withUnsafeMutableBytes<R, E: Swift::Error>(
        _ body: (UnsafeMutableRawBufferPointer) throws(E) -> R
    ) throws(E) -> R {
        try Swift::withUnsafeMutableBytes(of: &bytes, body)
    }
}
