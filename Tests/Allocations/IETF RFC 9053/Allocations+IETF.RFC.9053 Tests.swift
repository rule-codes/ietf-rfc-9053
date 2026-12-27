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

        // CEILING: The map keeps one array of four pairs, and each of its five CBOR values is one box:
        //   the key type, the curve, x, y and the map that holds them.
        @Test
        func `IETF.RFC.9053.EC2.PublicKey.value(algorithm:) makes the CBOR map`() {
            let key = IETF.RFC.`9053`.EC2.PublicKey(curve: .p256, x: [1, 2, 3], y: .coordinate([1, 2, 3]))
            Self.record("IETF.RFC.`9053`.EC2.PublicKey.value(algorithm:)", expected: 6) {
                Benchmark.consume(key.value())
            }
        }

        // CEILING: Reading the integer out of a CBOR value makes no allocation.
        @Test
        func `IETF.RFC.9053.Algorithm.init(_:) reads the integer`() {
            let value = IETF.RFC.`9053`.Algorithm.es256.value
            Self.record("IETF.RFC.`9053`.Algorithm.init(_:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`9053`.Algorithm(value))
            }
        }

        // CEILING: Reading the key out of a COSE key makes no allocation.
        @Test
        func `IETF.RFC.9053.EC2.PublicKey.init(_:) reads the key`() throws {
            let coordinate = [UInt8](repeating: 1, count: 32)
            let key = try IETF.RFC.`9052`.Key(IETF.RFC.`9053`.EC2.PublicKey(curve: .p256, x: coordinate, y: .coordinate(coordinate)).value())
            Self.record("IETF.RFC.`9053`.EC2.PublicKey.init(_:)", expected: 0) {
                do throws(IETF.RFC.`9053`.Error) {
                    Benchmark.consume(try IETF.RFC.`9053`.EC2.PublicKey(key))
                } catch {
                    Benchmark.consume(error)
                }
            }
        }
    }
#endif
