import Testing

@testable import IETF_RFC_6890

enum `IETF.RFC.6890 Tests` {}

extension `IETF.RFC.6890 Tests` {
    @Suite
    struct `RFC 6890 Tests` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }
}

func v4(_ string: String) throws(IETF.RFC.`791`.IPv4.Address.Error) -> IETF.RFC.`791`.IPv4.Address {
    try IETF.RFC.`791`.IPv4.Address(string)
}

func v6(
    _ s0: UInt16,
    _ s1: UInt16 = 0,
    _ s2: UInt16 = 0,
    _ s3: UInt16 = 0,
    _ s4: UInt16 = 0,
    _ s5: UInt16 = 0,
    _ s6: UInt16 = 0,
    _ s7: UInt16 = 0
) -> IETF.RFC.`4291`.IPv6.Address {
    IETF.RFC.`4291`.IPv6.Address(s0, s1, s2, s3, s4, s5, s6, s7)
}

func value(_ address: IETF.RFC.`4291`.IPv6.Address) -> UInt128 {
    IETF.RFC.`6890`.IPv6.Block.value(address)
}

func address(_ value: UInt128) -> IETF.RFC.`4291`.IPv6.Address {
    IETF.RFC.`6890`.IPv6.Block.address(value)
}

extension `IETF.RFC.6890 Tests`.`RFC 6890 Tests`.Unit {

    @Test
    func `Registry sizes match the IANA registries`() {
        #expect(IETF.RFC.`6890`.IPv4.registry.count == 25)
        #expect(IETF.RFC.`6890`.IPv6.registry.count == 24)
        #expect(IETF.RFC.`6890`.registryDate == "2025-10-09")
    }

    @Test
    func `Every IPv4 block contains its first, middle and last address and nothing next to it`() {
        for block in IETF.RFC.`6890`.IPv4.registry {
            let first = block.address.rawValue
            let last = block.last.rawValue
            #expect(block.contains(IETF.RFC.`791`.IPv4.Address(rawValue: first)), "\(block)")
            #expect(block.contains(IETF.RFC.`791`.IPv4.Address(rawValue: first + (last - first) / 2)), "\(block)")
            #expect(block.contains(IETF.RFC.`791`.IPv4.Address(rawValue: last)), "\(block)")
            if first > 0 {
                #expect(!block.contains(IETF.RFC.`791`.IPv4.Address(rawValue: first - 1)), "\(block)")
            }
            if last < .max {
                #expect(!block.contains(IETF.RFC.`791`.IPv4.Address(rawValue: last + 1)), "\(block)")
            }
            #expect(IETF.RFC.`6890`.IPv4.block(containing: block.address) != nil)
            #expect(IETF.RFC.`6890`.IPv4.block(containing: block.last) != nil)
        }
    }

    @Test
    func `Every IPv6 block contains its first, middle and last address and nothing next to it`() {
        for block in IETF.RFC.`6890`.IPv6.registry {
            let first = value(block.address)
            let last = value(block.last)
            #expect(block.contains(address(first)), "\(block.name)")
            #expect(block.contains(address(first + (last - first) / 2)), "\(block.name)")
            #expect(block.contains(address(last)), "\(block.name)")
            if first > 0 {
                #expect(!block.contains(address(first - 1)), "\(block.name)")
            }
            if last < .max {
                #expect(!block.contains(address(last + 1)), "\(block.name)")
            }
            #expect(IETF.RFC.`6890`.IPv6.block(containing: block.address) != nil)
            #expect(IETF.RFC.`6890`.IPv6.block(containing: block.last) != nil)
        }
    }

    @Test
    func `The registries list a block after every block that holds it`() {
        let ipv4 = IETF.RFC.`6890`.IPv4.registry
        for (index, block) in ipv4.enumerated() {
            for later in ipv4[(index + 1)...] {
                #expect(!later.contains(block.address) || later.length > block.length, "\(block), \(later)")
            }
        }
        let ipv6 = IETF.RFC.`6890`.IPv6.registry
        for (index, block) in ipv6.enumerated() {
            for later in ipv6[(index + 1)...] {
                #expect(!later.contains(block.address) || later.length > block.length, "\(block.name), \(later.name)")
            }
        }
    }

