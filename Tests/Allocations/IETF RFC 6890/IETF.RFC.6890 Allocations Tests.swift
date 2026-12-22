#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_4291
    import IETF_RFC_6890
    import IETF_RFC_791
    import Testing

    extension Allocations {
        static let v4 = IETF.RFC.`791`.IPv4.Address(rawValue: 0x7F00_0001)
        static let v6 = IETF.RFC.`4291`.IPv6.Address(0x2001, 0x0db8, 0, 0, 0, 0, 0, 1)
        static let v4Block = IETF.RFC.`6890`.IPv4.registry[0]
        static let v6Block = IETF.RFC.`6890`.IPv6.registry[0]

        @Test
        func `IPv4 blocks`() {
            Self.record("IETF.RFC.`6890`.IPv4.Block.contains(_:)", expected: 0) {
                Benchmark.consume(Self.v4Block.contains(Self.v4))
            }
            Self.record("IETF.RFC.`6890`.IPv4.Block.description", expected: 1) {
                Benchmark.consume(Self.v4Block.description)
            }
            Self.record("IETF.RFC.`6890`.IPv4.block(containing:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`6890`.IPv4.block(containing: Self.v4))
            }
            Self.record("IETF.RFC.`6890`.IPv4.isGloballyReachable(_:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`6890`.IPv4.isGloballyReachable(Self.v4))
            }
        }

        @Test
        func `IPv6 blocks`() {
            Self.record("IETF.RFC.`6890`.IPv6.Block.contains(_:)", expected: 0) {
                Benchmark.consume(Self.v6Block.contains(Self.v6))
            }
            Self.record("IETF.RFC.`6890`.IPv6.Block.last", expected: 0) {
                Benchmark.consume(Self.v6Block.last)
            }
            Self.record("IETF.RFC.`6890`.IPv6.block(containing:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`6890`.IPv6.block(containing: Self.v6))
            }
            Self.record("IETF.RFC.`6890`.IPv6.isGloballyReachable(_:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`6890`.IPv6.isGloballyReachable(Self.v6))
            }
        }
    }
#endif
