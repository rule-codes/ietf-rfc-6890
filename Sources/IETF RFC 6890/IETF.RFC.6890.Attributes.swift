extension IETF.RFC.`6890` {

    @frozen public struct Attributes: Hashable, Sendable {

        public let source: Bool

        public let destination: Bool

        public let forwardable: Bool

        public let globallyReachable: Bool?

        public let reservedByProtocol: Bool

        public init(
            source: Bool,
            destination: Bool,
            forwardable: Bool,
            globallyReachable: Bool?,
            reservedByProtocol: Bool
        ) {
            self.source = source
            self.destination = destination
            self.forwardable = forwardable
            self.globallyReachable = globallyReachable
            self.reservedByProtocol = reservedByProtocol
        }
    }
}