    @Test
    func `A nested block is found instead of the block that holds it`() throws {
        #expect(IETF.RFC.`6890`.IPv4.block(containing: try v4("0.0.0.0"))?.length == 32)
        #expect(IETF.RFC.`6890`.IPv4.block(containing: try v4("0.0.0.1"))?.length == 8)
        #expect(IETF.RFC.`6890`.IPv4.block(containing: try v4("192.0.0.9"))?.length == 32)
        #expect(IETF.RFC.`6890`.IPv6.block(containing: v6(0x2001, 1, 0, 0, 0, 0, 0, 1))?.length == 128)
        #expect(IETF.RFC.`6890`.IPv6.block(containing: v6(0x2001, 1))?.length == 23)
    }

    @Test
    func `Attributes follow the registry`() throws {
        let loopback = try #require(IETF.RFC.`6890`.IPv4.block(containing: try v4("127.0.0.1")))
        #expect(loopback.name == "Loopback")
        #expect(
            loopback.attributes
                == IETF.RFC.`6890`.Attributes(
                    source: false,
                    destination: false,
                    forwardable: false,
                    globallyReachable: false,
                    reservedByProtocol: true
                )
        )

        let broadcast = try #require(
            IETF.RFC.`6890`.IPv4.block(containing: try v4("255.255.255.255"))
        )
        #expect(broadcast.name == "Limited Broadcast")
        #expect(broadcast.attributes.destination)
        #expect(!broadcast.attributes.source)

        let teredo = try #require(IETF.RFC.`6890`.IPv6.block(containing: v6(0x2001, 0, 1)))
        #expect(teredo.name == "TEREDO")
        #expect(teredo.attributes.globallyReachable == nil)

        let uniqueLocal = try #require(IETF.RFC.`6890`.IPv6.block(containing: v6(0xFD12, 0x3456)))
        #expect(uniqueLocal.length == 7)
        #expect(uniqueLocal.attributes.globallyReachable == false)
        #expect(uniqueLocal.attributes.forwardable)
    }
}

extension `IETF.RFC.6890 Tests`.`RFC 6890 Tests`.`Edge Case` {

    @Test
    func `A mask sets the leading bits for every prefix length`() {
        #expect(IETF.RFC.`6890`.IPv4.Block.mask(0) == 0)
        for length in 1...32 {
            #expect(IETF.RFC.`6890`.IPv4.Block.mask(length) == UInt32.max << UInt32(32 - length))
        }
        #expect(IETF.RFC.`6890`.IPv6.Block.mask(0) == 0)
        for length in 1...128 {
            #expect(IETF.RFC.`6890`.IPv6.Block.mask(length) == UInt128.max << UInt128(128 - length))
        }
    }

    @Test
    func `An IPv6 address keeps the order of its segments through its value`() {
        let segments = v6(0x0123, 0x4567, 0x89AB, 0xCDEF, 0xFEDC, 0xBA98, 0x7654, 0x3210)
        #expect(value(segments) == 0x0123_4567_89AB_CDEF_FEDC_BA98_7654_3210)
        #expect(address(0x0123_4567_89AB_CDEF_FEDC_BA98_7654_3210) == segments)
    }

