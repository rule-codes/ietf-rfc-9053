extension IETF.RFC.`9053`.EC2.PublicKey {

    /// The second coordinate of a point, or only its sign when the point is compressed (section 7.1.1).
    public enum Y: Sendable, Hashable {
        /// The y coordinate, with its leading zero bytes.
        case coordinate([UInt8])
        /// The sign bit of y, as SEC 1 computes it for a compressed point.
        case sign(Bool)
    }
}
