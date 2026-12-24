import Product_Macro

extension IETF.RFC.`6890` {

    @Memberwise
    @frozen public struct Attributes: Hashable {

        public let source: Bool

        public let destination: Bool

        public let forwardable: Bool

        public let globallyReachable: Bool?

        public let reservedByProtocol: Bool
    }
}
