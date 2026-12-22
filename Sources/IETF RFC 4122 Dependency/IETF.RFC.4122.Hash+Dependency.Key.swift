#if canImport(CryptoKit)
    public import Dependency
    public import IETF_RFC_4122
    internal import CryptoKit

    extension IETF.RFC.`4122`.Hash: Dependency.Key {
        public typealias Value = IETF.RFC.`4122`.Hash

        public static var liveValue: IETF.RFC.`4122`.Hash {
            IETF.RFC.`4122`.Hash(
                md5: { data in
                    var hasher = Insecure.MD5()
                    data.withUnsafeBufferPointer {
                        unsafe hasher.update(bufferPointer: UnsafeRawBufferPointer($0))
                    }
                    return Array(hasher.finalize())
                },
                sha1: { data in
                    var hasher = Insecure.SHA1()
                    data.withUnsafeBufferPointer {
                        unsafe hasher.update(bufferPointer: UnsafeRawBufferPointer($0))
                    }
                    return Array(hasher.finalize())
                }
            )
        }

        public static var testValue: IETF.RFC.`4122`.Hash {
            IETF.RFC.`4122`.Hash(
                md5: { data in
                    var result = [UInt8](repeating: 0, count: 16)
                    for element in (0..<min(data.count, 16)) { result[element] = data[element] }
                    return result
                },
                sha1: { data in
                    var result = [UInt8](repeating: 0, count: 20)
                    for element in (0..<min(data.count, 20)) { result[element] = data[element] }
                    return result
                }
            )
        }
    }
#endif
