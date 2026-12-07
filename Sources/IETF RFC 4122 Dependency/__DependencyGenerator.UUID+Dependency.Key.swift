public import Dependency
import IETF_RFC_4122

extension __DependencyGenerator.UUID: Dependency.Key {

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

    /// An incrementing generator starting at zero, one per dependency root.
    ///
    /// Each `.dependencies` test root starts its own sequence; reads outside
    /// any such root share the default root's sequence.
    public static var testValue: Self {
        sequences.generator(for: __DependencyContext.root)
    }

    private static let sequences = Sequences()
}