    static let ipv4: [(String, Bool)] = [
        ("0.0.0.0", false), ("0.1.2.3", false), ("0.255.255.255", false),
        ("1.0.0.0", true),
        ("9.255.255.255", true),
        ("10.0.0.0", false), ("10.1.2.3", false), ("10.255.255.255", false),
        ("11.0.0.0", true),
        ("100.63.255.255", true),
        ("100.64.0.0", false), ("100.100.100.100", false), ("100.127.255.255", false),
        ("100.128.0.0", true),
        ("126.255.255.255", true),
        ("127.0.0.0", false), ("127.0.0.1", false), ("127.255.255.255", false),
        ("128.0.0.0", true),
        ("169.253.255.255", true),
        ("169.254.0.0", false), ("169.254.169.254", false), ("169.254.255.255", false),
        ("169.255.0.0", true),
        ("172.15.255.255", true),
        ("172.16.0.0", false), ("172.20.1.1", false), ("172.31.255.255", false),
        ("172.32.0.0", true),
        ("191.255.255.255", true),
        ("192.0.0.0", false), ("192.0.0.7", false),
        ("192.0.0.8", false),
        ("192.0.0.9", true),
        ("192.0.0.10", true),
        ("192.0.0.11", false),
        ("192.0.0.170", false), ("192.0.0.171", false),
        ("192.0.0.255", false),
        ("192.0.1.0", true),
        ("192.0.2.0", false), ("192.0.2.123", false), ("192.0.2.255", false),
        ("192.0.3.0", true),
        ("192.31.196.0", true), ("192.31.196.255", true),
        ("192.52.193.0", true), ("192.52.193.255", true),
        ("192.88.99.1", true),
        ("192.88.99.2", false),
        ("192.167.255.255", true),
        ("192.168.0.0", false), ("192.168.1.1", false), ("192.168.255.255", false),
        ("192.169.0.0", true),
        ("192.175.48.0", true), ("192.175.48.255", true),
        ("198.17.255.255", true),
        ("198.18.0.0", false), ("198.19.255.255", false),
        ("198.20.0.0", true),
        ("198.51.100.0", false), ("198.51.100.255", false),
        ("203.0.113.0", false), ("203.0.113.255", false),
        ("239.255.255.255", true),
        ("240.0.0.0", false), ("250.1.2.3", false), ("255.255.255.254", false),
        ("255.255.255.255", false),
    ]

    @Test(arguments: ipv4)
    func `IPv4 global reachability`(_ entry: (String, Bool)) throws {
        #expect(IETF.RFC.`6890`.IPv4.isGloballyReachable(try v4(entry.0)) == entry.1)
    }

    static let ipv6: [(IETF.RFC.`4291`.IPv6.Address, Bool)] = [
        (v6(0), false),
        (v6(0, 0, 0, 0, 0, 0, 0, 1), false),
        (v6(0, 0, 0, 0, 0, 0, 0, 2), true),
        (v6(0, 0, 0, 0, 0, 0xFFFE, 0xFFFF, 0xFFFF), true),
        (v6(0, 0, 0, 0, 0, 0xFFFF, 0, 0), false),
        (v6(0, 0, 0, 0, 0, 0xFFFF, 0xFFFF, 0xFFFF), false),
        (v6(0, 0, 0, 0, 1, 0, 0, 0), true),
        (v6(0x64, 0xFF9B, 0, 0, 0, 0, 0, 0), true),
        (v6(0x64, 0xFF9B, 0, 0, 0, 0, 0x0A00, 0x0001), true),
        (v6(0x64, 0xFF9B, 1, 0, 0, 0, 0, 0), false),
        (v6(0x64, 0xFF9B, 1, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), false),
        (v6(0x64, 0xFF9B, 2), true),
        (v6(0x100), false), (v6(0x100, 0, 0, 0, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), false),
        (v6(0x100, 0, 0, 1), false), (v6(0x100, 0, 0, 1, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), false),
        (v6(0x100, 0, 0, 2), true),
        (v6(0x2000, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), true),
        (v6(0x2001), false), (v6(0x2001, 0, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), false),
        (v6(0x2001, 1, 0, 0, 0, 0, 0, 0), false),
        (v6(0x2001, 1, 0, 0, 0, 0, 0, 1), true),
        (v6(0x2001, 1, 0, 0, 0, 0, 0, 2), true),
        (v6(0x2001, 1, 0, 0, 0, 0, 0, 3), true),
        (v6(0x2001, 1, 0, 0, 0, 0, 0, 4), false),
        (v6(0x2001, 2), false), (v6(0x2001, 2, 0, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), false),
        (v6(0x2001, 3), true), (v6(0x2001, 3, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), true),
        (v6(0x2001, 4, 0x112), true),
        (v6(0x2001, 4, 0x112, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), true),
        (v6(0x2001, 0x10), false),
        (v6(0x2001, 0x20), true),
        (v6(0x2001, 0x2F, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), true),
        (v6(0x2001, 0x30), true),
        (v6(0x2001, 0x3F, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), true),
        (v6(0x2001, 0x1FF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), false),
        (v6(0x2001, 0x200), true),
        (v6(0x2001, 0xDB7, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), true),
        (v6(0x2001, 0xDB8), false),
        (v6(0x2001, 0xDB8, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), false),
        (v6(0x2001, 0xDB9), true),
        (v6(0x2002), false),
        (v6(0x2002, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), false),
        (v6(0x2003), true),
        (v6(0x2620, 0x4F, 0x8000), true),
        (v6(0x2620, 0x4F, 0x8000, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), true),
        (v6(0x3FFE, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), true),
        (v6(0x3FFF), false),
        (v6(0x3FFF, 0x0FFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), false),
        (v6(0x3FFF, 0x1000), true),
        (v6(0x5F00), false),
        (v6(0x5F00, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), false),
        (v6(0x5F01), true),
        (v6(0xFBFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), true),
        (v6(0xFC00), false), (v6(0xFD00, 0x1234), false),
        (v6(0xFDFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), false),
        (v6(0xFE00), true),
        (v6(0xFE7F, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), true),
        (v6(0xFE80), false), (v6(0xFE80, 0, 0, 0, 0, 0, 0, 1), false),
        (v6(0xFEBF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF), false),
        (v6(0xFEC0), true),
    ]

