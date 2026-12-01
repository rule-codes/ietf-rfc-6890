public import IETF_RFC

/// RFC 6890: Special-Purpose IP Address Registries.
///
/// The tables match the IANA IPv4 and IPv6 Special-Purpose Address
/// Registries as last updated on 2025-10-09. They include the entries
/// that later RFCs added, and the attributes that RFC 8190 changed.
/// Entries the registry marks as terminated are not in the tables.
extension IETF.RFC {
    public enum `6890` {}
}

extension IETF.RFC.`6890` {

    /// The date of the IANA registries the tables match.
    public static let registryDate = "2025-10-09"
}
