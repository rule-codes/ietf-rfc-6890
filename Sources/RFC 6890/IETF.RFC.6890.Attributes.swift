extension IETF.RFC.`6890` {

    /// The attributes RFC 6890 §2.2.2 gives each special-purpose block.
    public struct Attributes: Hashable, Sendable {

        /// The address can be a source address.
        public let source: Bool

        /// The address can be a destination address.
        public let destination: Bool

        /// A router can forward a packet with the address.
        public let forwardable: Bool

        /// The address is globally reachable, as RFC 8190 defines it.
        ///
        /// `nil` when the registry gives "N/A": the answer depends on an
        /// address the block embeds (Teredo, 6to4).
        public let globallyReachable: Bool?

        /// A protocol, not a routing decision, reserves the address.
        public let reservedByProtocol: Bool

        public init(
            source: Bool,
            destination: Bool,
            forwardable: Bool,
            globallyReachable: Bool?,
            reservedByProtocol: Bool
        ) {
            self.source = source
            self.destination = destination
            self.forwardable = forwardable
            self.globallyReachable = globallyReachable
            self.reservedByProtocol = reservedByProtocol
        }
    }
}
