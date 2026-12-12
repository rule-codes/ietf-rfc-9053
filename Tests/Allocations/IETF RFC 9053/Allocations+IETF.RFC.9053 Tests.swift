#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_9053
    import Testing

    extension Allocations {
        // CEILING: IETF.RFC.`8949`.Value is an indirect enum, so each value it makes is one box.
        @Test
        func `IETF.RFC.9053.Algorithm.value makes one CBOR value`() {
            Self.record("IETF.RFC.`9053`.Algorithm.value", expected: 1) {
                Benchmark.consume(IETF.RFC.`9053`.Algorithm.es256.value)
            }
        }

        // CEILING: IETF.RFC.`8949`.Value is an indirect enum, so each value it makes is one box.
        @Test
        func `IETF.RFC.9053.Curve.value makes one CBOR value`() {
            Self.record("IETF.RFC.`9053`.Curve.value", expected: 1) {
                Benchmark.consume(IETF.RFC.`9053`.Curve.p256.value)
            }
        }

        // CEILING: IETF.RFC.`8949`.Value is an indirect enum, so each value it makes is one box.
        @Test
        func `IETF.RFC.9053.KeyType.value makes one CBOR value`() {
            Self.record("IETF.RFC.`9053`.KeyType.value", expected: 1) {
                Benchmark.consume(IETF.RFC.`9053`.KeyType.okp.value)
            }
        }

        // CEILING: The key keeps one array of four pairs, and each of its five CBOR values is one box:
        //   the key type, the curve, x, y and the map that holds them.
        @Test
        func `IETF.RFC.9053.EC2.PublicKey.key(algorithm:) makes the key`() {
            let key = IETF.RFC.`9053`.EC2.PublicKey(curve: .p256, x: [1, 2, 3], y: .coordinate([1, 2, 3]))
            Self.record("IETF.RFC.`9053`.EC2.PublicKey.key(algorithm:)", expected: 6) {
                Benchmark.consume(key.key())
            }
        }
    }
#endif
