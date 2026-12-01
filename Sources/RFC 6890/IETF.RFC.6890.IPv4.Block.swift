public import RFC_791

extension IETF.RFC.`6890`.IPv4 {

    /// One entry of the IPv4 Special-Purpose Address Registry.
    public struct Block: Hashable, Sendable {

        /// The first address of the block.
        public let address: IETF.RFC.`791`.IPv4.Address

        /// The prefix length, 0 to 32.
        public let length: Int

        /// The name the registry gives the block.
        public let name: String

        /// The documents the registry cites for the block.
        public let reference: String

        public let attributes: IETF.RFC.`6890`.Attributes

        public init(
            address: IETF.RFC.`791`.IPv4.Address,
            length: Int,
            name: String,
            reference: String,
            attributes: IETF.RFC.`6890`.Attributes
        ) {
            precondition((0...32).contains(length), "An IPv4 prefix length is 0 to 32")
            self.address = IETF.RFC.`791`.IPv4.Address(
                rawValue: address.rawValue & Self.mask(length)
            )
            self.length = length
            self.name = name
            self.reference = reference
            self.attributes = attributes
        }
    }
}

extension IETF.RFC.`6890`.IPv4.Block {

    static func mask(_ length: Int) -> UInt32 {
        length == 0 ? 0 : UInt32.max << UInt32(32 - length)
    }

    /// Whether the address is inside the block.
    public func contains(_ address: IETF.RFC.`791`.IPv4.Address) -> Bool {
        address.rawValue & Self.mask(length) == self.address.rawValue
    }

    /// The last address of the block.
    public var last: IETF.RFC.`791`.IPv4.Address {
        IETF.RFC.`791`.IPv4.Address(rawValue: address.rawValue | ~Self.mask(length))
    }
}

extension IETF.RFC.`6890`.IPv4.Block: CustomStringConvertible {

    public var description: String { "\(address)/\(length)" }
}
