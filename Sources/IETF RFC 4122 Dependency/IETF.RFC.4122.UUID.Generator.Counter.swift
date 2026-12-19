internal import Dependency
internal import Synchronization

extension IETF.RFC.`4122`.UUID.Generator {

    internal final class Counter: Sendable {

        private let value = Atomic<UInt64>(0)
    }
}

extension IETF.RFC.`4122`.UUID.Generator.Counter {

    internal func next() -> UInt64 {
        value.wrappingAdd(1, ordering: .relaxed).oldValue
    }
}
