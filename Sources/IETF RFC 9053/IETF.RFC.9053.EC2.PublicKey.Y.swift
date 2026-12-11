extension IETF.RFC.`9053`.EC2.PublicKey {

    public enum Y: Sendable, Hashable {
        case coordinate([UInt8])
        case sign(Bool)
    }
}
