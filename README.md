# ietf-rfc-6890

Use this package when you must know whether an IP address is special-purpose: for example, to refuse private, loopback or link-local addresses before you fetch a URL, and again after each redirect. It holds the IPv4 and IPv6 Special-Purpose Address Registries that RFC 6890 set up, with the attributes of each block. Start from `IETF.RFC.`6890`.IPv4.isGloballyReachable(_:)` and `IETF.RFC.`6890`.IPv6.isGloballyReachable(_:)`. Use `block(containing:)` to get the block and its `IETF.RFC.`6890`.Attributes`, and `registry` for the full table. Addresses are `IETF.RFC.`791`.IPv4.Address` and `IETF.RFC.`4291`.IPv6.Address`.

## Laws

- The tables match the IANA registries as last updated on 2025-10-09 (`IETF.RFC.`6890`.registryDate`): 25 IPv4 blocks and 24 IPv6 blocks, in IANA's order. They include the blocks later RFCs added and the attributes RFC 8190 changed. The two terminated entries, `192.88.99.0/24` and `2001:10::/28`, are not in the tables.
- An entry that names two blocks (`192.0.0.170/32, 192.0.0.171/32`) is two blocks with the same name and attributes.
- `block(containing:)` returns the most specific block that contains the address, or `nil`. So `192.0.0.9` gives `Port Control Protocol Anycast`, not `IETF Protocol Assignments`, and `0.0.0.0` gives `This host on this network`, not `This network`.
- `isGloballyReachable(_:)` returns the globally reachable attribute of that block. An address in no block is globally reachable.
- `Attributes.globallyReachable` is `nil` where the registry gives "N/A": Teredo (`2001::/32`) and 6to4 (`2002::/16`). `isGloballyReachable(_:)` answers `false` for them.
- An IPv4-mapped IPv6 address (`::ffff:0:0/96`) is not globally reachable, whatever IPv4 address it maps; this is the registry's answer. Addresses in `64:ff9b::/96` are globally reachable, as the registry says.
- A `Block` keeps only the prefix bits of the address it is given: `Block(address: 10.1.2.3, length: 8, …)` has the address `10.0.0.0`. `last` is the last address of the block.
