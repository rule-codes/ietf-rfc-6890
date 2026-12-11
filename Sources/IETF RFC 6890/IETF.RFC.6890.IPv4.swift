public import IETF_RFC_791

extension IETF.RFC.`6890` {

    @frozen public enum IPv4 {}
}

extension IETF.RFC.`6890`.IPv4 {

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

    public static func isGloballyReachable(
        _ address: IETF.RFC.`791`.IPv4.Address
    ) -> Bool {
        guard let block = block(containing: address) else { return true }
        return block.attributes.globallyReachable ?? false
    }
}
