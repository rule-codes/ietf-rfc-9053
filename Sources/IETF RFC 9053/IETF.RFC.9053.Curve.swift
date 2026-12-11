extension IETF.RFC.`9053` {

    public struct Curve: RawRepresentable, Sendable, Hashable {

        public let rawValue: Int64

        public init(rawValue: Int64) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`9053`.Curve {

    public static let p256 = Self(rawValue: 1)

    public static let p384 = Self(rawValue: 2)

    public static let p521 = Self(rawValue: 3)

    public static let x25519 = Self(rawValue: 4)

    public static let x448 = Self(rawValue: 5)

    public static let ed25519 = Self(rawValue: 6)

    public static let ed448 = Self(rawValue: 7)

    public var coordinateLength: Int? {
        switch self {
        case .p256: 32
        case .p384: 48
        case .p521: 66
        default: nil
        }
    }
}

extension IETF.RFC.`9053`.Curve {

    public var value: IETF.RFC.`8949`.Value { IETF.RFC.`8949`.Value(rawValue) }
}
