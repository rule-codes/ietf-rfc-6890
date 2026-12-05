public import Cardinal
public import IETF_RFC_791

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

        /// The last address of the block.
        public let last: IETF.RFC.`791`.IPv4.Address

        public init(
            address: IETF.RFC.`791`.IPv4.Address,
            length: Cardinal,
            name: String,
            reference: String,
            attributes: IETF.RFC.`6890`.Attributes
        ) {
            guard let length = Int(exactly: length) else {
                preconditionFailure("An IPv4 prefix length is 0 to 32")
            }
            precondition((0...32).contains(length), "An IPv4 prefix length is 0 to 32")
            self.address = IETF.RFC.`791`.IPv4.Address(
                rawValue: address.rawValue & Self.mask(length)
            )
            self.last = IETF.RFC.`791`.IPv4.Address(
                rawValue: address.rawValue | ~Self.mask(length)
            )
            self.length = length
            self.name = name
            self.reference = reference
            self.attributes = attributes
        }
    }
}

extension IETF.RFC.`6890`.IPv4.Block {

    @_disfavoredOverload
    @available(
        *,
        deprecated,
        message: "rewrite: Block.init(address: $0, length: Cardinal(UInt(clamping: $1)), name: $2, reference: $3, attributes: $4)"
    )
    public init(
        address: IETF.RFC.`791`.IPv4.Address,
        length: some BinaryInteger,
        name: String,
        reference: String,
        attributes: IETF.RFC.`6890`.Attributes
    ) {
        precondition(length >= 0, "An IPv4 prefix length is 0 to 32")
        self.init(
            address: address,
            length: Cardinal(UInt(clamping: length)),
            name: name,
            reference: reference,
            attributes: attributes
        )
    }
}

extension IETF.RFC.`6890`.IPv4.Block {

    static func mask(_ length: Int) -> UInt32 {
        length == 0 ? 0 : UInt32.max << UInt32(32 - length)
    }

    /// Whether the address is inside the block.
    public func contains(_ address: IETF.RFC.`791`.IPv4.Address) -> Bool {
        (self.address...last).contains(address)
    }
}

extension IETF.RFC.`6890`.IPv4.Block: CustomStringConvertible {

    public var description: String { "\(address)/\(length)" }
}
