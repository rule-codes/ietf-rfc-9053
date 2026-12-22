extension IETF.RFC.`9053` {

    public enum Error: Swift.Error, Equatable {

        case keyType(IETF.RFC.`8949`.Value)

        case curve

        case coordinate(IETF.RFC.`8949`.Value)

        case privateKey
    }
}

extension IETF.RFC.`9053`.Error: Swift.Hashable {}
