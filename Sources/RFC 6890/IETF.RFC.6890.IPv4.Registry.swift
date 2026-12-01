public import RFC_791

extension IETF.RFC.`6890`.IPv4 {

    /// The registry, in the order IANA lists it.
    ///
    /// It matches the IANA registry as of ``IETF/RFC/6890/registryDate``.
    /// The registry's footnotes are kept: `127.0.0.0/8` and `192.0.0.0/24`
    /// have every attribute false, and more specific blocks inside
    /// `192.0.0.0/24` override it. The terminated `192.88.99.0/24` entry is
    /// left out.
    public static let registry: [Block] = [
        // 0.0.0.0/8
        block(
            0x0000_0000,
            8,
            "This network",
            "RFC 791, Section 3.2",
            source: true,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: true
        ),
        // 0.0.0.0/32
        block(
            0x0000_0000,
            32,
            "This host on this network",
            "RFC 1122, Section 3.2.1.3",
            source: true,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: true
        ),
        // 10.0.0.0/8
        block(
            0x0A00_0000,
            8,
            "Private-Use",
            "RFC 1918",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 100.64.0.0/10
        block(
            0x6440_0000,
            10,
            "Shared Address Space",
            "RFC 6598",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 127.0.0.0/8
        block(
            0x7F00_0000,
            8,
            "Loopback",
            "RFC 1122, Section 3.2.1.3",
            source: false,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: true
        ),
        // 169.254.0.0/16
        block(
            0xA9FE_0000,
            16,
            "Link Local",
            "RFC 3927",
            source: true,
            destination: true,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: true
        ),
        // 172.16.0.0/12
        block(
            0xAC10_0000,
            12,
            "Private-Use",
            "RFC 1918",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 192.0.0.0/24
        block(
            0xC000_0000,
            24,
            "IETF Protocol Assignments",
            "RFC 6890, Section 2.1",
            source: false,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 192.0.0.0/29
        block(
            0xC000_0000,
            29,
            "IPv4 Service Continuity Prefix",
            "RFC 7335",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 192.0.0.8/32
        block(
            0xC000_0008,
            32,
            "IPv4 dummy address",
            "RFC 7600",
            source: true,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 192.0.0.9/32
        block(
            0xC000_0009,
            32,
            "Port Control Protocol Anycast",
            "RFC 7723",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: true,
            reservedByProtocol: false
        ),
        // 192.0.0.10/32
        block(
            0xC000_000A,
            32,
            "Traversal Using Relays around NAT Anycast",
            "RFC 8155",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: true,
            reservedByProtocol: false
        ),
        // 192.0.0.170/32
        block(
            0xC000_00AA,
            32,
            "NAT64/DNS64 Discovery",
            "RFC 8880; RFC 7050, Section 2.2",
            source: false,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: true
        ),
        // 192.0.0.171/32
        block(
            0xC000_00AB,
            32,
            "NAT64/DNS64 Discovery",
            "RFC 8880; RFC 7050, Section 2.2",
            source: false,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: true
        ),
        // 192.0.2.0/24
        block(
            0xC000_0200,
            24,
            "Documentation (TEST-NET-1)",
            "RFC 5737",
            source: false,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 192.31.196.0/24
        block(
            0xC01F_C400,
            24,
            "AS112-v4",
            "RFC 7535",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: true,
            reservedByProtocol: false
        ),
        // 192.52.193.0/24
        block(
            0xC034_C100,
            24,
            "AMT",
            "RFC 7450",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: true,
            reservedByProtocol: false
        ),
        // 192.88.99.2/32
        block(
            0xC058_6302,
            32,
            "6a44-relay anycast address",
            "RFC 6751",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 192.168.0.0/16
        block(
            0xC0A8_0000,
            16,
            "Private-Use",
            "RFC 1918",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 192.175.48.0/24
        block(
            0xC0AF_3000,
            24,
            "Direct Delegation AS112 Service",
            "RFC 7534",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: true,
            reservedByProtocol: false
        ),
        // 198.18.0.0/15
        block(
            0xC612_0000,
            15,
            "Benchmarking",
            "RFC 2544",
            source: true,
            destination: true,
            forwardable: true,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 198.51.100.0/24
        block(
            0xC633_6400,
            24,
            "Documentation (TEST-NET-2)",
            "RFC 5737",
            source: false,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 203.0.113.0/24
        block(
            0xCB00_7100,
            24,
            "Documentation (TEST-NET-3)",
            "RFC 5737",
            source: false,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: false
        ),
        // 240.0.0.0/4
        block(
            0xF000_0000,
            4,
            "Reserved",
            "RFC 1112, Section 4",
            source: false,
            destination: false,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: true
        ),
        // 255.255.255.255/32
        block(
            0xFFFF_FFFF,
            32,
            "Limited Broadcast",
            "RFC 8190; RFC 919, Section 7",
            source: false,
            destination: true,
            forwardable: false,
            globallyReachable: false,
            reservedByProtocol: true
        ),
    ]

    private static func block(
        _ rawValue: UInt32,
        _ length: Int,
        _ name: String,
        _ reference: String,
        source: Bool,
        destination: Bool,
        forwardable: Bool,
        globallyReachable: Bool?,
        reservedByProtocol: Bool
    ) -> Block {
        Block(
            address: IETF.RFC.`791`.IPv4.Address(rawValue: rawValue),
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
