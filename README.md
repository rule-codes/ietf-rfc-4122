# ietf-rfc-4122

Use this package when you parse, format or compare RFC 4122 UUIDs, or generate version 3, 4 or 5 UUIDs with a hash function or random source you provide.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-4122", branch: "main")`
- `.product(name: "IETF RFC 4122", package: "ietf-rfc-4122")`
- `.product(name: "IETF RFC 4122 Dependency", package: "ietf-rfc-4122")`, which needs `traits: ["Dependency"]` on the `.package` line
- `.product(name: "IETF RFC 4122 Test Support", package: "ietf-rfc-4122")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 4122` (library)
- `IETF RFC 4122 Dependency` (library)
- `IETF RFC 4122 Test Support` (library)

## Traits

- `Dependency`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_4122

- `IETF.RFC.4122` (typealias)
