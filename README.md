# ietf-rfc-9053

An independent implementation of IETF RFC 9053. Not affiliated with, endorsed by or certified by the IETF.

Use this package for the identifiers and key types of COSE's initial algorithms (RFC 9053): which algorithm an alg names, which curve a crv names, and the public key an EC2 COSE key holds.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-9053", branch: "main")`
- `.product(name: "IETF RFC 9053", package: "ietf-rfc-9053")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 9053` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_9053

- `IETF.RFC.9053` (enum)
- `IETF.RFC.9053.Algorithm` (struct)
- `IETF.RFC.9053.Curve` (struct)
- `IETF.RFC.9053.EC2` (enum)
- `IETF.RFC.9053.EC2.Label` (enum)
- `IETF.RFC.9053.EC2.PublicKey` (struct)
- `IETF.RFC.9053.EC2.PublicKey.Y` (enum)
- `IETF.RFC.9053.Error` (enum)
- `IETF.RFC.9053.KeyType` (struct)
