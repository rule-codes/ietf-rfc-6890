public import IETF_RFC_4291

extension IETF.RFC.`6890` {

    public enum IPv6 {}
}

extension IETF.RFC.`6890`.IPv6 {

    public static func block(
        containing address: IETF.RFC.`4291`.IPv6.Address
    ) -> Block? {
        registry.last { $0.contains(address) }
    }

    public static func isGloballyReachable(
        _ address: IETF.RFC.`4291`.IPv6.Address
    ) -> Bool {
        guard let block = block(containing: address) else { return true }
        return block.attributes.globallyReachable == true
    }
}
