extension IETF.RFC.`9053`.EC2 {

    /// The labels of the EC2 key parameters (Table 19).
    public enum Label {}
}

extension IETF.RFC.`9053`.EC2.Label {

    /// `crv`.
    public static let curve: IETF.RFC.`8949`.Value = -1

    /// `x`.
    public static let x: IETF.RFC.`8949`.Value = -2

    /// `y`, or the sign bit of y.
    public static let y: IETF.RFC.`8949`.Value = -3

    /// `d`: the private key.
    public static let d: IETF.RFC.`8949`.Value = -4
}
