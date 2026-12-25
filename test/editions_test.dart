import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:fixnum/fixnum.dart' show Int64;
import 'package:omnibuf/omnibuf.dart';
import 'package:omnibuf/src/codegen.dart';
import 'package:omnibuf/src/descriptor.dart';
import 'package:protobuf/protobuf.dart';
import 'package:test/test.dart';

// ---------------------------------------------------------------------------
// Tier 2 ProtobufOmniBufCodec Editions audit fixtures
// ---------------------------------------------------------------------------

class _AuditStatus extends ProtobufEnum {
  static const _AuditStatus unspecified = _AuditStatus._(0, 'UNSPECIFIED');
  static const _AuditStatus ok = _AuditStatus._(1, 'OK');
  static const List<_AuditStatus> values = <_AuditStatus>[
    _AuditStatus.unspecified,
    _AuditStatus.ok,
  ];
  static final Map<int, _AuditStatus> _byValue =
      ProtobufEnum.initByValue(values);
  static _AuditStatus? valueOf(int value) => _byValue[value];
  const _AuditStatus._(super.v, super.n);
}

class _AuditClosedEnum extends ProtobufEnum {
  static const _AuditClosedEnum firstNonZero =
      _AuditClosedEnum._(10, 'FIRST_NON_ZERO');
  static const _AuditClosedEnum second = _AuditClosedEnum._(20, 'SECOND');
  static const _AuditClosedEnum neg = _AuditClosedEnum._(-5, 'NEG');
  static const List<_AuditClosedEnum> values = <_AuditClosedEnum>[
    _AuditClosedEnum.firstNonZero,
    _AuditClosedEnum.second,
    _AuditClosedEnum.neg,
  ];
  static final Map<int, _AuditClosedEnum> _byValue =
      ProtobufEnum.initByValue(values);
  static _AuditClosedEnum? valueOf(int value) => _byValue[value];
  const _AuditClosedEnum._(super.v, super.n);
}

class _AuditDefaultsAndClosedMsg extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo(
    'AuditDefaultsAndClosedMsg',
    package: const PackageName('omnibuf.editions.audit'),
    createEmptyInstance: create,
  )
    ..oo(0, <int>[16, 17])
    ..a<bool>(1, 'def_bool', PbFieldType.OB, defaultOrMaker: true)
    ..a<int>(2, 'def_i32', PbFieldType.O3, defaultOrMaker: -42)
    ..a<Int64>(3, 'def_i64', PbFieldType.O6, defaultOrMaker: Int64(-9999999999))
    ..a<double>(4, 'def_neg_zero_f64', PbFieldType.OD, defaultOrMaker: -0.0)
    ..a<double>(5, 'def_neg_zero_f32', PbFieldType.OF, defaultOrMaker: -0.0)
    ..a<double>(
      6,
      'def_inf',
      PbFieldType.OD,
      defaultOrMaker: double.infinity,
    )
    ..a<double>(
      7,
      'def_neg_inf',
      PbFieldType.OF,
      defaultOrMaker: double.negativeInfinity,
    )
    ..a<double>(8, 'def_nan', PbFieldType.OD, defaultOrMaker: double.nan)
    ..a<String>(
      9,
      'def_str',
      PbFieldType.OS,
      defaultOrMaker: 'hi\n"world"\t\$x café 🚀',
    )
    ..a<List<int>>(
      10,
      'def_bytes',
      PbFieldType.OY,
      defaultOrMaker: () => <int>[0, 255, 128, 65],
    )
    ..e<_AuditClosedEnum>(
      11,
      'closed_first',
      PbFieldType.OE,
      defaultOrMaker: _AuditClosedEnum.firstNonZero,
      valueOf: _AuditClosedEnum.valueOf,
      enumValues: _AuditClosedEnum.values,
    )
    ..e<_AuditClosedEnum>(
      12,
      'closed_explicit_def',
      PbFieldType.OE,
      defaultOrMaker: _AuditClosedEnum.second,
      valueOf: _AuditClosedEnum.valueOf,
      enumValues: _AuditClosedEnum.values,
    )
    ..pc<_AuditClosedEnum>(
      13,
      'closed_repeated',
      PbFieldType.KE,
      valueOf: _AuditClosedEnum.valueOf,
      enumValues: _AuditClosedEnum.values,
      defaultEnumValue: _AuditClosedEnum.firstNonZero,
    )
    ..m<String, _AuditClosedEnum>(
      14,
      'closed_map',
      keyFieldType: PbFieldType.OS,
      valueFieldType: PbFieldType.OE,
      valueOf: _AuditClosedEnum.valueOf,
      enumValues: _AuditClosedEnum.values,
      defaultEnumValue: _AuditClosedEnum.firstNonZero,
    )
    ..a<double>(15, 'def_f32', PbFieldType.OF, defaultOrMaker: 1.5)
    ..e<_AuditClosedEnum>(
      16,
      'oneof_closed',
      PbFieldType.OE,
      defaultOrMaker: _AuditClosedEnum.firstNonZero,
      valueOf: _AuditClosedEnum.valueOf,
      enumValues: _AuditClosedEnum.values,
    )
    ..a<double>(17, 'oneof_neg_zero', PbFieldType.OD, defaultOrMaker: -0.0)
    ..hasRequiredFields = false;

  _AuditDefaultsAndClosedMsg() : super();
  static _AuditDefaultsAndClosedMsg create() => _AuditDefaultsAndClosedMsg();
  @override
  _AuditDefaultsAndClosedMsg createEmptyInstance() => create();
  @override
  _AuditDefaultsAndClosedMsg clone() =>
      _AuditDefaultsAndClosedMsg()..mergeFromMessage(this);
  @override
  BuilderInfo get info_ => _i;
}

class _AuditChild extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo(
    'AuditChild',
    package: const PackageName('omnibuf.editions.audit'),
    createEmptyInstance: create,
  )
    ..aOS(1, 'label')
    ..a<int>(2, 'num', PbFieldType.O3)
    ..hasRequiredFields = false;

  _AuditChild() : super();
  static _AuditChild create() => _AuditChild();
  @override
  _AuditChild createEmptyInstance() => create();
  @override
  _AuditChild clone() => _AuditChild()..mergeFromMessage(this);
  @override
  BuilderInfo get info_ => _i;
}

class _AuditEditionsMsg extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo(
    'AuditEditionsMsg',
    package: const PackageName('omnibuf.editions.audit'),
    createEmptyInstance: create,
  )
    ..oo(0, <int>[10, 11, 12])
    ..a<int>(1, 'i32', PbFieldType.O3)
    ..a<double>(2, 'f64', PbFieldType.OD)
    ..aOB(3, 'flag')
    ..aOS(4, 'text')
    ..a<List<int>>(5, 'raw', PbFieldType.OY)
    ..e<_AuditStatus>(
      6,
      'status',
      PbFieldType.OE,
      defaultOrMaker: _AuditStatus.unspecified,
      valueOf: _AuditStatus.valueOf,
      enumValues: _AuditStatus.values,
    )
    ..a<_AuditChild>(
      7,
      'delimited_child',
      PbFieldType.OG,
      subBuilder: _AuditChild.create,
    )
    ..pc<_AuditChild>(
      8,
      'delimited_list',
      PbFieldType.PG,
      subBuilder: _AuditChild.create,
    )
    ..p<int>(9, 'expanded_nums', PbFieldType.P3)
    ..a<int>(10, 'choice_int', PbFieldType.O3)
    ..aOS(11, 'choice_str')
    ..aOM<_AuditChild>(12, 'choice_child', subBuilder: _AuditChild.create)
    ..p<int>(13, 'packed_nums', PbFieldType.K3)
    ..a<Int64>(14, 'i64', PbFieldType.O6, defaultOrMaker: Int64.ZERO)
    ..hasRequiredFields = false;

  _AuditEditionsMsg() : super();
  static _AuditEditionsMsg create() => _AuditEditionsMsg();
  @override
  _AuditEditionsMsg createEmptyInstance() => create();
  @override
  _AuditEditionsMsg clone() => _AuditEditionsMsg()..mergeFromMessage(this);
  @override
  BuilderInfo get info_ => _i;
}

// ---------------------------------------------------------------------------
// Helpers for invoking real protoc + plugin + dart analyze/run
// ---------------------------------------------------------------------------

String _repoRoot() => Directory.current.path;

String _createPluginWrapper(Directory tempDir) {
  final dartExe = Platform.resolvedExecutable;
  final pluginScript = '${_repoRoot()}/bin/protoc-gen-omnibuf-dart.dart';
  final wrapper = File('${tempDir.path}/protoc-gen-omnibuf-dart');
  wrapper.writeAsStringSync(
    '#!/bin/sh\nexec "$dartExe" "$pluginScript"\n',
  );
  Process.runSync('chmod', <String>['+x', wrapper.path]);
  return wrapper.path;
}

void _writeTempPackageConfig(Directory tempDir) {
  final srcFile = File('${_repoRoot()}/.dart_tool/package_config.json');
  final decoded =
      jsonDecode(srcFile.readAsStringSync()) as Map<String, Object?>;
  final packages =
      (decoded['packages']! as List<Object?>).cast<Map<String, Object?>>();
  final repoUri = Uri.directory(_repoRoot()).toString();
  for (final pkg in packages) {
    if (pkg['name'] == 'omnibuf') {
      pkg['rootUri'] = repoUri;
    }
  }
  final dstDir = Directory('${tempDir.path}/.dart_tool')
    ..createSync(recursive: true);
  File('${dstDir.path}/package_config.json')
      .writeAsStringSync(jsonEncode(decoded));
  File('${tempDir.path}/pubspec.yaml').writeAsStringSync('''
name: editions_e2e_harness
environment:
  sdk: '>=3.4.0 <4.0.0'
dependencies:
  omnibuf:
    path: '${_repoRoot()}'
''');
  File('${tempDir.path}/analysis_options.yaml').writeAsStringSync(
    File('${_repoRoot()}/analysis_options.yaml').readAsStringSync(),
  );
}

ProcessResult _runProtocPlugin({
  required Directory protoDir,
  required Directory outDir,
  required String pluginPath,
  required List<String> protoFiles,
}) {
  return Process.runSync(
    'protoc',
    <String>[
      '-I${protoDir.path}',
      '--plugin=protoc-gen-omnibuf-dart=$pluginPath',
      '--omnibuf-dart_out=${outDir.path}',
      ...protoFiles,
    ],
  );
}

