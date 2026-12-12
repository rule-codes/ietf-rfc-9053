extension IETF.RFC.`9053`.EC2 {

    public struct PublicKey: Sendable, Hashable {

        public let curve: IETF.RFC.`9053`.Curve

        public let x: [UInt8]

        public let y: Y

        public init(curve: IETF.RFC.`9053`.Curve, x: [UInt8], y: Y) {
            self.curve = curve
            self.x = x
            self.y = y
        }

        public init(_ key: IETF.RFC.`9052`.Key) throws(IETF.RFC.`9053`.Error) {
            guard key.keyType.integer == IETF.RFC.`9053`.KeyType.ec2.rawValue else { throw .keyType(key.keyType) }
            guard let curve = key[Label.curve]?.integer.map(IETF.RFC.`9053`.Curve.init(rawValue:)) else { throw .curve }
            guard key[Label.d] == nil else { throw .privateKey }
            guard let x = key[Label.x]?.bytes, x.count == curve.coordinateLength ?? x.count else {
                throw .coordinate(Label.x)
            }
            let y: Y
            switch key[Label.y] {
            case .bytes(let coordinate)? where coordinate.count == curve.coordinateLength ?? coordinate.count:
                y = .coordinate(coordinate)

            case .bool(let sign)?:
                y = .sign(sign)

            default:
                throw .coordinate(Label.y)
            }
            self.init(curve: curve, x: x, y: y)
        }
    }
}

extension IETF.RFC.`9053`.EC2.PublicKey {

    public func key(algorithm: IETF.RFC.`9053`.Algorithm? = nil) -> IETF.RFC.`9052`.Key {
        var pairs: [IETF.RFC.`8949`.Pair] = []
        pairs.reserveCapacity(algorithm == nil ? 4 : 5)
        pairs.append(.init(key: IETF.RFC.`9052`.Key.Label.keyType, value: IETF.RFC.`9053`.KeyType.ec2.value))
        if let algorithm {
            pairs.append(.init(key: IETF.RFC.`9052`.Key.Label.algorithm, value: algorithm.value))
        }
        pairs.append(.init(key: IETF.RFC.`9053`.EC2.Label.curve, value: curve.value))
        pairs.append(.init(key: IETF.RFC.`9053`.EC2.Label.x, value: .bytes(x)))
        switch y {
        case .coordinate(let coordinate): pairs.append(.init(key: IETF.RFC.`9053`.EC2.Label.y, value: .bytes(coordinate)))
        case .sign(let sign): pairs.append(.init(key: IETF.RFC.`9053`.EC2.Label.y, value: .bool(sign)))
        }
        do throws(IETF.RFC.`9052`.Error) {
            return try IETF.RFC.`9052`.Key(.map(pairs))
        } catch {
            preconditionFailure("an EC2 public key always makes a valid COSE key: \(error)")
        }
    }
}
