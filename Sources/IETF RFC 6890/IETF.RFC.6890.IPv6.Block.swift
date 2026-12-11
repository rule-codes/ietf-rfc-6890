public import Cardinal
public import IETF_RFC_4291

extension IETF.RFC.`6890`.IPv6 {

    @frozen public struct Block: Hashable, Sendable {

        public let address: IETF.RFC.`4291`.IPv6.Address

        public let length: Int

        public let name: String

        public let reference: String

        public let attributes: IETF.RFC.`6890`.Attributes

        public init(
            address: IETF.RFC.`4291`.IPv6.Address,
            length: Cardinal,
            name: String,
            reference: String,
            attributes: IETF.RFC.`6890`.Attributes
        ) {
            guard let length = Int(exactly: length) else {
                preconditionFailure("An IPv6 prefix length is 0 to 128")
            }
            precondition((0...128).contains(length), "An IPv6 prefix length is 0 to 128")
            self.address = Self.address(Self.value(address) & Self.mask(length))
            self.length = length
            self.name = name
            self.reference = reference
            self.attributes = attributes
        }
    }
}

extension IETF.RFC.`6890`.IPv6.Block {

    @_disfavoredOverload
    @available(
        *,
        deprecated,
        message: "rewrite: Block.init(address: $0, length: Cardinal(UInt(clamping: $1)), name: $2, reference: $3, attributes: $4)"
    )
    public init(
        address: IETF.RFC.`4291`.IPv6.Address,
        length: some BinaryInteger,
        name: String,
        reference: String,
        attributes: IETF.RFC.`6890`.Attributes
    ) {
        precondition(length >= 0, "An IPv6 prefix length is 0 to 128")
        self.init(
            address: address,
            length: Cardinal(UInt(clamping: length)),
            name: name,
            reference: reference,
            attributes: attributes
        )
    }
}

extension IETF.RFC.`6890`.IPv6.Block {

    static func mask(_ length: Int) -> UInt128 {
        length == 0 ? 0 : UInt128.max << UInt128(128 - length)
    }

    static func value(_ address: IETF.RFC.`4291`.IPv6.Address) -> UInt128 {
        let s = address.segments
        var value: UInt128 = 0
        for segment in [s.0, s.1, s.2, s.3, s.4, s.5, s.6, s.7] {
            value = value << 16 | UInt128(segment)
        }
        return value
    }

    static func address(_ value: UInt128) -> IETF.RFC.`4291`.IPv6.Address {
        func segment(_ index: Int) -> UInt16 {
            UInt16(truncatingIfNeeded: value >> UInt128(16 * (7 - index)))
        }
        return IETF.RFC.`4291`.IPv6.Address(
            segment(0),
            segment(1),
            segment(2),
            segment(3),
            segment(4),
            segment(5),
            segment(6),
            segment(7)
        )
    }

    public func contains(_ address: IETF.RFC.`4291`.IPv6.Address) -> Bool {
        Self.value(address) & Self.mask(length) == Self.value(self.address)
    }

    public var last: IETF.RFC.`4291`.IPv6.Address {
        Self.address(Self.value(address) | ~Self.mask(length))
    }
}
