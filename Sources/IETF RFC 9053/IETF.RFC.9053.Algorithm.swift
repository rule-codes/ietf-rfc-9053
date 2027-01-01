extension IETF.RFC.`9053` {

    public struct Algorithm: RawRepresentable, Sendable, Hashable {

        public let rawValue: Int64

        public init(rawValue: Int64) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`9053`.Algorithm {

    public static let es256 = Self(rawValue: -7)

    public static let es384 = Self(rawValue: -35)

    public static let es512 = Self(rawValue: -36)

    public static let edDSA = Self(rawValue: -8)

    public static let esp256 = Self(rawValue: -9)

    public static let esp384 = Self(rawValue: -51)

    public static let esp512 = Self(rawValue: -52)

    public static let ed25519 = Self(rawValue: -19)

    public static let ed448 = Self(rawValue: -53)

    public static let hmac256Truncated64 = Self(rawValue: 4)

    public static let hmac256 = Self(rawValue: 5)

    public static let hmac384 = Self(rawValue: 6)

    public static let hmac512 = Self(rawValue: 7)

    public static let a128GCM = Self(rawValue: 1)

    public static let a192GCM = Self(rawValue: 2)

    public static let a256GCM = Self(rawValue: 3)

    public static let chaCha20Poly1305 = Self(rawValue: 24)

    public static let direct = Self(rawValue: -6)

    public init?(_ value: IETF.RFC.`8949`.Value) {
        guard let integer = value.integer else { return nil }
        self.init(rawValue: integer)
    }

    public var value: IETF.RFC.`8949`.Value { IETF.RFC.`8949`.Value(rawValue) }
}

extension Int64 {

    public init(_ algorithm: IETF.RFC.`9053`.Algorithm) {
        self = algorithm.rawValue
    }
}
