extension IETF.RFC.`4122` {

    public struct Hash: Sendable {
        @usableFromInline
        let _md5: @Sendable ([UInt8]) -> [UInt8]

        @usableFromInline
        let _sha1: @Sendable ([UInt8]) -> [UInt8]

        @inlinable
        public init(
            md5: @escaping @Sendable ([UInt8]) -> [UInt8],
            sha1: @escaping @Sendable ([UInt8]) -> [UInt8]
        ) {
            self._md5 = md5
            self._sha1 = sha1
        }
    }
}

extension IETF.RFC.`4122`.Hash: IETF.RFC.`4122`.HashProvider {
    @inlinable
    public func md5(_ data: [UInt8]) -> [UInt8] { _md5(data) }

    @inlinable
    public func sha1(_ data: [UInt8]) -> [UInt8] { _sha1(data) }
}
