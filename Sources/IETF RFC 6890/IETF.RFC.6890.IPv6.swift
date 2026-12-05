public import IETF_RFC_4291

extension IETF.RFC.`6890` {

    /// The IPv6 Special-Purpose Address Registry (RFC 6890 §2.2.3).
    public enum IPv6 {}
}

extension IETF.RFC.`6890`.IPv6 {

    /// The most specific block that contains the address, or `nil` when the
    /// address is in no special-purpose block.
    public static func block(
        containing address: IETF.RFC.`4291`.IPv6.Address
    ) -> Block? {
        var best: Block?
        for block in registry where block.contains(address) {
            if let current = best, current.length >= block.length { continue }
            best = block
        }
        return best
    }

    /// Whether the address is globally reachable.
    ///
    /// The most specific block that contains the address decides. An address
    /// in no block is globally reachable. A block with no globally reachable
    /// value (Teredo, 6to4) answers `false`. An IPv4-mapped address
    /// (`::ffff:0:0/96`) answers `false`, whatever IPv4 address it maps.
    public static func isGloballyReachable(
        _ address: IETF.RFC.`4291`.IPv6.Address
    ) -> Bool {
        guard let block = block(containing: address) else { return true }
        return block.attributes.globallyReachable ?? false
    }
}
