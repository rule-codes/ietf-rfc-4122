#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Dependency
    import IETF_RFC_4122_Dependency
    import Testing

    extension Allocations {
        // CEILING: The generator holds a closure, and the closure keeps the 16 bytes of the UUID in a context of its own.
        @Test
        func `constant keeps its UUID in the closure`() {
            Self.record("IETF.RFC.`4122`.UUID.Generator.constant(_:)", expected: 1) {
                Benchmark.consume(IETF.RFC.`4122`.UUID.Generator.constant(IETF.RFC.`4122`.UUID.Generator.sequential(7)))
            }
        }

        @Test
        func `incrementing keeps its counter in a class instance`() {
            Self.record("IETF.RFC.`4122`.UUID.Generator.incrementing", expected: 1) {
                Benchmark.consume(IETF.RFC.`4122`.UUID.Generator.incrementing)
            }
        }
    }
#endif
