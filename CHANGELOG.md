# Changelog

## 0.1.7

- Rejected non-finite floats in blind JSON output and aligned `float32` shortest round-trip decimal formatting.
- Enforced `maxDepth = 32` across nested container encoders.
- Enforced Field #0 presentation name collisions only on present fields per Spec §8.2.
- Refreshed benchmark suite results.

## 0.1.6

- Enforced `DecodeOptions.maxAllocBytes` across arrays, maps, and submessages in all decode tiers.
- Hardened `Opaque` scanners, `spliceFields`, and `marshalAppend` to validate Field #0 and validate concatenated `WireSubMsg` segments independently per segment.
- Enforced `maxDepth` on scalar arrays and maps at depth 32, broke multi-branch cyclic `SchemaMeta` recursion, and enforced `maxMessageBytes` before buffer copy in `OmniBufGrpcCodec.deserialize`.

## 0.1.5

- Hardened `SchemaMeta` validation to reject wrong wire types on Field #0 fields #1/#2/#3 and forward decode budgets through `validateField0SubMsg`.
- Fixed Editions `resolveEditions` handling for proto2 empty syntax descriptors and stale map entry cleanup on unknown `CLOSED` enum values.
- Fixed repeated and map floating-point equality and hashing for `NaN` reflexivity and `-0.0` vs `+0.0` distinction.
- Updated conformance runner to `v0.2.17` (1,295/1,295 passing).

## 0.1.4

- Added Protobuf Editions `enum_type = CLOSED` support (pragmatic handling) and non-zero `[default = ...]` values (including `-0.0`, `inf`, `-inf`, `nan`, escaped UTF-8 strings, C-escaped raw bytes, and closed-enum first-enumerator defaults) across `protoc-gen-omnibuf-dart` and `ProtobufOmniBufCodec`.

## 0.1.3

- Added Protobuf Editions 2023, 2024, and 2026 support across `protoc-gen-omnibuf-dart` and `ProtobufOmniBufCodec`, including `EXPLICIT`/`IMPLICIT` presence, 3-level feature inheritance, `DELIMITED` submessages, `PACKED`/`EXPANDED` repeated arrays, open enums, and `export`/`local` symbol visibility.
- Preserved unknown singular open enum integer values through `ProtobufOmniBufCodec` via unknown field storage.
- Verified 1109/1109 cross-language conformance tests across all 4 tiers.

## 0.1.2

- Added detached `package:omnibuf/grpc.dart` codec helpers (`ClientMethod` and `ServiceMethod` marshallers for `package:grpc`) with zero runtime gRPC dependency on core `package:omnibuf/omnibuf.dart`.
- Added detached `package:omnibuf/connect.dart` codec helpers (`OmniBufConnectCodec`) separate from gRPC.
- Added integration tests exercising `package:grpc` loopback `Server` and `ClientChannel` unary RPCs and Connect codec round-trips.

## 0.1.1

- Hardened cumulative decode element budgets across all 4 tiers, `decodeBlind`, and Field #0 validation.
- Fixed `ProtobufOmniBufCodec` enum map and repeated enum decoding (`TypeError` on unknown values).
- Added recursion/cycle guards on encoding and `SchemaMeta`, default validation in `OpaqueMessage.marshalInto`, trailing-bytes checks on generated `Opaque` getters, Field #0 empty-string tombstones, and nested-type/import/keyword escaping in `protoc-gen-omnibuf-dart`.

## 0.1.0

- Initial OmniBuf v0.1 Dart implementation covering all 16 wire types, 1/2/4/9-byte Prefix-Varints, 64-bit ZigZag, strict UTF-8 validation, unsigned UTF-8 deterministic map sorting, Field #0 `SchemaMeta`, and container depth/allocation budgets.
- Added Tier 1 `protoc-gen-omnibuf-dart` plugin with lazy `Opaque` zero-decode views and in-place wire splicing.
- Added Tier 2 `ProtobufOmniBufCodec` for `package:protobuf` `GeneratedMessage` types.
- Added Tier 3 `OmniBufSchema` declarative and annotated class codec.
- Added Tier 4 `decodeBlind` and `decodeBlindJson` schema-less decoders.
- Verified 992/992 cross-language conformance tests across all 4 tiers.
