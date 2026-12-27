public import IETF_RFC_791

extension IETF.RFC.`6890` {

    public enum IPv4 {}
}

extension IETF.RFC.`6890`.IPv4 {

    public static func block(
        containing address: IETF.RFC.`791`.IPv4.Address
    ) -> Block? {
        registry.last { $0.contains(address) }
    }

    public static func isGloballyReachable(
        _ address: IETF.RFC.`791`.IPv4.Address
    ) -> Bool {
        guard let block = block(containing: address) else { return true }
        return block.attributes.globallyReachable == true
    }
}
