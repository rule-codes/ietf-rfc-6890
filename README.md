# ietf-rfc-6890

An independent implementation of IETF RFC 6890. Not affiliated with, endorsed by or certified by the IETF.

Use this package when you must know whether an IP address is special-purpose: for example, to refuse private, loopback or link-local addresses before you fetch a URL, and again after each redirect.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-6890", branch: "main")`
- `.product(name: "IETF RFC 6890", package: "ietf-rfc-6890")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 6890` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_6890

- `IETF.RFC.6890` (enum)
- `IETF.RFC.6890.Attributes` (struct)
- `IETF.RFC.6890.IPv4` (enum)
- `IETF.RFC.6890.IPv4.Block` (struct)
- `IETF.RFC.6890.IPv6` (enum)
- `IETF.RFC.6890.IPv6.Block` (struct)
