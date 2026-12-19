public import Dependency
import IETF_RFC_4122

extension IETF.RFC.`4122`.UUID.Generator: Dependency.Key {

    public static var liveValue: Self {
        Self {
            unsafe IETF.RFC.`4122`.UUID.v4(fillRandom: { buffer in
                var generator = SystemRandomNumberGenerator()
                for index in (0..<16) {
                    unsafe buffer[index] = generator.next()
                }
            })
        }
    }

    public static var testValue: Self {
        sequences.generator(for: __DependencyContext.root)
    }

    private static let sequences = Sequences()
}