    @Test(arguments: ipv6)
    func `IPv6 global reachability`(_ entry: (IETF.RFC.`4291`.IPv6.Address, Bool)) {
        #expect(IETF.RFC.`6890`.IPv6.isGloballyReachable(entry.0) == entry.1)
    }

    @Test
    func `IPv4-mapped IPv6 addresses are never globally reachable`() {
        for (high, low) in [(0x0A00, 0x0001), (0x7F00, 0x0001), (0x0808, 0x0808), (0x0101, 0x0101)]
            as [(UInt16, UInt16)]
        {
            let mapped = v6(0, 0, 0, 0, 0, 0xFFFF, high, low)
            #expect(!IETF.RFC.`6890`.IPv6.isGloballyReachable(mapped))
            #expect(IETF.RFC.`6890`.IPv6.block(containing: mapped)?.name == "IPv4-mapped Address")
        }
    }
}

extension `IETF.RFC.6890 Tests`.`RFC 6890 Tests`.Integration {

    @Test
    func `Public addresses are globally reachable and in no block`() throws {
        for string in ["8.8.8.8", "1.1.1.1", "93.184.215.14", "140.82.112.3"] {
            let address = try v4(string)
            #expect(IETF.RFC.`6890`.IPv4.isGloballyReachable(address), "\(string)")
            #expect(IETF.RFC.`6890`.IPv4.block(containing: address) == nil, "\(string)")
        }
        for address in [
            v6(0x2001, 0x4860, 0x4860, 0, 0, 0, 0, 0x8888),
            v6(0x2606, 0x4700, 0x4700, 0, 0, 0, 0, 0x1111),
            v6(0x2A00, 0x1450, 0x4001, 0, 0, 0, 0, 0x200E),
        ] {
            #expect(IETF.RFC.`6890`.IPv6.isGloballyReachable(address))
            #expect(IETF.RFC.`6890`.IPv6.block(containing: address) == nil)
        }
    }

    @Test
    func `Blocks normalise their address to the prefix`() throws {
        let block = IETF.RFC.`6890`.IPv4.Block(
            address: try v4("10.1.2.3"),
            length: 8,
            name: "Private-Use",
            reference: "RFC 1918",
            attributes: IETF.RFC.`6890`.Attributes(
                source: true,
                destination: true,
                forwardable: true,
                globallyReachable: false,
                reservedByProtocol: false
            )
        )
        #expect(block.address == (try v4("10.0.0.0")))
        #expect(block.last == (try v4("10.255.255.255")))
        #expect(block.description == "10.0.0.0/8")
    }
}
