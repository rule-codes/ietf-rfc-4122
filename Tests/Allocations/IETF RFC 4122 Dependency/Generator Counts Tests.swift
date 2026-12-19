#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Dependency
    import IETF_RFC_4122_Dependency
    import Testing

    extension Allocations {
        @Test
        func `incrementing keeps its counter in a class instance`() {
            Self.record("IETF.RFC.`4122`.UUID.Generator.incrementing", expected: 1) {
                Benchmark.consume(IETF.RFC.`4122`.UUID.Generator.incrementing)
            }
        }
    }
#endif
