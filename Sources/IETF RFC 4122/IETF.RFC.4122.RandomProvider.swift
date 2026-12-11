extension IETF.RFC.`4122` {

    public protocol RandomProvider: Sendable {

        associatedtype RandomError: Swift::Error

        // swift-linter:disable:next unsafe pointer in public signature
        // REASON: the requirement fills caller-owned raw memory; a MutableRawSpan form would break every conforming type
        func fill(_ buffer: UnsafeMutableRawBufferPointer) throws(RandomError)
    }
}