Map<int, int> _decodeResponseHeaderFields(Uint8List encoded) {
  final out = <int, int>{};
  var pos = 0;
  int readVarint() {
    var result = 0;
    var shift = 0;
    while (pos < encoded.length) {
      final b = encoded[pos++];
      result |= (b & 0x7F) << shift;
      if ((b & 0x80) == 0) return result;
      shift += 7;
    }
    throw StateError('truncated varint');
  }

  while (pos < encoded.length) {
    final tag = readVarint();
    final fnum = tag >> 3;
    final wt = tag & 7;
    if (wt == 0) {
      out[fnum] = readVarint();
    } else if (wt == 2) {
      final len = readVarint();
      pos += len;
    } else {
      throw StateError('unexpected wire type $wt');
    }
  }
  return out;
}

void main() {
  group('Editions Descriptor & Response Negotiation', () {
    test('CodeGeneratorResponse advertises Editions 2023..2026', () {
      final resp = CodeGeneratorResponse();
      expect(resp.supportedFeatures, 3);
      expect(resp.minimumEdition, ProtoEdition.edition2023);
      expect(resp.maximumEdition, ProtoEdition.edition2026);

      final fields = _decodeResponseHeaderFields(resp.encode());
      expect(fields[2], 3); // PROTO3_OPTIONAL | SUPPORTS_EDITIONS
      expect(fields[3], 1000); // EDITION_2023
      expect(fields[4], 1002); // EDITION_2026
    });

    test('rejects unsupported editions cleanly without throwing', () {
      for (final badEdition in <int>[0, 998, 999, 1003, 9999]) {
        final fd = ProtoFileDescriptor()
          ..name = 'bad_$badEdition.proto'
          ..syntax = 'editions'
          ..edition = badEdition;
        final req = CodeGeneratorRequest()
          ..fileToGenerate.add(fd.name)
          ..protoFiles.add(fd);

        final resp = generateOmniBufDart(req);
        expect(resp.error, contains('unsupported protobuf edition'));
        expect(resp.error, contains('$badEdition'));
        expect(resp.files, isEmpty);
      }
    });

    test(
        'resolveEditions is idempotent and preserves syntax, edition, and type',
        () {
      final fd = ProtoFileDescriptor()
        ..name = 'idem.proto'
        ..packageName = 'demo'
        ..syntax = 'editions'
        ..edition = ProtoEdition.edition2026;
      final child = ProtoMessageDescriptor()..name = 'Child';
      final parent = ProtoMessageDescriptor()..name = 'Parent';
      parent.fields.addAll(<ProtoFieldDescriptor>[
        ProtoFieldDescriptor()
          ..name = 'count'
          ..number = 1
          ..label = 1
          ..type = 5,
        ProtoFieldDescriptor()
          ..name = 'delimited_child'
          ..number = 2
          ..label = 1
          ..type = 10 // TYPE_GROUP for Editions DELIMITED
          ..typeName = '.demo.Child',
      ]);
      fd.messages.addAll(<ProtoMessageDescriptor>[child, parent]);

      resolveEditions(fd);
      resolveEditions(fd); // Second call must not fail or lose edition info.

      expect(fd.syntax, 'editions');
      expect(fd.edition, ProtoEdition.edition2026);
      expect(parent.fields[0].explicitPresence, isTrue);
      expect(parent.fields[1].type, 10);
      expect(parent.fields[1].isDelimitedMessage, isTrue);
      expect(parent.fields[1].explicitPresence, isFalse);
    });

    test(
        'inherits features across file -> message -> nested message -> oneof -> field and file -> message -> enum',
        () {
      // File sets IMPLICIT; Outer overrides EXPLICIT; Inner inherits EXPLICIT;
      // field overrides IMPLICIT.
      final fd = ProtoFileDescriptor()
        ..name = 'inherit.proto'
        ..packageName = 'demo'
        ..syntax = 'editions'
        ..edition = ProtoEdition.edition2024
        ..features = <int, int>{
          ProtoFeature.fieldPresence: ProtoFeature.fieldPresenceImplicit,
        };

      final inner = ProtoMessageDescriptor()..name = 'Inner';
      inner.fields.addAll(<ProtoFieldDescriptor>[
        ProtoFieldDescriptor()
          ..name = 'inherited_explicit'
          ..number = 1
          ..label = 1
          ..type = 5,
        ProtoFieldDescriptor()
          ..name = 'overridden_implicit'
          ..number = 2
          ..label = 1
          ..type = 5
          ..features = <int, int>{
            ProtoFeature.fieldPresence: ProtoFeature.fieldPresenceImplicit,
          },
      ]);

      final outer = ProtoMessageDescriptor()
        ..name = 'Outer'
        ..features = <int, int>{
          ProtoFeature.fieldPresence: ProtoFeature.fieldPresenceExplicit,
        };
      outer.nestedTypes.add(inner);
      outer.fields.add(
        ProtoFieldDescriptor()
          ..name = 'outer_explicit'
          ..number = 1
          ..label = 1
          ..type = 5,
      );
      fd.messages.add(outer);

      resolveEditions(fd);
      expect(outer.fields[0].explicitPresence, isTrue);
      expect(inner.fields[0].explicitPresence, isTrue);
      expect(inner.fields[1].explicitPresence, isFalse);

      // Oneof feature inheritance: OneofOptions sets utf8_validation = NONE -> rejected.
      final oneofBad = ProtoFileDescriptor()
        ..name = 'oneof_inherit.proto'
        ..packageName = 'demo'
        ..syntax = 'editions'
        ..edition = ProtoEdition.edition2023;
      final om = ProtoMessageDescriptor()..name = 'OneofMsg';
      om.oneofs.add(
        ProtoOneofDescriptor()
          ..name = 'choice'
          ..features = <int, int>{
            ProtoFeature.utf8Validation: ProtoFeature.utf8ValidationNone,
          },
      );
      om.fields.add(
        ProtoFieldDescriptor()
          ..name = 'raw_str'
          ..number = 1
          ..label = 1
          ..type = 9
          ..oneofIndex = 0,
      );
      oneofBad.messages.add(om);
      final resp1 = generateOmniBufDart(
        CodeGeneratorRequest()
          ..fileToGenerate.add(oneofBad.name)
          ..protoFiles.add(oneofBad),
      );
      expect(resp1.error, contains('UTF-8 NONE'));

      // Message -> Enum inheritance: message sets enum_type = CLOSED -> accepted
      // and defaults to first declared enumerator (non-zero).
      final enumClosed = ProtoFileDescriptor()
        ..name = 'msg_enum_inherit.proto'
        ..packageName = 'demo'
        ..syntax = 'editions'
        ..edition = ProtoEdition.edition2023;
      final em = ProtoMessageDescriptor()
        ..name = 'Holder'
        ..features = <int, int>{
          ProtoFeature.enumType: ProtoFeature.enumTypeClosed,
        };
      em.enumTypes.add(
        ProtoEnumDescriptor()
          ..name = 'NestedClosed'
          ..values.add(('FIRST', 7))
          ..values.add(('SECOND', 8)),
      );
      em.fields.add(
        ProtoFieldDescriptor()
          ..name = 'val'
          ..number = 1
          ..label = 1
          ..type = 14
          ..typeName = '.demo.Holder.NestedClosed',
      );
      enumClosed.messages.add(em);
      final closedMap = collectEnumClosedMap(<ProtoFileDescriptor>[enumClosed]);
      expect(closedMap['.demo.Holder.NestedClosed'], isTrue);
      final resp2 = generateOmniBufDart(
        CodeGeneratorRequest()
          ..fileToGenerate.add(enumClosed.name)
          ..protoFiles.add(enumClosed),
      );
      expect(resp2.error, isEmpty);
      expect(resp2.files.single.content, contains('_val = val ?? 7'));
    });
  });

  group('Real E2E protoc 36.2 + Plugin + Analyze + Execute (2023/2024/2026)',
      () {
    late Directory tempDir;
    late Directory protoDir;
    late Directory genDir;
    late String pluginPath;

    setUpAll(() {
      tempDir = Directory.systemTemp.createTempSync('omnibuf_dart_editions_');
      protoDir = Directory('${tempDir.path}/proto')..createSync();
      genDir = Directory('${tempDir.path}/lib/gen')
        ..createSync(recursive: true);
      pluginPath = _createPluginWrapper(tempDir);
      _writeTempPackageConfig(tempDir);
    });

    tearDownAll(() {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    test('generates, analyzes, and executes Editions 2023, 2024, and 2026 code',
        () {
      File('${protoDir.path}/editions_2023.proto').writeAsStringSync(r'''
edition = "2023";
package test.e2023;

import "google/protobuf/descriptor.proto";

extend google.protobuf.MessageOptions {
  string custom_note = 50001;
}

enum Status {
  STATUS_UNSPECIFIED = 0;
  STATUS_ACTIVE = 1;
  STATUS_PAUSED = 2;
}

message Child {
  option features.json_format = LEGACY_BEST_EFFORT;
  string label = 1;
  int32 weight = 2;
}

message AllEditions2023 {
  option (custom_note) = "allowed option extension";

  int32 i32 = 1 [default = 0];
  int64 i64 = 2;
  uint32 u32 = 3;
  double f64 = 4 [default = 0.0];
  bool flag = 5 [default = false];
  string text = 6 [default = ""];
  bytes raw = 7 [default = ""];
  Status status = 8 [default = STATUS_UNSPECIFIED];

  int32 implicit_num = 9 [features.field_presence = IMPLICIT];

  repeated int32 packed_nums = 10 [features.repeated_field_encoding = PACKED];
  repeated int32 expanded_nums = 11 [features.repeated_field_encoding = EXPANDED];
  repeated Child children = 12;

  map<string, int32> scores = 13;
  map<string, Child> child_map = 14;

  Child length_child = 15 [features.message_encoding = LENGTH_PREFIXED];
  Child delimited_child = 16 [features.message_encoding = DELIMITED];
  repeated Child delimited_children = 17 [features.message_encoding = DELIMITED];

  oneof choice {
    int32 choice_int = 18;
    bool choice_bool = 19;
    string choice_str = 20;
    bytes choice_bytes = 21;
    Child choice_child = 22;
    Child choice_delimited = 23 [features.message_encoding = DELIMITED];
  }
}
''');

      File('${protoDir.path}/editions_2024.proto').writeAsStringSync(r'''
edition = "2024";
package test.e2024;

option features.field_presence = IMPLICIT;
option features.enforce_naming_style = STYLE2024;
option features.default_symbol_visibility = EXPORT_TOP_LEVEL;

message ImplicitContainer {
  int32 implicit_a = 1;
  int32 explicit_b = 2 [features.field_presence = EXPLICIT];
  oneof u {
    int32 u_zero = 3;
    string u_empty = 4;
  }
}

message NestedContainer {
  option features.json_format = LEGACY_BEST_EFFORT;

  message Inner {
    int32 inherited_implicit = 1;
    int32 overridden_explicit = 2 [features.field_presence = EXPLICIT];
  }

  int32 explicit_c = 1 [features.field_presence = EXPLICIT];
  int32 implicit_d = 2;
  Inner inner = 3;
}
''');

      File('${protoDir.path}/editions_2026.proto').writeAsStringSync(r'''
edition = "2026";
package test.e2026;

option features.default_symbol_visibility = STRICT;
option features.enforce_naming_style = STYLE2026;

export enum Kind {
  KIND_UNSPECIFIED = 0;
  KIND_ALPHA = 1;
}

export message Item {
  option features.enforce_proto_limits = PROTO_LIMITS2026;
  string name = 1;
  int32 count = 2;
}

export message Envelope {
  option features.enforce_proto_limits = PROTO_LIMITS2026;
  int32 code = 1;
  Kind kind = 2;
  Item delimited_item = 3 [features.message_encoding = DELIMITED];
  repeated Item delimited_items = 4 [features.message_encoding = DELIMITED];
  oneof body {
    option features.enforce_proto_limits = PROTO_LIMITS2026;
    int32 num = 5;
    bool ok = 6;
    Item item = 7;
  }
}
''');

      final protocRes = _runProtocPlugin(
        protoDir: protoDir,
        outDir: genDir,
        pluginPath: pluginPath,
        protoFiles: <String>[
          'editions_2023.proto',
          'editions_2024.proto',
          'editions_2026.proto',
        ],
      );
      expect(
        protocRes.exitCode,
        0,
        reason:
            'protoc failed:\nstdout: ${protocRes.stdout}\nstderr: ${protocRes.stderr}',
      );

      expect(File('${genDir.path}/editions_2023.omnibuf.dart').existsSync(),
          isTrue);
      expect(File('${genDir.path}/editions_2024.omnibuf.dart').existsSync(),
          isTrue);
      expect(File('${genDir.path}/editions_2026.omnibuf.dart').existsSync(),
          isTrue);

      // Write an executable Dart harness exercising all generated classes.
      final harness = File('${tempDir.path}/verify_editions.dart');
      harness.writeAsStringSync(r'''
import 'dart:typed_data';

import 'package:omnibuf/omnibuf.dart' as ob;

import 'lib/gen/editions_2023.omnibuf.dart' as e23;
import 'lib/gen/editions_2024.omnibuf.dart' as e24;
import 'lib/gen/editions_2026.omnibuf.dart' as e26;

void check(bool cond, String msg) {
  if (!cond) throw StateError('FAIL: $msg');
}

void main() {
  // 1. Editions 2023: absent vs explicit zero/false/empty/enum(0)
  final absent = e23.AllEditions2023();
  check(absent.encode().isEmpty, 'absent message must encode to empty bytes');
  check(!absent.has_i32 && !absent.has_f64 && !absent.has_flag, 'absent flags');
  check(!absent.has_text && !absent.has_raw && !absent.has_status, 'absent fields');
  check(absent.which_choice == 0, 'absent oneof must be 0');

  final zeroPresent = e23.AllEditions2023(
    i32: 0,
    i64: 0,
    u32: 0,
    f64: 0.0,
    flag: false,
    text: '',
    raw: Uint8List(0),
    status: e23.Status.STATUS_UNSPECIFIED,
    implicitNum: 0,
  );
  check(zeroPresent.has_i32 && zeroPresent.i32 == 0, 'explicit zero i32');
  check(zeroPresent.has_f64 && zeroPresent.f64 == 0.0, 'explicit zero f64');
  check(zeroPresent.has_flag && !zeroPresent.flag, 'explicit false flag');
  check(zeroPresent.has_text && zeroPresent.text.isEmpty, 'explicit empty text');
  check(zeroPresent.has_raw && zeroPresent.raw.isEmpty, 'explicit empty raw');
  check(zeroPresent.has_status && zeroPresent.status == 0, 'explicit enum 0');
  check(absent != zeroPresent, 'absent must not equal present-zero');

  // Verify individual field equality distinguishes absent vs present-zero.
  check(e23.AllEditions2023() != e23.AllEditions2023(i32: 0), 'eq i32');
  check(e23.AllEditions2023() != e23.AllEditions2023(f64: 0.0), 'eq f64');
  check(e23.AllEditions2023() != e23.AllEditions2023(flag: false), 'eq flag');
  check(e23.AllEditions2023() != e23.AllEditions2023(text: ''), 'eq text');
  check(
    e23.AllEditions2023() != e23.AllEditions2023(raw: Uint8List(0)),
    'eq raw',
  );
  check(e23.AllEditions2023() != e23.AllEditions2023(status: 0), 'eq status');

  final zeroWire = zeroPresent.encode();
  check(zeroWire.isNotEmpty, 'present-zero wire bytes must be non-empty');
  // Verify flag=false encoded using WireType.boolFalse (field 5).
  check(
    ob.findLastBoolField(zeroWire, 5) == ob.WireType.boolFalse,
    'flag=false must encode with WireType.boolFalse',
  );
  // Implicit field 9 with value 0 must be omitted on wire.
  check(
    ob.findLastField(zeroWire, 9) == null,
    'implicit field with value 0 must be omitted on wire',
  );

  final decodedZero = e23.AllEditions2023.decode(zeroWire);
  check(decodedZero == zeroPresent, 'round-trip present-zero equality');
  check(decodedZero.hashCode == zeroPresent.hashCode, 'round-trip hashCode');
  check(decodedZero.has_i32 && decodedZero.has_flag && !decodedZero.flag, 'decoded has_flag');
  check(decodedZero.has_text && decodedZero.has_raw && decodedZero.has_status, 'decoded has_*');

  decodedZero.clear_i32();
  check(!decodedZero.has_i32 && decodedZero != zeroPresent, 'clear_i32');
  decodedZero.reset();
  check(decodedZero == absent, 'reset restores absent equality');

  // 2. Open enum unknown value, repeated PACKED/EXPANDED, maps, DELIMITED
  final full = e23.AllEditions2023(
    i32: -42,
    status: 999, // unknown open enum value preserved
    implicitNum: 7,
    packedNums: <int>[1, -2, 3],
    expandedNums: <int>[10, 20],
    children: <e23.Child>[e23.Child(label: 'c1', weight: 1)],
    scores: <String, int>{'a': 1, 'b': -2},
    childMap: <String, e23.Child>{'k': e23.Child(label: 'mk', weight: 5)},
    lengthChild: e23.Child(label: 'len', weight: 11),
    delimitedChild: e23.Child(label: 'del', weight: 22),
    delimitedChildren: <e23.Child>[
      e23.Child(label: 'd0', weight: 0),
      e23.Child(label: 'd1', weight: 1),
    ],
  );
  final fullWire = full.encode();
  final fullDecoded = e23.AllEditions2023.decode(fullWire);
  check(fullDecoded == full, 'full 2023 round-trip equality');
  check(fullDecoded.status == 999, 'open enum unknown integer preserved');
  check(fullDecoded.packedNums.length == 3, 'packedNums');
  check(fullDecoded.expandedNums.length == 2, 'expandedNums');
  check(fullDecoded.delimitedChild?.label == 'del', 'delimited child');
  check(fullDecoded.delimitedChildren.length == 2, 'delimited children');
  check(fullDecoded.delimitedChildren[0].has_weight, 'delimited child explicit 0');
  check(fullDecoded.childMap['k']?.weight == 5, 'childMap');

  // Verify Opaque reads absent, present-zero, unknown enum, DELIMITED, maps
  final opAbsent = e23.OpaqueAllEditions2023(Uint8List(0));
  check(!opAbsent.has_i32 && !opAbsent.has_flag && !opAbsent.has_text, 'opAbsent');
  final opZero = e23.OpaqueAllEditions2023(zeroWire);
  check(opZero.has_i32 && opZero.i32 == 0, 'opZero i32');
  check(opZero.has_f64 && opZero.f64 == 0.0, 'opZero f64');
  check(opZero.has_flag && !opZero.flag, 'opZero flag');
  check(opZero.has_text && opZero.text.isEmpty, 'opZero text');
  check(opZero.has_raw && opZero.raw.isEmpty, 'opZero raw');
  check(opZero.has_status && opZero.status == 0, 'opZero status');

  // Opaque has_* must ignore mismatched wire types on the wire!
  final badWtWriter = ob.OmniBufWriter();
  badWtWriter.writeTag(1, ob.WireType.string); // field 1 expects sint, not string
  badWtWriter.writeString('wrong');
  badWtWriter.writeTag(5, ob.WireType.uint); // field 5 expects bool, not uint
  badWtWriter.writeVarint(1);
  final opBadWt = e23.OpaqueAllEditions2023(badWtWriter.toBytes());
  check(!opBadWt.has_i32 && opBadWt.i32 == 0, 'mismatched wt has_i32 false');
  check(!opBadWt.has_flag && !opBadWt.flag, 'mismatched wt has_flag false');

  // Opaque mutations: set explicit zero/false/empty and clear_*
  opAbsent.i32 = 0;
  opAbsent.flag = false;
  opAbsent.text = '';
  opAbsent.raw = Uint8List(0);
  check(opAbsent.has_i32 && opAbsent.has_flag && opAbsent.has_text && opAbsent.has_raw, 'op set zero');
  final splicedZero = opAbsent.marshalAppend();
  final decSplicedZero = e23.AllEditions2023.decode(splicedZero);
  check(decSplicedZero.has_i32 && decSplicedZero.i32 == 0, 'spliced i32 0');
  check(decSplicedZero.has_flag && !decSplicedZero.flag, 'spliced flag false');
  check(decSplicedZero.has_text && decSplicedZero.text.isEmpty, 'spliced text empty');
  check(decSplicedZero.has_raw && decSplicedZero.raw.isEmpty, 'spliced raw empty');

  opZero.clear_flag();
  opZero.clear_i32();
  check(!opZero.has_flag && !opZero.has_i32, 'op clear_*');
  final clearedDec = e23.AllEditions2023.decode(opZero.marshalAppend());
  check(!clearedDec.has_flag && !clearedDec.has_i32 && clearedDec.has_text, 'spliced clear_*');

  final opFull = e23.OpaqueAllEditions2023(fullWire);
  check(opFull.status == 999, 'op open enum 999');
  check(opFull.delimitedChildOpaque?.label == 'del', 'op delimitedChildOpaque');
  check(opFull.delimitedChildren.length == 2, 'op delimitedChildren');

  // 3. Oneof: Eager & Opaque (including zero/false/empty, message, DELIMITED)
  final oneofMsg = e23.AllEditions2023();
  oneofMsg.choiceInt = 0;
  check(oneofMsg.which_choice == 18 && oneofMsg.has_choiceInt && oneofMsg.choiceInt == 0, 'oneof zero');
  check(oneofMsg != e23.AllEditions2023(), 'oneof unset != active zero');
  final oneofZeroRoundTrip = e23.AllEditions2023.decode(oneofMsg.encode());
  check(oneofZeroRoundTrip == oneofMsg && oneofZeroRoundTrip.which_choice == 18, 'oneof zero roundtrip');

  oneofMsg.choiceBool = false;
  check(oneofMsg.which_choice == 19 && !oneofMsg.has_choiceInt && oneofMsg.has_choiceBool && !oneofMsg.choiceBool, 'switch to false');
  check(e23.AllEditions2023.decode(oneofMsg.encode()) == oneofMsg, 'oneof false roundtrip');

  oneofMsg.choiceStr = '';
  check(oneofMsg.which_choice == 20 && !oneofMsg.has_choiceBool && oneofMsg.has_choiceStr, 'switch to empty str');
  check(e23.AllEditions2023.decode(oneofMsg.encode()) == oneofMsg, 'oneof empty str roundtrip');

  oneofMsg.choiceBytes = Uint8List(0);
  check(oneofMsg.which_choice == 21 && !oneofMsg.has_choiceStr && oneofMsg.has_choiceBytes, 'switch to empty bytes');
  check(e23.AllEditions2023.decode(oneofMsg.encode()) == oneofMsg, 'oneof empty bytes roundtrip');

  oneofMsg.choiceChild = e23.Child(label: 'in-oneof');
  check(oneofMsg.which_choice == 22 && !oneofMsg.has_choiceBytes && oneofMsg.has_choiceChild, 'switch to child');
  check(e23.AllEditions2023.decode(oneofMsg.encode()) == oneofMsg, 'oneof child roundtrip');

  oneofMsg.choiceDelimited = e23.Child(label: 'del-oneof', weight: 3);
  check(oneofMsg.which_choice == 23 && !oneofMsg.has_choiceChild && oneofMsg.choiceChild == null && oneofMsg.has_choiceDelimited, 'switch to delimited child');
  check(e23.AllEditions2023.decode(oneofMsg.encode()) == oneofMsg, 'oneof delimited roundtrip');

  // Clearing inactive branch is a no-op; clearing active branch resets to 0.
  oneofMsg.clear_choiceInt();
  check(oneofMsg.which_choice == 23 && oneofMsg.has_choiceDelimited, 'clear inactive no-op');
  oneofMsg.clear_choiceDelimited();
  check(oneofMsg.which_choice == 0 && !oneofMsg.has_choiceDelimited && oneofMsg.choiceDelimited == null, 'clear active');

  // Multi-sibling wire bytes: last sibling wins, submsg does NOT merge across intervening sibling.
  final multiW = ob.OmniBufWriter();
  // choiceChild (22) with label='stale', weight=99
  final staleChild = e23.Child(label: 'stale', weight: 99).encode();
  multiW.writeTag(22, ob.WireType.subMsg);
  multiW.writeVarint(staleChild.length);
  multiW.writeRawBytes(staleChild);
  // choiceInt (18) = 77
  multiW.writeTag(18, ob.WireType.sint);
  multiW.writeSint32(77);
  // choiceChild (22) with only label='fresh' (weight absent!)
  final freshChild = e23.Child(label: 'fresh').encode();
  multiW.writeTag(22, ob.WireType.subMsg);
  multiW.writeVarint(freshChild.length);
  multiW.writeRawBytes(freshChild);
  final multiWire = multiW.toBytes();

  final multiEager = e23.AllEditions2023.decode(multiWire);
  check(multiEager.which_choice == 22, 'multi eager last wins');
  check(!multiEager.has_choiceInt && multiEager.choiceInt == 0, 'multi eager cleared int');
  check(multiEager.choiceChild?.label == 'fresh' && !(multiEager.choiceChild?.has_weight ?? true), 'multi eager fresh child');

  final multiOp = e23.OpaqueAllEditions2023(multiWire);
  check(multiOp.which_choice == 22 && multiOp.has_choiceChild && !multiOp.has_choiceInt, 'multi op which');
  check(multiOp.choiceInt == 0, 'multi op superseded int returns default');
  check(multiOp.choiceChild?.label == 'fresh' && !(multiOp.choiceChild?.has_weight ?? true), 'multi op fresh child');

  // Opaque oneof clear inactive no-op, clear active strips ALL siblings (no resurrection!)
  multiOp.clear_choiceInt();
  check(multiOp.which_choice == 22, 'op clear inactive no-op');
  multiOp.clear_choiceChild();
  check(multiOp.which_choice == 0 && !multiOp.has_choiceChild && !multiOp.has_choiceInt, 'op clear active no resurrection');
  check(multiOp.marshalAppend().isEmpty, 'op clear active strips all siblings');

  // Opaque oneof branch switch strips previous siblings on splice
  final switchOp = e23.OpaqueAllEditions2023(multiWire);
  switchOp.choiceBool = false;
  check(switchOp.which_choice == 19 && switchOp.has_choiceBool && !switchOp.choiceBool, 'op switch to bool false');
  check(!switchOp.has_choiceChild && switchOp.choiceChild == null, 'op switch clears child');
  final switchedWire = switchOp.marshalAppend();
  final switchedDec = e23.AllEditions2023.decode(switchedWire);
  check(switchedDec.which_choice == 19 && switchedDec.has_choiceBool && !switchedDec.choiceBool && !switchedDec.has_choiceChild, 'op switch spliced roundtrip');

  // 4. Editions 2024: file IMPLICIT + field EXPLICIT overrides + oneof always explicit
  final imp = e24.ImplicitContainer(implicitA: 0, explicitB: 0, uZero: 0);
  final impWire = imp.encode();
  check(ob.findLastField(impWire, 1) == null, '2024 file IMPLICIT omits 0');
  check(ob.findLastField(impWire, 2) != null, '2024 field EXPLICIT encodes 0');
  check(ob.findLastField(impWire, 3) != null, '2024 oneof encodes 0 even in IMPLICIT file');
  final impDec = e24.ImplicitContainer.decode(impWire);
  check(impDec.has_explicitB && impDec.explicitB == 0, '2024 explicitB roundtrip');
  check(impDec.which_u == 3 && impDec.has_uZero && impDec.uZero == 0, '2024 oneof roundtrip');

  final nestedCont = e24.NestedContainer(
    explicitC: 0,
    implicitD: 0,
    inner: e24.NestedContainer_Inner(inheritedImplicit: 0, overriddenExplicit: 0),
  );
  final nestedContWire = nestedCont.encode();
  check(ob.findLastField(nestedContWire, 1) != null, '2024 field EXPLICIT encodes 0');
  check(ob.findLastField(nestedContWire, 2) == null, '2024 file IMPLICIT omits 0');
  final nestedContDec = e24.NestedContainer.decode(nestedContWire);
  check(nestedContDec.has_explicitC && nestedContDec.explicitC == 0, '2024 explicitC');
  check(nestedContDec.inner!.has_overriddenExplicit && nestedContDec.inner!.overriddenExplicit == 0, '2024 nested field EXPLICIT');
  final innerWire = nestedCont.inner!.encode();
  check(ob.findLastField(innerWire, 1) == null, '2024 inner field 1 IMPLICIT');
  check(ob.findLastField(innerWire, 2) != null, '2024 inner field 2 EXPLICIT');

  // 5. Editions 2026: STRICT visibility, STYLE2026, PROTO_LIMITS2026, DELIMITED, open enum, oneof
  final env = e26.Envelope(
    code: 0,
    kind: 555,
    delimitedItem: e26.Item(name: 'root', count: 0),
    delimitedItems: <e26.Item>[e26.Item(name: 'a', count: 1)],
    ok: false,
  );
  final envWire = env.encode();
  final envDec = e26.Envelope.decode(envWire);
  check(envDec == env, '2026 Envelope round-trip');
  check(envDec.has_code && envDec.code == 0, '2026 explicit code 0');
  check(envDec.has_kind && envDec.kind == 555, '2026 open enum 555');
  check(envDec.delimitedItem!.has_count && envDec.delimitedItem!.count == 0, '2026 delimited child explicit 0');
  check(envDec.which_body == 6 && envDec.has_ok && !envDec.ok, '2026 oneof bool false');

  final opEnv = e26.OpaqueEnvelope(envWire);
  check(opEnv.has_code && opEnv.code == 0, '2026 op code');
  check(opEnv.kind == 555, '2026 op kind');
  check(opEnv.delimitedItemOpaque?.name == 'root', '2026 op delimitedItemOpaque');
  check(opEnv.which_body == 6 && opEnv.has_ok && !opEnv.ok, '2026 op oneof');
  opEnv.setItemOpaque(e26.OpaqueItem(e26.Item(name: 'patched', count: 9).encode()));
  check(opEnv.which_body == 7 && opEnv.has_item && !opEnv.has_ok, '2026 op setItemOpaque');
  final envPatched = e26.Envelope.decode(opEnv.marshalAppend());
  check(envPatched.which_body == 7 && envPatched.item?.name == 'patched' && !envPatched.has_ok, '2026 op spliced');

  print('ALL_EDITIONS_E2E_PASSED');
}
''');

      // Run dart analyze --fatal-infos on the generated code + harness!
      final analyzeRes = Process.runSync(
        Platform.resolvedExecutable,
        <String>['analyze', '--fatal-infos', tempDir.path],
      );
      expect(
        analyzeRes.exitCode,
        0,
        reason:
            'dart analyze failed:\n${analyzeRes.stdout}\n${analyzeRes.stderr}',
      );

      // Execute the compiled Dart verification harness!
      final runRes = Process.runSync(
        Platform.resolvedExecutable,
        <String>['run', harness.path],
        workingDirectory: tempDir.path,
      );
      expect(
        runRes.exitCode,
        0,
        reason:
            'harness failed:\nstdout: ${runRes.stdout}\nstderr: ${runRes.stderr}',
      );
      expect(runRes.stdout as String, contains('ALL_EDITIONS_E2E_PASSED'));
    });

    test(
        'supports CLOSED enums and non-zero defaults (including -0.0, inf, -inf, nan, escapes, raw bytes) end-to-end',
        () {
      final dcDir = Directory('${tempDir.path}/defaults_closed')..createSync();
      final dcProtoDir = Directory('${dcDir.path}/proto')..createSync();
      final dcGenDir = Directory('${dcDir.path}/lib/gen')
        ..createSync(recursive: true);
      _writeTempPackageConfig(dcDir);

      // Imported proto2 closed enum with non-zero first enumerator
      File('${dcProtoDir.path}/legacy_closed.proto').writeAsStringSync(r'''
syntax = "proto2";
package test.legacy;

enum LegacyCode {
  LEGACY_CODE_OK = 100;
  LEGACY_CODE_ERR = 200;
}
''');

      // Imported Editions 2023 closed enums (one negative-first, one zero-first for maps)
      File('${dcProtoDir.path}/editions_closed.proto').writeAsStringSync(r'''
edition = "2023";
package test.eclosed;

option features.enum_type = CLOSED;

enum SignedClosed {
  SIGNED_CLOSED_NEG = -5;
  SIGNED_CLOSED_ZERO = 0;
  SIGNED_CLOSED_POS = 5;
}

enum MapClosed {
  MAP_CLOSED_ZERO = 0;
  MAP_CLOSED_ONE = 1;
}
''');

      // Main Editions 2023 proto exercising local, nested, imported CLOSED enums
      // and all scalar/enum non-zero [default = ...] values.
      File('${dcProtoDir.path}/defaults_and_closed.proto')
          .writeAsStringSync(r'''
edition = "2023";
package test.dc;

import "legacy_closed.proto";
import "editions_closed.proto";

enum LocalClosed {
  option features.enum_type = CLOSED;
  LOCAL_CLOSED_FIRST = 1;
  LOCAL_CLOSED_SECOND = 2;
  LOCAL_CLOSED_THIRD = 3;
}

enum LocalClosedZeroFirst {
  option features.enum_type = CLOSED;
  LOCAL_CLOSED_ZERO_FIRST_ZERO = 0;
  LOCAL_CLOSED_ZERO_FIRST_ONE = 1;
}

enum OpenStatus {
  OPEN_STATUS_UNSPECIFIED = 0;
  OPEN_STATUS_READY = 4;
}

message DefaultsAndClosed {
  enum NestedClosed {
    option features.enum_type = CLOSED;
    NESTED_CLOSED_ALPHA = 7;
    NESTED_CLOSED_BETA = 8;
  }

  // Scalar non-zero defaults
  bool def_bool = 1 [default = true];
  int32 def_i32 = 2 [default = -42];
  sint32 def_s32 = 3 [default = -100];
  sfixed32 def_sf32 = 4 [default = -2147483648];
  uint32 def_u32 = 5 [default = 4294967295];
  fixed32 def_f32_int = 6 [default = 123456];
  int64 def_i64 = 7 [default = -9223372036854775808];
  sint64 def_s64 = 8 [default = 9223372036854775807];
  sfixed64 def_sf64 = 9 [default = -9999999999];
  uint64 def_u64 = 10 [default = 18446744073709551615];
  fixed64 def_f64_int = 11 [default = 9223372036854775808];

  // Float/double special defaults: -0.0, inf, -inf, nan, normal
  double def_neg_zero_d = 12 [default = -0.0];
  float def_neg_zero_f = 13 [default = -0.0];
  double def_inf_d = 14 [default = inf];
  double def_neg_inf_d = 15 [default = -inf];
  double def_nan_d = 16 [default = nan];
  float def_inf_f = 17 [default = inf];
  float def_neg_inf_f = 18 [default = -inf];
  float def_nan_f = 19 [default = nan];
  double def_pi = 20 [default = 3.14159];
  float def_half = 21 [default = -2.5];

  // Escaped string (newlines, quotes, backslash, $var, NUL, UTF-8, emoji)
  string def_str = 22 [default = "line1\nline2\t\"q\" 's' \\ $var \000 café 🚀"];

  // C-escaped raw bytes (NUL, high bytes, ASCII, control escapes)
  bytes def_bytes = 23 [default = "\000\001\377\200\xabABC\n\\\'\"\a\b\f\r\t\v"];

  // Closed enums (local, nested, imported Editions, imported proto2)
  LocalClosed local_closed = 24;
  LocalClosed local_closed_explicit_def = 25 [default = LOCAL_CLOSED_THIRD];
  NestedClosed nested_closed = 26;
  test.eclosed.SignedClosed imported_editions_closed = 27;
  test.legacy.LegacyCode imported_proto2_closed = 28;
  OpenStatus open_explicit_def = 29 [default = OPEN_STATUS_READY];

  // Repeated & map closed enums
  repeated LocalClosed repeated_closed = 30;
  repeated test.legacy.LegacyCode repeated_legacy = 31;
  map<string, LocalClosedZeroFirst> map_local_closed = 32;
  map<string, test.eclosed.MapClosed> map_imported_closed = 33;

  // Oneof with non-zero defaults & closed enum
  oneof u {
    bool u_bool = 34 [default = true];
    double u_neg_zero = 35 [default = -0.0];
    double u_nan = 36 [default = nan];
    string u_str = 37 [default = "oneof$def"];
    bytes u_bytes = 38 [default = "\000\377"];
    LocalClosed u_closed = 39;
    LocalClosed u_closed_def = 40 [default = LOCAL_CLOSED_SECOND];
  }
}
''');

      final protocRes = _runProtocPlugin(
        protoDir: dcProtoDir,
        outDir: dcGenDir,
        pluginPath: pluginPath,
        protoFiles: <String>[
          'legacy_closed.proto',
          'editions_closed.proto',
          'defaults_and_closed.proto',
        ],
      );
      expect(
        protocRes.exitCode,
        0,
        reason:
            'protoc failed:\nstdout: ${protocRes.stdout}\nstderr: ${protocRes.stderr}',
      );

      final harness = File('${dcDir.path}/verify_dc.dart');
      harness.writeAsStringSync(r'''
import 'dart:typed_data';

import 'package:omnibuf/omnibuf.dart' as ob;

import 'lib/gen/defaults_and_closed.omnibuf.dart' as dc;
import 'lib/gen/editions_closed.omnibuf.dart' as ec;
import 'lib/gen/legacy_closed.omnibuf.dart' as lc;

void check(bool cond, String msg) {
  if (!cond) throw StateError('FAIL: $msg');
}

void main() {
  final expectedBytes = Uint8List.fromList(<int>[
    0x00, 0x01, 0xFF, 0x80, 0xAB, 0x41, 0x42, 0x43,
    0x0A, 0x5C, 0x27, 0x22, 0x07, 0x08, 0x0C, 0x0D, 0x09, 0x0B,
  ]);
  const expectedStr = 'line1\nline2\t"q" \'s\' \\ \$var \x00 caf\u00e9 \u{1f680}';

  // 1. Absent message resolves every field to its declared default & encodes empty.
  final absent = dc.DefaultsAndClosed();
  check(absent.encode().isEmpty, 'absent must encode empty');
  check(absent == dc.DefaultsAndClosed(), 'absent == absent even with nan/oneof nan defaults');
  check(absent.hashCode == dc.DefaultsAndClosed().hashCode, 'absent hashCode');

  check(!absent.has_defBool && absent.defBool == true, 'defBool');
  check(!absent.has_defI32 && absent.defI32 == -42, 'defI32');
  check(!absent.has_defS32 && absent.defS32 == -100, 'defS32');
  check(!absent.has_defSf32 && absent.defSf32 == -2147483648, 'defSf32');
  check(!absent.has_defU32 && absent.defU32 == 4294967295, 'defU32');
  check(!absent.has_defF32Int && absent.defF32Int == 123456, 'defF32Int');
  check(!absent.has_defI64 && absent.defI64 == -9223372036854775808, 'defI64');
  check(!absent.has_defS64 && absent.defS64 == 9223372036854775807, 'defS64');
  check(!absent.has_defSf64 && absent.defSf64 == -9999999999, 'defSf64');
  check(!absent.has_defU64 && absent.defU64 == -1, 'defU64 max bit pattern');
  check(!absent.has_defF64Int && absent.defF64Int == -9223372036854775808, 'defF64Int 2^63 bit pattern');

  check(!absent.has_defNegZeroD && absent.defNegZeroD == 0.0 && absent.defNegZeroD.isNegative, 'defNegZeroD is -0.0');
  check(!absent.has_defNegZeroF && absent.defNegZeroF == 0.0 && absent.defNegZeroF.isNegative, 'defNegZeroF is -0.0');
  check(!absent.has_defInfD && absent.defInfD == double.infinity, 'defInfD');
  check(!absent.has_defNegInfD && absent.defNegInfD == double.negativeInfinity, 'defNegInfD');
  check(!absent.has_defNanD && absent.defNanD.isNaN, 'defNanD');
  check(!absent.has_defInfF && absent.defInfF == double.infinity, 'defInfF');
  check(!absent.has_defNegInfF && absent.defNegInfF == double.negativeInfinity, 'defNegInfF');
  check(!absent.has_defNanF && absent.defNanF.isNaN, 'defNanF');
  check(!absent.has_defPi && absent.defPi == 3.14159, 'defPi');
  check(!absent.has_defHalf && absent.defHalf == -2.5, 'defHalf');

  check(!absent.has_defStr && absent.defStr == expectedStr, 'defStr');
  check(!absent.has_defBytes && ob.bytesEquals(absent.defBytes, expectedBytes), 'defBytes');
  // Mutating absent.defBytes must not affect new instances!
  absent.defBytes[0] = 0x99;
  check(dc.DefaultsAndClosed().defBytes[0] == 0x00, 'bytes default is fresh per instance');
  absent.clear_defBytes();
  check(absent.defBytes[0] == 0x00, 'clear_defBytes restores fresh default');

  check(!absent.has_localClosed && absent.localClosed == dc.LocalClosed.LOCAL_CLOSED_FIRST, 'localClosed first=1');
  check(!absent.has_localClosedExplicitDef && absent.localClosedExplicitDef == dc.LocalClosed.LOCAL_CLOSED_THIRD, 'localClosedExplicitDef=3');
  check(!absent.has_nestedClosed && absent.nestedClosed == dc.DefaultsAndClosed_NestedClosed.NESTED_CLOSED_ALPHA, 'nestedClosed first=7');
  check(!absent.has_importedEditionsClosed && absent.importedEditionsClosed == ec.SignedClosed.SIGNED_CLOSED_NEG, 'importedEditionsClosed first=-5');
  check(!absent.has_importedProto2Closed && absent.importedProto2Closed == lc.LegacyCode.LEGACY_CODE_OK, 'importedProto2Closed first=100');
  check(!absent.has_openExplicitDef && absent.openExplicitDef == dc.OpenStatus.OPEN_STATUS_READY, 'openExplicitDef=4');

  // Oneof inactive defaults
  check(absent.which_u == 0, 'oneof unset');
  check(!absent.has_uBool && absent.uBool == true, 'oneof uBool default true');
  check(!absent.has_uNegZero && absent.uNegZero.isNegative, 'oneof uNegZero default -0.0');
  check(!absent.has_uNan && absent.uNan.isNaN, 'oneof uNan default nan');
  check(!absent.has_uStr && absent.uStr == 'oneof\$def', 'oneof uStr default');
  check(!absent.has_uBytes && ob.bytesEquals(absent.uBytes, Uint8List.fromList(<int>[0, 255])), 'oneof uBytes default');
  check(!absent.has_uClosed && absent.uClosed == 1, 'oneof uClosed first=1');
  check(!absent.has_uClosedDef && absent.uClosedDef == 2, 'oneof uClosedDef=2');

  // 2. Opaque view on empty bytes resolves EVERY field to its declared default!
  final opAbsent = dc.OpaqueDefaultsAndClosed(Uint8List(0));
  check(!opAbsent.has_defBool && opAbsent.defBool == true, 'opAbsent defBool true');
  check(!opAbsent.has_defI32 && opAbsent.defI32 == -42, 'opAbsent defI32');
  check(!opAbsent.has_defU64 && opAbsent.defU64 == -1, 'opAbsent defU64');
  check(!opAbsent.has_defNegZeroD && opAbsent.defNegZeroD == 0.0 && opAbsent.defNegZeroD.isNegative, 'opAbsent defNegZeroD -0.0');
  check(!opAbsent.has_defNegZeroF && opAbsent.defNegZeroF == 0.0 && opAbsent.defNegZeroF.isNegative, 'opAbsent defNegZeroF -0.0');
  check(!opAbsent.has_defInfD && opAbsent.defInfD == double.infinity, 'opAbsent defInfD');
  check(!opAbsent.has_defNegInfD && opAbsent.defNegInfD == double.negativeInfinity, 'opAbsent defNegInfD');
  check(!opAbsent.has_defNanD && opAbsent.defNanD.isNaN, 'opAbsent defNanD');
  check(!opAbsent.has_defStr && opAbsent.defStr == expectedStr, 'opAbsent defStr');
  check(!opAbsent.has_defBytes && ob.bytesEquals(opAbsent.defBytes, expectedBytes), 'opAbsent defBytes');
  check(!opAbsent.has_localClosed && opAbsent.localClosed == 1, 'opAbsent localClosed');
  check(!opAbsent.has_localClosedExplicitDef && opAbsent.localClosedExplicitDef == 3, 'opAbsent localClosedExplicitDef');
  check(!opAbsent.has_nestedClosed && opAbsent.nestedClosed == 7, 'opAbsent nestedClosed');
  check(!opAbsent.has_importedEditionsClosed && opAbsent.importedEditionsClosed == -5, 'opAbsent importedEditionsClosed');
  check(!opAbsent.has_importedProto2Closed && opAbsent.importedProto2Closed == 100, 'opAbsent importedProto2Closed');
  check(!opAbsent.has_openExplicitDef && opAbsent.openExplicitDef == 4, 'opAbsent openExplicitDef');
  check(!opAbsent.has_uBool && opAbsent.uBool == true, 'opAbsent uBool');
  check(!opAbsent.has_uNegZero && opAbsent.uNegZero.isNegative, 'opAbsent uNegZero');
  check(!opAbsent.has_uNan && opAbsent.uNan.isNaN, 'opAbsent uNan');
  check(!opAbsent.has_uClosed && opAbsent.uClosed == 1, 'opAbsent uClosed');
  check(!opAbsent.has_uClosedDef && opAbsent.uClosedDef == 2, 'opAbsent uClosedDef');

  // 3. Present fields EQUAL to declared default MUST emit on wire and decode with has_* == true!
  final eqDef = dc.DefaultsAndClosed(
    defBool: true,
    defI32: -42,
    defU64: -1,
    defNegZeroD: -0.0,
    defNegZeroF: -0.0,
    defInfD: double.infinity,
    defNegInfD: double.negativeInfinity,
    defNanD: double.nan,
    defStr: expectedStr,
    defBytes: Uint8List.fromList(expectedBytes),
    localClosed: dc.LocalClosed.LOCAL_CLOSED_FIRST,
    importedEditionsClosed: ec.SignedClosed.SIGNED_CLOSED_NEG,
    importedProto2Closed: lc.LegacyCode.LEGACY_CODE_OK,
    uNegZero: -0.0,
  );
  check(eqDef != absent, 'present-equal-to-default != absent');
  final eqDefWire = eqDef.encode();
  check(eqDefWire.isNotEmpty, 'present-equal-to-default emits bytes');
  check(ob.findLastBoolField(eqDefWire, 1) == ob.WireType.boolTrue, 'defBool=true emits boolTrue');
  check(ob.findLastFieldWithWireType(eqDefWire, 12, ob.WireType.float64) != null, 'defNegZeroD emitted');
  check(ob.findLastFieldWithWireType(eqDefWire, 24, ob.WireType.sint) != null, 'localClosed emitted as WireSint');

  final eqDefDec = dc.DefaultsAndClosed.decode(eqDefWire);
  check(eqDefDec == eqDef, 'eqDef roundtrip equality (including NaN and -0.0)');
  check(eqDefDec.hashCode == eqDef.hashCode, 'eqDef hashCode');
  check(eqDefDec.has_defBool && eqDefDec.defBool == true, 'eqDefDec defBool');
  check(eqDefDec.has_defNegZeroD && eqDefDec.defNegZeroD.isNegative, 'eqDefDec defNegZeroD');
  check(eqDefDec.has_defNanD && eqDefDec.defNanD.isNaN, 'eqDefDec defNanD');
  check(eqDefDec.has_localClosed && eqDefDec.localClosed == 1, 'eqDefDec localClosed');
  check(eqDefDec.which_u == 35 && eqDefDec.has_uNegZero && eqDefDec.uNegZero.isNegative, 'eqDefDec oneof -0.0');

  // 4. Explicit zero / +0.0 / false / '' / empty bytes MUST emit on wire and NOT resolve to default!
  final explicitZeros = dc.DefaultsAndClosed(
    defBool: false,
    defI32: 0,
    defU64: 0,
    defNegZeroD: 0.0, // explicit +0.0 overrides -0.0 default!
    defNegZeroF: 0.0,
    defInfD: 0.0,
    defNanD: 0.0,
    defStr: '',
    defBytes: Uint8List(0),
    localClosed: 0, // explicit 0 overrides non-zero first enumerator 1!
    importedEditionsClosed: 0,
    uBool: false,
  );
  check(explicitZeros != eqDef, 'explicit +0.0 != -0.0');
  final zeroWire = explicitZeros.encode();
  check(ob.findLastBoolField(zeroWire, 1) == ob.WireType.boolFalse, 'explicit false emits boolFalse');
  final zeroDec = dc.DefaultsAndClosed.decode(zeroWire);
  check(zeroDec == explicitZeros, 'explicitZeros roundtrip');
  check(zeroDec.has_defBool && zeroDec.defBool == false, 'zeroDec defBool false');
  check(zeroDec.has_defI32 && zeroDec.defI32 == 0, 'zeroDec defI32 0');
  check(zeroDec.has_defU64 && zeroDec.defU64 == 0, 'zeroDec defU64 0');
  check(zeroDec.has_defNegZeroD && zeroDec.defNegZeroD == 0.0 && !zeroDec.defNegZeroD.isNegative, 'zeroDec +0.0 not negative');
  check(zeroDec.has_defNegZeroF && zeroDec.defNegZeroF == 0.0 && !zeroDec.defNegZeroF.isNegative, 'zeroDec f32 +0.0 not negative');
  check(zeroDec.has_defStr && zeroDec.defStr.isEmpty, 'zeroDec empty str');
  check(zeroDec.has_defBytes && zeroDec.defBytes.isEmpty, 'zeroDec empty bytes');
  check(zeroDec.has_localClosed && zeroDec.localClosed == 0, 'zeroDec localClosed 0');
  check(zeroDec.which_u == 34 && zeroDec.has_uBool && zeroDec.uBool == false, 'zeroDec oneof false');

  // Verify Opaque view reads explicit zeros & false & +0.0 accurately, and clear_* restores defaults!
  final opZeros = dc.OpaqueDefaultsAndClosed(zeroWire);
  check(opZeros.has_defBool && opZeros.defBool == false, 'opZeros defBool false');
  check(opZeros.has_defNegZeroD && !opZeros.defNegZeroD.isNegative, 'opZeros +0.0');
  check(opZeros.has_localClosed && opZeros.localClosed == 0, 'opZeros localClosed 0');
  check(opZeros.which_u == 34 && opZeros.has_uBool && opZeros.uBool == false, 'opZeros oneof false');

  opZeros.clear_defBool();
  opZeros.clear_defNegZeroD();
  opZeros.clear_localClosed();
  opZeros.clear_uBool();
  check(!opZeros.has_defBool && opZeros.defBool == true, 'opZeros clear defBool -> true');
  check(!opZeros.has_defNegZeroD && opZeros.defNegZeroD.isNegative, 'opZeros clear defNegZeroD -> -0.0');
  check(!opZeros.has_localClosed && opZeros.localClosed == 1, 'opZeros clear localClosed -> 1');
  check(opZeros.which_u == 0 && !opZeros.has_uBool && opZeros.uBool == true, 'opZeros clear uBool -> true');

  // Opaque setters emit explicit 0 / false / +0.0 / equal-to-default
  final opMut = dc.OpaqueDefaultsAndClosed(Uint8List(0));
  opMut.defBool = false;
  opMut.defNegZeroD = 0.0;
  opMut.localClosed = dc.LocalClosed.LOCAL_CLOSED_FIRST;
  final mutDec = dc.DefaultsAndClosed.decode(opMut.marshalAppend());
  check(mutDec.has_defBool && mutDec.defBool == false, 'opMut spliced false');
  check(mutDec.has_defNegZeroD && !mutDec.defNegZeroD.isNegative, 'opMut spliced +0.0');
  check(mutDec.has_localClosed && mutDec.localClosed == 1, 'opMut spliced equal-to-default');

  // 5. Replace mode (decodeInto with merge: false) resets absent fields to declared defaults!
  zeroDec.decodeInto(Uint8List(0)); // default options => merge: false
  check(zeroDec == absent, 'replace mode resets to absent');
  check(!zeroDec.has_defBool && zeroDec.defBool == true, 'replace resets defBool -> true');
  check(!zeroDec.has_defNegZeroD && zeroDec.defNegZeroD.isNegative, 'replace resets defNegZeroD -> -0.0');
  check(!zeroDec.has_defNanD && zeroDec.defNanD.isNaN, 'replace resets defNanD -> nan');
  check(!zeroDec.has_localClosed && zeroDec.localClosed == 1, 'replace resets localClosed -> 1');
  check(!zeroDec.has_importedEditionsClosed && zeroDec.importedEditionsClosed == -5, 'replace resets importedEditionsClosed -> -5');
  check(!zeroDec.has_importedProto2Closed && zeroDec.importedProto2Closed == 100, 'replace resets importedProto2Closed -> 100');
  check(zeroDec.which_u == 0 && zeroDec.uBool == true, 'replace resets oneof');

  // 6. CLOSED enums preserve unknown numeric values (including negative integers) on round-trip!
  final unkClosed = dc.DefaultsAndClosed(
    localClosed: 999,
    nestedClosed: -77,
    importedEditionsClosed: -12345,
    importedProto2Closed: 424242,
    repeatedClosed: <int>[1, 999, -42, 0],
    repeatedLegacy: <int>[100, -1, 555],
    mapLocalClosed: <String, int>{'ok': 2, 'unk_pos': 888, 'unk_neg': -99, 'zero': 0},
    mapImportedClosed: <String, int>{'neg': -5, 'unk': -777},
    uClosed: -333,
  );
  final unkWire = unkClosed.encode();
  final unkDec = dc.DefaultsAndClosed.decode(unkWire);
  check(unkDec == unkClosed, 'unknown closed enum roundtrip');
  check(unkDec.localClosed == 999, 'singular unknown pos');
  check(unkDec.nestedClosed == -77, 'nested unknown neg');
  check(unkDec.importedEditionsClosed == -12345, 'imported editions unknown neg');
  check(unkDec.importedProto2Closed == 424242, 'imported proto2 unknown pos');
  check(ob.listEquals(unkDec.repeatedClosed, <int>[1, 999, -42, 0]), 'repeated closed unknown');
  check(ob.listEquals(unkDec.repeatedLegacy, <int>[100, -1, 555]), 'repeated legacy unknown');
  check(unkDec.mapLocalClosed['unk_pos'] == 888 && unkDec.mapLocalClosed['unk_neg'] == -99, 'map closed unknown');
  check(unkDec.mapImportedClosed['unk'] == -777, 'map imported closed unknown');
  check(unkDec.which_u == 39 && unkDec.uClosed == -333, 'oneof closed unknown neg');

  final opUnk = dc.OpaqueDefaultsAndClosed(unkWire);
  check(opUnk.localClosed == 999, 'op unknown pos');
  check(opUnk.nestedClosed == -77, 'op unknown neg');
  check(ob.listEquals(opUnk.repeatedClosed, <int>[1, 999, -42, 0]), 'op repeated closed unknown');
  check(opUnk.mapLocalClosed['unk_neg'] == -99, 'op map closed unknown');
  check(opUnk.which_u == 39 && opUnk.uClosed == -333, 'op oneof closed unknown');

  print('DEFAULTS_AND_CLOSED_E2E_PASSED');
}
''');

      final analyzeRes = Process.runSync(
        Platform.resolvedExecutable,
        <String>['analyze', '--fatal-infos', dcDir.path],
      );
      expect(
        analyzeRes.exitCode,
        0,
        reason:
            'dart analyze failed:\n${analyzeRes.stdout}\n${analyzeRes.stderr}',
      );

      final runRes = Process.runSync(
        Platform.resolvedExecutable,
        <String>['run', harness.path],
        workingDirectory: dcDir.path,
      );
      expect(
        runRes.exitCode,
        0,
        reason:
            'harness failed:\nstdout: ${runRes.stdout}\nstderr: ${runRes.stderr}',
      );
      expect(
          runRes.stdout as String, contains('DEFAULTS_AND_CLOSED_E2E_PASSED'));
    });

    test(
        'protoc plugin cleanly rejects all forbidden Editions and proto2 features',
        () {
      void expectRejected(
        String name,
        Map<String, String> files,
        String targetFile,
        String expectedErrSubstr,
      ) {
        final caseDir = Directory('${tempDir.path}/neg_$name')..createSync();
        final outDir = Directory('${caseDir.path}/out')..createSync();
        for (final entry in files.entries) {
          File('${caseDir.path}/${entry.key}').writeAsStringSync(entry.value);
        }
        final res = _runProtocPlugin(
          protoDir: caseDir,
          outDir: outDir,
          pluginPath: pluginPath,
          protoFiles: <String>[targetFile],
        );
        expect(
          res.exitCode,
          isNot(0),
          reason: 'Case "$name" should have been rejected by plugin',
        );
        expect(
          res.stderr as String,
          contains(expectedErrSubstr),
          reason: 'Case "$name" stderr was:\n${res.stderr}',
        );
      }

      // 1. LEGACY_REQUIRED
      expectRejected(
        'legacy_required',
        <String, String>{
          'a.proto': '''
edition = "2023";
package neg.req;
message M {
  int32 id = 1 [features.field_presence = LEGACY_REQUIRED];
}
''',
        },
        'a.proto',
        'LEGACY_REQUIRED',
      );

      // 2. utf8_validation = NONE on singular string
      expectRejected(
        'utf8_none_singular',
        <String, String>{
          'a.proto': '''
edition = "2023";
package neg.utf8;
message M {
  string raw = 1 [features.utf8_validation = NONE];
}
''',
        },
        'a.proto',
        'UTF-8 NONE',
      );

      // 3. utf8_validation = NONE on repeated string
      expectRejected(
        'utf8_none_repeated',
        <String, String>{
          'a.proto': '''
edition = "2023";
package neg.utf8rep;
message M {
  repeated string tags = 1 [features.utf8_validation = NONE];
}
''',
        },
        'a.proto',
        'UTF-8 NONE',
      );

      // 4. utf8_validation = NONE on oneof string member
      expectRejected(
        'utf8_none_oneof',
        <String, String>{
          'a.proto': '''
edition = "2023";
package neg.utf8oneof;
message M {
  oneof u {
    string s = 1 [features.utf8_validation = NONE];
  }
}
''',
        },
        'a.proto',
        'UTF-8 NONE',
      );

      // 5. utf8_validation = NONE inherited onto map<string, int32> key
      expectRejected(
        'utf8_none_map_key',
        <String, String>{
          'a.proto': '''
edition = "2023";
package neg.utf8mapk;
option features.utf8_validation = NONE;
message M {
  map<string, int32> m = 1;
}
''',
        },
        'a.proto',
        'UTF-8 NONE',
      );

      // 6. utf8_validation = NONE inherited onto map<int32, string> value
      expectRejected(
        'utf8_none_map_val',
        <String, String>{
          'a.proto': '''
edition = "2023";
package neg.utf8mapv;
option features.utf8_validation = NONE;
message M {
  map<int32, string> m = 1;
}
''',
        },
        'a.proto',
        'UTF-8 NONE',
      );

      // 7. Non-option extensions & extension_range in Editions
      expectRejected(
        'non_option_extension',
        <String, String>{
          'a.proto': '''
edition = "2023";
package neg.ext;
message Base {
  extensions 100 to 199;
}
extend Base {
  string extra = 100;
}
''',
        },
        'a.proto',
        'extensions are not supported',
      );

      // 8. proto2 TYPE_GROUP still rejected
      expectRejected(
        'proto2_group',
        <String, String>{
          'a.proto': '''
syntax = "proto2";
package neg.p2group;
message M {
  optional group LegacyGroup = 1 {
    optional int32 x = 2;
  }
}
''',
        },
        'a.proto',
        'proto2 groups are not supported',
      );
    });
  });

  group('Tier 2 ProtobufOmniBufCodec Editions Audit', () {
    test(
        'preserves explicit zero/false/empty/empty-bytes/enum(0), DELIMITED, expanded/packed, and oneof',
        () {
      // Absent message encodes to empty bytes.
      final absent = _AuditEditionsMsg();
      expect(ProtobufOmniBufCodec.encode(absent), isEmpty);

      // Explicitly set zero/false/empty values including empty bytes!
      final presentZero = _AuditEditionsMsg()
        ..setField(1, 0)
        ..setField(2, 0.0)
        ..setField(3, false)
        ..setField(4, '')
        ..setField(5, Uint8List(0))
        ..setField(6, _AuditStatus.unspecified)
        ..setField(14, Int64.ZERO);

      final zeroWire = ProtobufOmniBufCodec.encode(presentZero);
      expect(zeroWire, isNotEmpty);
      expect(findLastBoolField(zeroWire, 3), WireType.boolFalse);
      // Field 5 (empty bytes) MUST be present on the wire despite List.isEmpty!
      expect(findLastFieldWithWireType(zeroWire, 5, WireType.bytes), isNotNull);

      final decodedZero = _AuditEditionsMsg();
      ProtobufOmniBufCodec.decodeInto(zeroWire, decodedZero);
      expect(decodedZero.getFieldOrNull(1), 0);
      expect(decodedZero.getFieldOrNull(2), 0.0);
      expect(decodedZero.getFieldOrNull(3), isFalse);
      expect(decodedZero.getFieldOrNull(4), '');
      expect(decodedZero.getFieldOrNull(5), isA<Uint8List>());
      expect((decodedZero.getFieldOrNull(5) as Uint8List), isEmpty);
      expect(decodedZero.getFieldOrNull(6), _AuditStatus.unspecified);
      expect(decodedZero.getFieldOrNull(14), Int64.ZERO);

      // DELIMITED (OG / PG), expanded (P3) & packed (K3), and oneof switching
      final rich = _AuditEditionsMsg()
        ..setField(
          7,
          _AuditChild()
            ..setField(1, 'del-single')
            ..setField(2, 0),
        )
        ..setField(10, 0); // oneof branch 10 with explicit 0
      (rich.getField(8) as List<_AuditChild>).add(
        _AuditChild()
          ..setField(1, 'del-item')
          ..setField(2, 7),
      );
      (rich.getField(9) as List<int>).addAll(<int>[1, 2]);
      (rich.getField(13) as List<int>).addAll(<int>[3, 4]);

      final richWire = ProtobufOmniBufCodec.encode(rich);
      final richDec = _AuditEditionsMsg();
      ProtobufOmniBufCodec.decodeInto(richWire, richDec);
      expect(
        (richDec.getField(7) as _AuditChild).getField(1),
        'del-single',
      );
      expect((richDec.getField(7) as _AuditChild).getFieldOrNull(2), 0);
      expect(
        ((richDec.getField(8) as List<_AuditChild>).single).getField(1),
        'del-item',
      );
      expect(richDec.getField(9), <int>[1, 2]);
      expect(richDec.getField(13), <int>[3, 4]);
      expect(richDec.getFieldOrNull(10), 0);
      expect(richDec.getFieldOrNull(11), isNull);

      // Switch oneof branch to submessage and verify old sibling cleared.
      rich.setField(12, _AuditChild()..setField(1, 'branch-child'));
      expect(rich.getFieldOrNull(10), isNull);
      final switchedDec = _AuditEditionsMsg();
      ProtobufOmniBufCodec.decodeInto(
        ProtobufOmniBufCodec.encode(rich),
        switchedDec,
      );
      expect(switchedDec.getFieldOrNull(10), isNull);
      expect(
        (switchedDec.getField(12) as _AuditChild).getField(1),
        'branch-child',
      );

      // Multi-sibling wire: last sibling wins on decode into GeneratedMessage.
      final multiW = OmniBufWriter()
        ..writeTag(10, WireType.sint)
        ..writeSint32(99)
        ..writeTag(11, WireType.string)
        ..writeString('');
      final multiDec = _AuditEditionsMsg();
      ProtobufOmniBufCodec.decodeInto(multiW.toBytes(), multiDec);
      expect(multiDec.getFieldOrNull(10), isNull);
      expect(multiDec.getFieldOrNull(11), '');

      // Unknown open enum integers (positive and negative) round-trip cleanly.
      for (final rawEnum in <int>[99, -7]) {
        final ew = OmniBufWriter()
          ..writeTag(6, WireType.sint)
          ..writeSint32(rawEnum);
        final enumMsg = _AuditEditionsMsg();
        ProtobufOmniBufCodec.decodeInto(ew.toBytes(), enumMsg);
        final reencoded = ProtobufOmniBufCodec.encode(enumMsg);
        final hit = findLastFieldWithWireType(reencoded, 6, WireType.sint);
        expect(hit, isNotNull);
        final (start, end, _) = hit!;
        expect(OmniBufReader(reencoded, start, end).readSint32(), rawEnum);
      }
    });

    test(
        'supports CLOSED enums (skipping unknown values cleanly) and non-zero defaults including -0.0/inf/-inf/nan/bytes/replace mode',
        () {
      // 1. Absent message encodes empty and resolves to declared defaults.
      final absent = _AuditDefaultsAndClosedMsg();
      expect(ProtobufOmniBufCodec.encode(absent), isEmpty);
      expect(absent.hasField(1), isFalse);
      expect(absent.getField(1), isTrue);
      expect(absent.getField(2), -42);
      expect(absent.getField(3), Int64(-9999999999));
      expect((absent.getField(4) as double).isNegative, isTrue);
      expect(absent.getField(4), 0.0);
      expect((absent.getField(5) as double).isNegative, isTrue);
      expect(absent.getField(6), double.infinity);
      expect(absent.getField(7), double.negativeInfinity);
      expect((absent.getField(8) as double).isNaN, isTrue);
      expect(absent.getField(9), 'hi\n"world"\t\$x café 🚀');
      expect(absent.getField(10), <int>[0, 255, 128, 65]);
      expect(absent.getField(11), _AuditClosedEnum.firstNonZero);
      expect(absent.getField(12), _AuditClosedEnum.second);
      expect(absent.getField(15), 1.5);
      expect(absent.getField(16), _AuditClosedEnum.firstNonZero);
      expect((absent.getField(17) as double).isNegative, isTrue);

      // 2. Present fields equal to declared defaults MUST be emitted on wire!
      final eqDef = _AuditDefaultsAndClosedMsg()
        ..setField(1, true)
        ..setField(2, -42)
        ..setField(3, Int64(-9999999999))
        ..setField(4, -0.0)
        ..setField(5, -0.0)
        ..setField(6, double.infinity)
        ..setField(7, double.negativeInfinity)
        ..setField(8, double.nan)
        ..setField(9, 'hi\n"world"\t\$x café 🚀')
        ..setField(10, <int>[0, 255, 128, 65])
        ..setField(11, _AuditClosedEnum.firstNonZero)
        ..setField(12, _AuditClosedEnum.second)
        ..setField(15, 1.5)
        ..setField(17, -0.0);

      final eqDefWire = ProtobufOmniBufCodec.encode(eqDef);
      expect(eqDefWire, isNotEmpty);
      expect(findLastBoolField(eqDefWire, 1), WireType.boolTrue);
      expect(
          findLastFieldWithWireType(eqDefWire, 4, WireType.float64), isNotNull);
      expect(
          findLastFieldWithWireType(eqDefWire, 11, WireType.sint), isNotNull);

      final eqDefDec = _AuditDefaultsAndClosedMsg();
      ProtobufOmniBufCodec.decodeInto(eqDefWire, eqDefDec);
      expect(eqDefDec.hasField(1), isTrue);
      expect(eqDefDec.getField(1), isTrue);
      expect(eqDefDec.hasField(4), isTrue);
      expect((eqDefDec.getField(4) as double).isNegative, isTrue);
      expect(eqDefDec.hasField(6), isTrue);
      expect(eqDefDec.getField(6), double.infinity);
      expect(eqDefDec.hasField(7), isTrue);
      expect(eqDefDec.getField(7), double.negativeInfinity);
      expect(eqDefDec.hasField(8), isTrue);
      expect((eqDefDec.getField(8) as double).isNaN, isTrue);
      expect(eqDefDec.hasField(11), isTrue);
      expect(eqDefDec.getField(11), _AuditClosedEnum.firstNonZero);
      expect(eqDefDec.hasField(17), isTrue);
      expect((eqDefDec.getField(17) as double).isNegative, isTrue);

      // 3. Explicit 0 / +0.0 / false / '' / empty bytes emit on wire and override defaults!
      final explicitZeros = _AuditDefaultsAndClosedMsg()
        ..setField(1, false)
        ..setField(2, 0)
        ..setField(3, Int64.ZERO)
        ..setField(4, 0.0) // +0.0 overrides -0.0 default
        ..setField(5, 0.0)
        ..setField(8, 0.0)
        ..setField(9, '')
        ..setField(10, Uint8List(0))
        ..setField(11, _AuditClosedEnum.neg)
        ..setField(17, 0.0);

      final zeroWire = ProtobufOmniBufCodec.encode(explicitZeros);
      expect(findLastBoolField(zeroWire, 1), WireType.boolFalse);
      final zeroDec = _AuditDefaultsAndClosedMsg();
      ProtobufOmniBufCodec.decodeInto(zeroWire, zeroDec);
      expect(zeroDec.hasField(1), isTrue);
      expect(zeroDec.getField(1), isFalse);
      expect(zeroDec.hasField(2), isTrue);
      expect(zeroDec.getField(2), 0);
      expect(zeroDec.hasField(3), isTrue);
      expect(zeroDec.getField(3), Int64.ZERO);
      expect(zeroDec.hasField(4), isTrue);
      expect((zeroDec.getField(4) as double).isNegative, isFalse);
      expect(zeroDec.hasField(5), isTrue);
      expect((zeroDec.getField(5) as double).isNegative, isFalse);
      expect(zeroDec.hasField(8), isTrue);
      expect(zeroDec.getField(8), 0.0);
      expect(zeroDec.hasField(9), isTrue);
      expect(zeroDec.getField(9), '');
      expect(zeroDec.getFieldOrNull(10), isA<Uint8List>());
      expect(zeroDec.getFieldOrNull(10) as Uint8List, isEmpty);
      expect(zeroDec.getField(10) as List<int>, isEmpty);
      expect(zeroDec.hasField(11), isTrue);
      expect(zeroDec.getField(11), _AuditClosedEnum.neg);
      expect(zeroDec.hasField(17), isTrue);
      expect((zeroDec.getField(17) as double).isNegative, isFalse);

      // 4. Replace mode resets absent fields back to unset / declared defaults.
      ProtobufOmniBufCodec.decodeInto(
        Uint8List(0),
        zeroDec,
        options: DecodeOptions.defaults,
      );
      expect(zeroDec.hasField(1), isFalse);
      expect(zeroDec.getField(1), isTrue);
      expect(zeroDec.hasField(2), isFalse);
      expect(zeroDec.getField(2), -42);
      expect(zeroDec.hasField(4), isFalse);
      expect((zeroDec.getField(4) as double).isNegative, isTrue);
      expect(zeroDec.hasField(8), isFalse);
      expect((zeroDec.getField(8) as double).isNaN, isTrue);
      expect(zeroDec.getFieldOrNull(10), isNull);
      expect(zeroDec.getField(10), <int>[0, 255, 128, 65]);
      expect(zeroDec.hasField(11), isFalse);
      expect(zeroDec.getField(11), _AuditClosedEnum.firstNonZero);
      expect(zeroDec.hasField(17), isFalse);

      // 5. Unknown closed-enum values in singular, repeated, map value, and oneof
      //    are skipped cleanly without crashing (singular left unset/at default).
      final unkW = OmniBufWriter();
      // Field 11: singular closed enum = 999 (unknown)
      unkW.writeTag(11, WireType.sint);
      unkW.writeSint32(999);
      // Field 12: singular closed enum = -77 (unknown negative)
      unkW.writeTag(12, WireType.sint);
      unkW.writeSint32(-77);
      // Field 13: repeated closed enum [10, 999, -5, -42, 20]
      unkW.writeTag(13, WireType.array);
      final arrSlot = unkW.reserveLen2();
      unkW.writeByte(WireType.sint);
      unkW.writeVarint(5);
      unkW.writeSint32(10);
      unkW.writeSint32(999);
      unkW.writeSint32(-5);
      unkW.writeSint32(-42);
      unkW.writeSint32(20);
      unkW.patchLen2(arrSlot);
      // Field 14: map<string, ClosedEnum> {'a': 10, 'bad_pos': 888, 'bad_neg': -99, 'b': 20}
      unkW.writeTag(14, WireType.map);
      final mapSlot = unkW.reserveLen2();
      unkW.writeByte(WireType.string);
      unkW.writeByte(WireType.sint);
      unkW.writeVarint(4);
      unkW.writeString('a');
      unkW.writeSint32(10);
      unkW.writeString('bad_pos');
      unkW.writeSint32(888);
      unkW.writeString('bad_neg');
      unkW.writeSint32(-99);
      unkW.writeString('b');
      unkW.writeSint32(20);
      unkW.patchLen2(mapSlot);
      // Field 16: oneof closed enum = 777 (unknown)
      unkW.writeTag(16, WireType.sint);
      unkW.writeSint32(777);

      final unkDec = _AuditDefaultsAndClosedMsg();
      ProtobufOmniBufCodec.decodeInto(unkW.toBytes(), unkDec);

      expect(unkDec.hasField(11), isFalse);
      expect(unkDec.getField(11), _AuditClosedEnum.firstNonZero);
      expect(unkDec.hasField(12), isFalse);
      expect(unkDec.getField(12), _AuditClosedEnum.second);
      expect(
        unkDec.getField(13),
        <_AuditClosedEnum>[
          _AuditClosedEnum.firstNonZero,
          _AuditClosedEnum.neg,
          _AuditClosedEnum.second,
        ],
      );
      expect(
        unkDec.getField(14),
        <String, _AuditClosedEnum>{
          'a': _AuditClosedEnum.firstNonZero,
          'b': _AuditClosedEnum.second,
        },
      );
      expect(unkDec.hasField(16), isFalse);
      expect(unkDec.getField(16), _AuditClosedEnum.firstNonZero);
    });
  });
}
