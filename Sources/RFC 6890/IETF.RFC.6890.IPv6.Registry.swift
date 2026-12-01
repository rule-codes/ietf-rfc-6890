public import RFC_4291

extension IETF.RFC.`6890`.IPv6 {

    /// The registry, in the order IANA lists it.
    ///
    /// It matches the IANA registry as of ``IETF/RFC/6890/registryDate``.
    /// The registry's footnotes are kept: `2001::/23` has every attribute
    /// false, and more specific blocks inside it override it. Teredo
    /// (`2001::/32`) and 6to4 (`2002::/16`) have no globally reachable
    /// value. The terminated `2001:10::/28` entry is left out.
    public static let registry: [Block] = [
        // ::1/128
        block(
            (0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0001),
            128,
            "Loopback Address",
            "RFC 4291",
            source: false,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: true
        ),
        // ::/128
        block(
            (0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            128,
            "Unspecified Address",
            "RFC 4291",
            source: true,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: true
        ),
        // ::ffff:0:0/96
        block(
            (0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0xFFFF, 0x0000, 0x0000),
            96,
            "IPv4-mapped Address",
            "RFC 4291",
            source: false,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: true
        ),
        // 64:ff9b::/96
        block(
            (0x0064, 0xFF9B, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            96,
            "IPv4-IPv6 Translat.",
            "RFC 6052",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: true,
            reservedByProtocol: false
        ),
        // 64:ff9b:1::/48
        block(
            (0x0064, 0xFF9B, 0x0001, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            48,
            "IPv4-IPv6 Translat.",
            "RFC 8215",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 100::/64
        block(
            (0x0100, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            64,
            "Discard-Only Address Block",
            "RFC 6666",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 100:0:0:1::/64
        block(
            (0x0100, 0x0000, 0x0000, 0x0001, 0x0000, 0x0000, 0x0000, 0x0000),
            64,
            "Dummy IPv6 Prefix",
            "RFC 9780",
            source: true,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 2001::/23
        block(
            (0x2001, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            23,
            "IETF Protocol Assignments",
            "RFC 2928",
            source: false,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 2001::/32
        block(
            (0x2001, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            32,
            "TEREDO",
            "RFC 4380; RFC 8190",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: nil,
            reservedByProtocol: false
        ),
        // 2001:1::1/128
        block(
            (0x2001, 0x0001, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0001),
            128,
            "Port Control Protocol Anycast",
            "RFC 7723",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: true,
            reservedByProtocol: false
        ),
        // 2001:1::2/128
        block(
            (0x2001, 0x0001, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0002),
            128,
            "Traversal Using Relays around NAT Anycast",
            "RFC 8155",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: true,
            reservedByProtocol: false
        ),
        // 2001:1::3/128
        block(
            (0x2001, 0x0001, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0003),
            128,
            "DNS-SD Service Registration Protocol Anycast",
            "RFC 9665",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: true,
            reservedByProtocol: false
        ),
        // 2001:2::/48
        block(
            (0x2001, 0x0002, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            48,
            "Benchmarking",
            "RFC 5180; RFC Errata 1752",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 2001:3::/32
        block(
            (0x2001, 0x0003, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            32,
            "AMT",
            "RFC 7450",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: true,
            reservedByProtocol: false
        ),
        // 2001:4:112::/48
        block(
            (0x2001, 0x0004, 0x0112, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            48,
            "AS112-v6",
            "RFC 7535",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: true,
            reservedByProtocol: false
        ),
        // 2001:20::/28
        block(
            (0x2001, 0x0020, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            28,
            "ORCHIDv2",
            "RFC 7343",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: true,
            reservedByProtocol: false
        ),
        // 2001:30::/28
        block(
            (0x2001, 0x0030, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            28,
            "Drone Remote ID Protocol Entity Tags (DETs) Prefix",
            "RFC 9374",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: true,
            reservedByProtocol: false
        ),
        // 2001:db8::/32
        block(
            (0x2001, 0x0DB8, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            32,
            "Documentation",
            "RFC 3849",
            source: false,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 2002::/16
        block(
            (0x2002, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            16,
            "6to4",
            "RFC 3056",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: nil,
            reservedByProtocol: false
        ),
        // 2620:4f:8000::/48
        block(
            (0x2620, 0x004F, 0x8000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            48,
            "Direct Delegation AS112 Service",
            "RFC 7534",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: true,
            reservedByProtocol: false
        ),
        // 3fff::/20
        block(
            (0x3FFF, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            20,
            "Documentation",
            "RFC 9637",
            source: false,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 5f00::/16
        block(
            (0x5F00, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            16,
            "Segment Routing (SRv6) SIDs",
            "RFC 9602",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // fc00::/7
        block(
            (0xFC00, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            7,
            "Unique-Local",
            "RFC 4193; RFC 8190",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // fe80::/10
        block(
            (0xFE80, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000),
            10,
            "Link-Local Unicast",
            "RFC 4291",
            source: true,
            destination: true,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: true
        ),
    ]

    private static func block(
        _ segments: (UInt16, UInt16, UInt16, UInt16, UInt16, UInt16, UInt16, UInt16),
        _ length: Int,
        _ name: String,
        _ reference: String,
        source: Bool,
        destination: Bool,
        forwardable: Bool,
        globallyReachable: Bool?,
        reservedByProtocol: Bool
    ) -> Block {
        let (s0, s1, s2, s3, s4, s5, s6, s7) = segments
        return Block(
            address: IETF.RFC.`4291`.IPv6.Address(s0, s1, s2, s3, s4, s5, s6, s7),
            length: length,
            name: name,
            reference: reference,
            attributes: IETF.RFC.`6890`.Attributes(
                source: source,
                destination: destination,
                forwardable: forwardable,
                globallyReachable: globallyReachable,
                reservedByProtocol: reservedByProtocol
            )
        )
    }
}
