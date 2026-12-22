public import Dependency
public import IETF_RFC_4122

extension IETF.RFC.`4122`.Random: Dependency.Key {
    public typealias Value = IETF.RFC.`4122`.Random

    public static var liveValue: IETF.RFC.`4122`.Random {
        unsafe IETF.RFC.`4122`.Random { _ throws(Error) in
            throw .unbound
        }
    }

    public static var testValue: IETF.RFC.`4122`.Random {
        unsafe IETF.RFC.`4122`.Random { buffer in
            for i in buffer.indices {
                unsafe buffer[i] = UInt8(truncatingIfNeeded: i)
            }
        }
    }
}
