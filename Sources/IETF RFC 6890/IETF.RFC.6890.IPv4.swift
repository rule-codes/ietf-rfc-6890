public import IETF_RFC_791

extension IETF.RFC.`6890` {

    /// The IPv4 Special-Purpose Address Registry (RFC 6890 §2.2.2).
    public enum IPv4 {}
}

extension IETF.RFC.`6890`.IPv4 {

    /// The most specific block that contains the address, or `nil` when the
    /// address is in no special-purpose block.
    public static func block(
        containing address: IETF.RFC.`791`.IPv4.Address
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
    /// in no block is globally reachable.
    public static func isGloballyReachable(
        _ address: IETF.RFC.`791`.IPv4.Address
    ) -> Bool {
        guard let block = block(containing: address) else { return true }
        return block.attributes.globallyReachable ?? false
    }
}
