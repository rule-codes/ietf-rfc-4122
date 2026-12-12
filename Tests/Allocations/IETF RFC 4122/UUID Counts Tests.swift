#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_4122
    import Testing

    extension Allocations {
        static let uuid = IETF.RFC.`4122`.UUID(
            bytes: (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16)
        )

        @Test
        func `Array.init(_:) builds the byte array it returns`() {
            Self.record("Array.init(_:)", expected: 1) {
                Benchmark.consume([UInt8](Self.uuid))
            }
        }

        @Test
        func `String.init(_:) builds the 36-byte string it returns`() {
            Self.record("String.init(_:)", expected: 1) {
                Benchmark.consume(String(Self.uuid))
            }
        }
    }
#endif
