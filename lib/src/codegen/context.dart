import '../descriptor.dart';
import 'naming.dart';

/// Shared type-resolution and descriptor lookup state for emitting a `.proto` file.
class CodegenContext {
  final String currentFile;
  final Map<String, ProtoMessageDescriptor> mapEntries;
  final Map<String, TypeRef> typeRegistry;
  final Map<String, String> depAliases;
  final Map<String, Map<String, int>> enumValues;
  final Map<String, int> enumFirstValues;
  final Set<String> usedDeps = <String>{};

  CodegenContext({
    required this.currentFile,
    required this.mapEntries,
    required this.typeRegistry,
    required this.depAliases,
    this.enumValues = const <String, Map<String, int>>{},
    this.enumFirstValues = const <String, int>{},
  });

  bool isMessageType(ProtoFieldDescriptor f) =>
      f.type == PbType.messageType || f.isDelimitedMessage;

  bool isMapField(ProtoFieldDescriptor f) =>
      f.label == 3 &&
      isMessageType(f) &&
      mapEntries.containsKey(normalizeFqn(f.typeName));

  (ProtoFieldDescriptor keyField, ProtoFieldDescriptor valField) mapEntryFor(
    ProtoFieldDescriptor f,
  ) {
    final entry = mapEntries[normalizeFqn(f.typeName)]!;
    final kf = entry.fields.firstWhere((e) => e.number == 1);
    final vf = entry.fields.firstWhere((e) => e.number == 2);
    return (kf, vf);
  }

  /// Returns the Dart default value expression for [f], resolving explicit
  /// `[default = ...]` values and closed-enum first-enumerator defaults on
  /// explicit-presence / oneof scalar and enum fields.
  String fieldDefaultExpr(ProtoFieldDescriptor f) {
    if (!f.explicitPresence && !f.isRealOneof) {
      return defaultScalarExpr(f.type);
    }
    final dv = f.defaultValue;
    switch (f.type) {
      case PbType.boolType:
        if (dv == null) return 'false';
        return dv == 'true' ? 'true' : 'false';
      case PbType.floatType:
      case PbType.doubleType:
        if (dv == null) return '0.0';
        return dartDoubleLiteral(parseProtoFloatDefault(dv));
      case PbType.stringType:
        if (dv == null || dv.isEmpty) return "''";
        return escapeDartStringLiteral(dv);
      case PbType.bytesType:
        if (dv == null || dv.isEmpty) return 'Uint8List(0)';
        final raw = unescapeProtoBytesDefault(dv);
        if (raw.isEmpty) return 'Uint8List(0)';
        return 'Uint8List.fromList(<int>[${raw.join(', ')}])';
      case PbType.enumType:
        return resolveProtoEnumDefault(f, enumValues, enumFirstValues)
            .toString();
      case PbType.int32Type:
      case PbType.sint32Type:
      case PbType.sfixed32Type:
      case PbType.uint32Type:
      case PbType.fixed32Type:
      case PbType.int64Type:
      case PbType.sint64Type:
      case PbType.sfixed64Type:
      case PbType.uint64Type:
      case PbType.fixed64Type:
        if (dv == null) return '0';
        return parseProtoIntDefault(f.type, dv).toString();
      default:
        return defaultScalarExpr(f.type);
    }
  }

  String typeOf(String fqn) {
    final ref = typeRegistry[normalizeFqn(fqn)];
    if (ref != null && ref.fileName != currentFile) {
      usedDeps.add(ref.fileName);
    }
    return resolveTypeName(fqn, currentFile, typeRegistry, depAliases);
  }

  String opaqueTypeOf(String fqn) {
    final ref = typeRegistry[normalizeFqn(fqn)];
    if (ref != null && ref.fileName != currentFile) {
      usedDeps.add(ref.fileName);
    }
    return resolveOpaqueTypeName(fqn, currentFile, typeRegistry, depAliases);
  }
}
