public import IETF_RFC_791

extension IETF.RFC.`6890`.IPv4 {

    @frozen public struct Block: Hashable, Sendable {

        public let address: IETF.RFC.`791`.IPv4.Address

        public let length: Int

        public let name: String

        public let reference: String

        public let attributes: IETF.RFC.`6890`.Attributes

        public let last: IETF.RFC.`791`.IPv4.Address

        init(
            address: IETF.RFC.`791`.IPv4.Address,
            length: Int,
            name: String,
            reference: String,
            attributes: IETF.RFC.`6890`.Attributes
        ) {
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

    static func mask(_ length: Int) -> UInt32 {
        length == 0 ? 0 : UInt32.max << UInt32(32 - length)
    }

    public func contains(_ address: IETF.RFC.`791`.IPv4.Address) -> Bool {
        (self.address...last).contains(address)
    }
}

extension IETF.RFC.`6890`.IPv4.Block: CustomStringConvertible {

    public var description: String { "\(address)/\(length)" }
}
