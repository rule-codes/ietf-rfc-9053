extension IETF.RFC.`9053` {

    public struct KeyType: RawRepresentable, Sendable, Hashable {

        public let rawValue: Int64

        public init(rawValue: Int64) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`9053`.KeyType {

    public static let okp = Self(rawValue: 1)

    public static let ec2 = Self(rawValue: 2)

    public static let symmetric = Self(rawValue: 4)
}

extension IETF.RFC.`9053`.KeyType {

    public var value: IETF.RFC.`8949`.Value { IETF.RFC.`8949`.Value(rawValue) }
}
