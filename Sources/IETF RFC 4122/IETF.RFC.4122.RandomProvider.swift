extension IETF.RFC.`4122` {

    public protocol RandomProvider: Sendable {

        associatedtype RandomError: Swift::Error

        @unsafe
        func fill(_ buffer: UnsafeMutableRawBufferPointer) throws(RandomError)
    }
}
