import 'dart:typed_data';

import 'package:fixnum/fixnum.dart' show Int64;
import 'package:omnibuf/omnibuf.dart';
import 'package:omnibuf/src/generated/omnibuf/conformance/conformance.omnibuf.dart'
    as gen_conf;
import 'package:omnibuf/src/generated/omnibuf/v1/meta.omnibuf.dart' as gen_meta;
import 'package:protobuf/protobuf.dart';
import 'package:test/test.dart';

class _TestColor extends ProtobufEnum {
  static const _TestColor red = _TestColor._(1, 'RED');
  static const _TestColor green = _TestColor._(2, 'GREEN');
  static const List<_TestColor> values = [_TestColor.red, _TestColor.green];
  static final Map<int, _TestColor> _byValue = ProtobufEnum.initByValue(values);
  static _TestColor? valueOf(int value) => _byValue[value];
  const _TestColor._(super.v, super.n);
}

class _PbEnumMsg extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo(
    'PbEnumMsg',
    package: const PackageName('omnibuf.test'),
    createEmptyInstance: create,
  )
    ..pc<_TestColor>(
      1,
      'colors',
      PbFieldType.PE,
      valueOf: _TestColor.valueOf,
      enumValues: _TestColor.values,
    )
    ..m<String, _TestColor>(
      2,
      'color_map',
      keyFieldType: PbFieldType.OS,
      valueFieldType: PbFieldType.OE,
      valueOf: _TestColor.valueOf,
      enumValues: _TestColor.values,
    )
    ..hasRequiredFields = false;

  _PbEnumMsg() : super();
  static _PbEnumMsg create() => _PbEnumMsg();
  @override
  _PbEnumMsg createEmptyInstance() => create();
  @override
  _PbEnumMsg clone() => _PbEnumMsg()..mergeFromMessage(this);
  @override
  BuilderInfo get info_ => _i;
}

class _PbRecursiveMsg extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo(
    'PbRecursiveMsg',
    package: const PackageName('omnibuf.test'),
    createEmptyInstance: create,
  )
    ..aOM<_PbRecursiveMsg>(1, 'next', subBuilder: _PbRecursiveMsg.create)
    ..hasRequiredFields = false;

  _PbRecursiveMsg() : super();
  static _PbRecursiveMsg create() => _PbRecursiveMsg();
  @override
  _PbRecursiveMsg createEmptyInstance() => create();
  @override
  _PbRecursiveMsg clone() => _PbRecursiveMsg()..mergeFromMessage(this);
  @override
  BuilderInfo get info_ => _i;
}

class _PbTestMsg extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo(
    'PbTestMsg',
    package: const PackageName('omnibuf.test'),
    createEmptyInstance: create,
  )
    ..a<int>(1, 'id', PbFieldType.OU3)
    ..aOS(2, 'name')
    ..aOB(3, 'active')
    ..a<Int64>(4, 'big_u64', PbFieldType.OU6, defaultOrMaker: Int64.ZERO)
    ..a<int>(5, 'delta', PbFieldType.OS3)
    ..m<String, Int64>(
      6,
      'scores',
      keyFieldType: PbFieldType.OS,
      valueFieldType: PbFieldType.OU6,
    )
    ..hasRequiredFields = false;

  _PbTestMsg() : super();
  static _PbTestMsg create() => _PbTestMsg();
  @override
  _PbTestMsg createEmptyInstance() => create();
  @override
  _PbTestMsg clone() => _PbTestMsg()..mergeFromMessage(this);
  @override
  BuilderInfo get info_ => _i;
}

class _TypedCollectionObj {
  List<String> tags = <String>[];
  Map<String, int> scores = <String, int>{};
}

class _CyclicSchemaObj {
  _CyclicSchemaObj? next;
}

class _DepthSchemaNode {
  int id = 0;
  _DepthSchemaNode? next;
  List<int> nums = <int>[];
  Map<String, int> labels = <String, int>{};
}

class _PbDepthNode extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo(
    'PbDepthNode',
    package: const PackageName('omnibuf.test'),
    createEmptyInstance: create,
  )
    ..a<int>(1, 'id', PbFieldType.OU3)
    ..aOM<_PbDepthNode>(2, 'next', subBuilder: _PbDepthNode.create)
    ..p<int>(3, 'nums', PbFieldType.KU3)
    ..m<String, int>(
      4,
      'labels',
      keyFieldType: PbFieldType.OS,
      valueFieldType: PbFieldType.OU3,
    )
    ..hasRequiredFields = false;

  _PbDepthNode() : super();
  static _PbDepthNode create() => _PbDepthNode();
  @override
  _PbDepthNode createEmptyInstance() => create();
  @override
  _PbDepthNode clone() => _PbDepthNode()..mergeFromMessage(this);
  @override
  BuilderInfo get info_ => _i;
}

class _MultiBranchObj {
  String name = '';
  _MultiBranchObj? b1;
  _MultiBranchObj? b2;
  _MultiBranchObj? b3;
  _MultiBranchObj? b4;
}

class _PbMultiBranchNode extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo(
    'PbMultiBranchNode',
    package: const PackageName('omnibuf.test'),
    createEmptyInstance: create,
  )
    ..aOS(1, 'name')
    ..aOM<_PbMultiBranchNode>(2, 'b1', subBuilder: _PbMultiBranchNode.create)
    ..aOM<_PbMultiBranchNode>(3, 'b2', subBuilder: _PbMultiBranchNode.create)
    ..aOM<_PbMultiBranchNode>(4, 'b3', subBuilder: _PbMultiBranchNode.create)
    ..aOM<_PbMultiBranchNode>(5, 'b4', subBuilder: _PbMultiBranchNode.create)
    ..hasRequiredFields = false;

  _PbMultiBranchNode() : super();
  static _PbMultiBranchNode create() => _PbMultiBranchNode();
  @override
  _PbMultiBranchNode createEmptyInstance() => create();
  @override
  _PbMultiBranchNode clone() => _PbMultiBranchNode()..mergeFromMessage(this);
  @override
  BuilderInfo get info_ => _i;
}

int _countSchemaMetaNodes(SchemaMeta meta) {
  var total = 1;
  for (final child in meta.children.values) {
    total += _countSchemaMetaNodes(child);
  }
  return total;
}

void main() {
  group('Tier 2 package:protobuf Codec', () {
    test('encodes self-describing protobuf message and decodes blindly', () {
      final msg = _PbTestMsg()
        ..setField(1, 77)
        ..setField(2, 'alpha')
        ..setField(3, true)
        ..setField(4, Int64(-1))
        ..setField(5, -9);
      (msg.getField(6) as Map<String, Int64>)['b'] = Int64(2);
      (msg.getField(6) as Map<String, Int64>)['a'] = Int64(1);

      final wire = ProtobufOmniBufCodec.encode(
        msg,
        options: EncodeOptions.selfDescribingDefaults,
      );
      final blind = decodeBlind(wire);
      expect(blind['id'], 77);
      expect(blind['name'], 'alpha');
      expect(blind['active'], isTrue);
      expect(blind['big_u64'], const BlindUint64(-1));
      expect(blind['delta'], -9);
      expect(blind['scores'], {'a': 1, 'b': 2});

      final roundTripped = _PbTestMsg();
      ProtobufOmniBufCodec.decodeInto(wire, roundTripped);
      expect(roundTripped.getField(1), 77);
      expect(roundTripped.getField(2), 'alpha');
      expect(roundTripped.getField(4), Int64(-1));
    });

    test('round-trips repeated and map enums and skips unknown enum integers',
        () {
      final msg = _PbEnumMsg();
      (msg.getField(1) as List<_TestColor>)
          .addAll([_TestColor.red, _TestColor.green]);
      (msg.getField(2) as Map<String, _TestColor>)['r'] = _TestColor.red;
      (msg.getField(2) as Map<String, _TestColor>)['g'] = _TestColor.green;

      final wire = ProtobufOmniBufCodec.encode(msg);
      final decoded = _PbEnumMsg();
      ProtobufOmniBufCodec.decodeInto(wire, decoded);
      expect(decoded.getField(1), [_TestColor.red, _TestColor.green]);
      expect(decoded.getField(2), {'r': _TestColor.red, 'g': _TestColor.green});

      // Encode packet with unknown enum integer 999 in both repeated & map.
      final w = OmniBufWriter();
      // Field 1: repeated sint32 [1, 999, 2]
      w.writeTag(1, WireType.array);
      final aSlot = w.reserveLen2();
      w.writeByte(WireType.sint);
      w.writeVarint(3);
      w.writeSint32(1);
      w.writeSint32(999);
      w.writeSint32(2);
      w.patchLen2(aSlot);
      // Field 2: map<string, sint32> {'ok': 1, 'bad': 999}
      w.writeTag(2, WireType.map);
      final mSlot = w.reserveLen2();
      w.writeByte(WireType.string);
      w.writeByte(WireType.sint);
      w.writeVarint(2);
      w.writeString('ok');
      w.writeSint32(1);
      w.writeString('bad');
      w.writeSint32(999);
      w.patchLen2(mSlot);

      final decodedUnknown = _PbEnumMsg();
      ProtobufOmniBufCodec.decodeInto(w.toBytes(), decodedUnknown);
      expect(decodedUnknown.getField(1), [_TestColor.red, _TestColor.green]);
      expect(decodedUnknown.getField(2), {'ok': _TestColor.red});
    });
  });

  group('Tier 3 OmniBufSchema & Cycle Guards', () {
    test('replace-mode decodeInto clears typed List and Map fields in place',
        () {
      final schema = OmniBufSchema<_TypedCollectionObj>(
        name: 'Typed',
        create: _TypedCollectionObj.new,
        fields: [
          OmniFieldDef(
            id: 1,
            name: 'tags',
            kind: OmniFieldKind.repeated,
            elementKind: OmniFieldKind.string,
            get: (m) => m.tags,
            set: (m, v) => m.tags = v as List<String>,
          ),
          OmniFieldDef(
            id: 2,
            name: 'scores',
            kind: OmniFieldKind.map,
            keyKind: OmniFieldKind.string,
            valueKind: OmniFieldKind.uint32,
            get: (m) => m.scores,
            set: (m, v) => m.scores = v as Map<String, int>,
          ),
        ],
      );

      final first = _TypedCollectionObj()
        ..tags = ['a', 'b']
        ..scores = {'x': 10};
      final second = _TypedCollectionObj()..tags = ['c'];

      final dst = schema.decode(schema.encode(first));
      expect(dst.tags, ['a', 'b']);
      expect(dst.scores, {'x': 10});

      // Replace-mode decodeInto must clear typed collections without TypeError.
      schema.decodeInto(schema.encode(second), dst);
      expect(dst.tags, ['c']);
      expect(dst.scores, isEmpty);
    });

    test('sorts 32-bit unsigned and signed map keys in masked wire order', () {
      final u32Map = <int, String>{-1: 'max', 1: 'one'};
      final u32Schema = OmniBufSchema<Map<int, String>>(
        name: 'U32',
        create: () => <int, String>{},
        fields: [
          OmniFieldDef(
            id: 1,
            name: 'm',
            kind: OmniFieldKind.map,
            keyKind: OmniFieldKind.uint32,
            valueKind: OmniFieldKind.string,
            get: (m) => m,
            set: (m, v) {},
          ),
        ],
      );
      final u32Bytes = u32Schema.encode(u32Map);
      final r1 = OmniBufReader(u32Bytes);
      r1.readTag();
      r1.readCheckedLength();
      r1.readMapHeader();
      expect(r1.readUint32(), 1);
      expect(r1.readString(), 'one');
      expect(r1.readUint32(), 0xFFFFFFFF);
      expect(r1.readString(), 'max');

      final s32Map = <int, String>{0xFFFFFFFF: 'neg_one', 1: 'one'};
      final s32Schema = OmniBufSchema<Map<int, String>>(
        name: 'S32',
        create: () => <int, String>{},
        fields: [
          OmniFieldDef(
            id: 1,
            name: 'm',
            kind: OmniFieldKind.map,
            keyKind: OmniFieldKind.sint32,
            valueKind: OmniFieldKind.string,
            get: (m) => m,
            set: (m, v) {},
          ),
        ],
      );
      final s32Bytes = s32Schema.encode(s32Map);
      final r2 = OmniBufReader(s32Bytes);
      r2.readTag();
      r2.readCheckedLength();
      r2.readMapHeader();
      expect(r2.readSint32(), -1);
      expect(r2.readString(), 'neg_one');
      expect(r2.readSint32(), 1);
      expect(r2.readString(), 'one');
    });

    test(
        'rejects cyclic graphs across SchemaMeta, OmniBufSchema, protobuf, and generated messages',
        () {
      // Cyclic SchemaMeta
      final meta = SchemaMeta(typeName: 'Loop');
      meta.children[1] = meta;
      expect(() => meta.clone(), throwsA(isA<OmniBufSerializeException>()));
      expect(
        () => SchemaMeta().mergeFrom(meta),
        throwsA(isA<OmniBufSerializeException>()),
      );
      expect(
        () => meta.writeField0(OmniBufWriter()),
        throwsA(isA<OmniBufSerializeException>()),
      );

      // Cyclic OmniBufSchema object
      late final OmniBufSchema<_CyclicSchemaObj> cyclicSchema;
      cyclicSchema = OmniBufSchema<_CyclicSchemaObj>(
        name: 'Cyclic',
        create: _CyclicSchemaObj.new,
        fields: [
          OmniFieldDef(
            id: 1,
            name: 'next',
            kind: OmniFieldKind.message,
            subSchema: () => cyclicSchema,
            get: (m) => m.next,
            set: (m, v) => m.next = v as _CyclicSchemaObj?,
          ),
        ],
      );
      final cObj = _CyclicSchemaObj();
      cObj.next = cObj;
      expect(
        () => cyclicSchema.encode(cObj),
        throwsA(isA<OmniBufSerializeException>()),
      );

      // Cyclic GeneratedMessage
      final pbObj = _PbRecursiveMsg();
      pbObj.setField(1, pbObj);
      expect(
        () => ProtobufOmniBufCodec.encode(pbObj),
        throwsA(isA<OmniBufSerializeException>()),
      );

      // Cyclic Tier 1 generated message
      final genMeta = gen_meta.SchemaMeta(typeName: 'Loop');
      genMeta.children[1] = genMeta;
      expect(
        () => genMeta.estimateBodyBytes(),
        throwsA(isA<OmniBufSerializeException>()),
      );
      expect(
        () => genMeta.encode(),
        throwsA(isA<OmniBufSerializeException>()),
      );
    });

    test(
        'rejects scalar arrays and maps at depth 32 during encoding across all 3 tiers',
        () {
      // Tier 3: OmniBufSchema
      late final OmniBufSchema<_DepthSchemaNode> depthSchema;
      depthSchema = OmniBufSchema<_DepthSchemaNode>(
        name: 'DepthNode',
        create: _DepthSchemaNode.new,
        fields: [
          OmniFieldDef(
            id: 1,
            name: 'id',
            kind: OmniFieldKind.uint32,
            get: (m) => m.id,
            set: (m, v) => m.id = v as int,
          ),
          OmniFieldDef(
            id: 2,
            name: 'next',
            kind: OmniFieldKind.message,
            subSchema: () => depthSchema,
            get: (m) => m.next,
            set: (m, v) => m.next = v as _DepthSchemaNode?,
          ),
          OmniFieldDef(
            id: 3,
            name: 'nums',
            kind: OmniFieldKind.repeated,
            elementKind: OmniFieldKind.uint32,
            get: (m) => m.nums,
            set: (m, v) => m.nums = (v as List).cast<int>(),
          ),
          OmniFieldDef(
            id: 4,
            name: 'labels',
            kind: OmniFieldKind.map,
            keyKind: OmniFieldKind.string,
            valueKind: OmniFieldKind.uint32,
            get: (m) => m.labels,
            set: (m, v) => m.labels = (v as Map).cast<String, int>(),
          ),
        ],
      );

      _DepthSchemaNode buildSchemaChain(int hops,
          {void Function(_DepthSchemaNode)? onLeaf}) {
        final root = _DepthSchemaNode();
        var cur = root;
        for (var i = 0; i < hops; i++) {
          final next = _DepthSchemaNode();
          cur.next = next;
          cur = next;
        }
        onLeaf?.call(cur);
        return root;
      }

      // Depth 31 leaf -> scalar array/map at depth 32 succeeds and round-trips.
      final sArrOk = depthSchema.encode(
        buildSchemaChain(31, onLeaf: (leaf) => leaf.nums = [42]),
      );
      expect(() => depthSchema.decode(sArrOk), returnsNormally);
      final sMapOk = depthSchema.encode(
        buildSchemaChain(31, onLeaf: (leaf) => leaf.labels = {'k': 1}),
      );
      expect(() => depthSchema.decode(sMapOk), returnsNormally);

      // Depth 32 leaf -> scalar-only succeeds, but array/map at depth 33 must throw.
      final sScalarOk = depthSchema.encode(
        buildSchemaChain(32, onLeaf: (leaf) => leaf.id = 7),
      );
      expect(() => depthSchema.decode(sScalarOk), returnsNormally);
      expect(
        () => depthSchema.encode(
          buildSchemaChain(32, onLeaf: (leaf) => leaf.nums = [42]),
        ),
        throwsA(isA<OmniBufSerializeException>()),
      );
      expect(
        () => depthSchema.encode(
          buildSchemaChain(32, onLeaf: (leaf) => leaf.labels = {'k': 1}),
        ),
        throwsA(isA<OmniBufSerializeException>()),
      );

      // Tier 2: ProtobufOmniBufCodec
      _PbDepthNode buildPbChain(int hops,
          {void Function(_PbDepthNode)? onLeaf}) {
        final root = _PbDepthNode();
        var cur = root;
        for (var i = 0; i < hops; i++) {
          final next = _PbDepthNode();
          cur.setField(2, next);
          cur = next;
        }
        onLeaf?.call(cur);
        return root;
      }

      final pbArrOk = ProtobufOmniBufCodec.encode(
        buildPbChain(31,
            onLeaf: (leaf) => (leaf.getField(3) as List<int>).add(1)),
      );
      expect(
        () => ProtobufOmniBufCodec.decodeInto(pbArrOk, _PbDepthNode()),
        returnsNormally,
      );
      final pbMapOk = ProtobufOmniBufCodec.encode(
        buildPbChain(
          31,
          onLeaf: (leaf) => (leaf.getField(4) as Map<String, int>)['k'] = 1,
        ),
      );
      expect(
        () => ProtobufOmniBufCodec.decodeInto(pbMapOk, _PbDepthNode()),
        returnsNormally,
      );
      expect(
        () => ProtobufOmniBufCodec.encode(
          buildPbChain(
            32,
            onLeaf: (leaf) => (leaf.getField(3) as List<int>).add(1),
          ),
        ),
        throwsA(isA<OmniBufSerializeException>()),
      );
      expect(
        () => ProtobufOmniBufCodec.encode(
          buildPbChain(
            32,
            onLeaf: (leaf) => (leaf.getField(4) as Map<String, int>)['k'] = 1,
          ),
        ),
        throwsA(isA<OmniBufSerializeException>()),
      );

      // Tier 1: Generated eager messages (scalar array & map at depth 32).
      final t1Arr = gen_conf.TestAllTypes(f10Uint32Arr: [1]);
      final t1Map = gen_conf.TestAllTypes(f12MapStrUint: {'k': 1});
      expect(
        () => t1Arr.encodeInto(OmniBufWriter(), depth: 31),
        returnsNormally,
      );
      expect(
        () => t1Map.encodeInto(OmniBufWriter(), depth: 31),
        returnsNormally,
      );
      expect(
        () => t1Arr.encodeInto(OmniBufWriter(), depth: 32),
        throwsA(isA<OmniBufSerializeException>()),
      );
      expect(
        () => t1Map.encodeInto(OmniBufWriter(), depth: 32),
        throwsA(isA<OmniBufSerializeException>()),
      );

      // End-to-end Tier 1 recursive SchemaMeta: 16 map<uint, SchemaMeta> hops = depth 32.
      gen_meta.SchemaMeta buildGenMetaChain(int hops,
          {required bool addFieldsAtLeaf}) {
        final root = gen_meta.SchemaMeta(typeName: 'n0');
        var cur = root;
        for (var i = 1; i <= hops; i++) {
          final next = gen_meta.SchemaMeta(typeName: 'n$i');
          cur.children[1] = next;
          cur = next;
        }
        if (addFieldsAtLeaf) {
          cur.fields[1] = 'leaf_field';
        }
        return root;
      }

      expect(
        () => buildGenMetaChain(15, addFieldsAtLeaf: true).encode(),
        returnsNormally,
      );
      expect(
        () => buildGenMetaChain(16, addFieldsAtLeaf: false).encode(),
        returnsNormally,
      );
      expect(
        () => buildGenMetaChain(16, addFieldsAtLeaf: true).encode(),
        throwsA(isA<OmniBufSerializeException>()),
      );
    });

    test(
        'multi-branch cyclic SchemaMeta is non-exponential and bounded across all 3 tiers',
        () {
      // Tier 3: 4-branch self-recursive OmniBufSchema
      late final OmniBufSchema<_MultiBranchObj> multiSchema;
      multiSchema = OmniBufSchema<_MultiBranchObj>(
        name: 'MultiBranch',
        create: _MultiBranchObj.new,
        fields: [
          OmniFieldDef(
            id: 1,
            name: 'name',
            kind: OmniFieldKind.string,
            get: (m) => m.name,
            set: (m, v) => m.name = v as String,
          ),
          OmniFieldDef(
            id: 2,
            name: 'b1',
            kind: OmniFieldKind.message,
            subSchema: () => multiSchema,
            get: (m) => m.b1,
            set: (m, v) => m.b1 = v as _MultiBranchObj?,
          ),
          OmniFieldDef(
            id: 3,
            name: 'b2',
            kind: OmniFieldKind.message,
            subSchema: () => multiSchema,
            get: (m) => m.b2,
            set: (m, v) => m.b2 = v as _MultiBranchObj?,
          ),
          OmniFieldDef(
            id: 4,
            name: 'b3',
            kind: OmniFieldKind.message,
            subSchema: () => multiSchema,
            get: (m) => m.b3,
            set: (m, v) => m.b3 = v as _MultiBranchObj?,
          ),
          OmniFieldDef(
            id: 5,
            name: 'b4',
            kind: OmniFieldKind.message,
            subSchema: () => multiSchema,
            get: (m) => m.b4,
            set: (m, v) => m.b4 = v as _MultiBranchObj?,
          ),
        ],
      );

      final sw = Stopwatch()..start();
      final staticMeta3 = multiSchema.buildSchemaMeta(maxDepth: 30);
      expect(_countSchemaMetaNodes(staticMeta3), 1);

      final instance3 = _MultiBranchObj()
        ..name = 'root'
        ..b1 = (_MultiBranchObj()
          ..name = 'child_b1'
          ..b3 = (_MultiBranchObj()..name = 'leaf_b3'));
      final wire3 = multiSchema.encode(
        instance3,
        options: EncodeOptions.selfDescribingDefaults,
      );
      final readMeta3 = SchemaMeta.readFromPacket(wire3)!;
      expect(_countSchemaMetaNodes(readMeta3), 3);
      final blind3 = decodeBlind(wire3);
      expect(blind3['name'], 'root');
      final b1Map = blind3['b1'] as Map<String, Object?>;
      expect(b1Map['name'], 'child_b1');
      final b3Map = b1Map['b3'] as Map<String, Object?>;
      expect(b3Map['name'], 'leaf_b3');

      // Tier 2: 4-branch self-recursive GeneratedMessage
      final staticMeta2 = ProtobufOmniBufCodec.buildSchemaMeta(
        _PbMultiBranchNode.create().info_,
        maxDepth: 30,
      );
      expect(_countSchemaMetaNodes(staticMeta2), 1);

      final instance2 = _PbMultiBranchNode()
        ..setField(1, 'pb_root')
        ..setField(
          2,
          _PbMultiBranchNode()
            ..setField(1, 'pb_b1')
            ..setField(5, _PbMultiBranchNode()..setField(1, 'pb_b4')),
        );
      final wire2 = ProtobufOmniBufCodec.encode(
        instance2,
        options: EncodeOptions.selfDescribingDefaults,
      );
      final readMeta2 = SchemaMeta.readFromPacket(wire2)!;
      expect(_countSchemaMetaNodes(readMeta2), 3);
      final blind2 = decodeBlind(wire2);
      expect(blind2['name'], 'pb_root');
      final pbB1 = blind2['b1'] as Map<String, Object?>;
      expect(pbB1['name'], 'pb_b1');
      final pbB4 = pbB1['b4'] as Map<String, Object?>;
      expect(pbB4['name'], 'pb_b4');

      // Tier 1: Generated recursive SchemaMeta
      final staticMeta1 = gen_meta.SchemaMeta.buildSchemaMeta(maxDepth: 30);
      expect(_countSchemaMetaNodes(staticMeta1), 1);

      final instance1 = gen_meta.SchemaMeta(
        typeName: 'gen_root',
        children: {
          1: gen_meta.SchemaMeta(typeName: 'gen_child'),
        },
      );
      final wire1 = instance1.encode(
        options: EncodeOptions.selfDescribingDefaults,
      );
      final readMeta1 = SchemaMeta.readFromPacket(wire1)!;
      expect(_countSchemaMetaNodes(readMeta1), 2);
      final blind1 = decodeBlind(wire1);
      expect(blind1['type_name'], 'gen_root');
      final genChildren = blind1['children'] as Map<String, Object?>;
      expect(
        (genChildren['1'] as Map<String, Object?>)['type_name'],
        'gen_child',
      );

      sw.stop();
      expect(sw.elapsedMilliseconds, lessThan(2000));
    });

    test(
      'TreeNode depth-32 submsg decodes but re-encoding preserveEmpty containers throws OmniBufSerializeException',
      () {
        // Crucible regression 0496b18c0f86ef0b: 32 nested primary submessages (leaf id=1 at depth 32).
        final depth32Hex =
            '9981997d997999759971996d996999659961995d995999559951994d99499945'
            '9941993d993999359931992d992999259921991d991999159911990d990999052103';
        final depth32 = Uint8List(depth32Hex.length ~/ 2);
        for (var i = 0; i < depth32.length; i++) {
          depth32[i] =
              int.parse(depth32Hex.substring(i * 2, i * 2 + 2), radix: 16);
        }

        late final OmniBufSchema<_DepthTreeNode> schema;
        schema = OmniBufSchema<_DepthTreeNode>(
          name: 'TreeNode',
          create: _DepthTreeNode.new,
          fields: [
            OmniFieldDef(
              id: 1,
              name: 'id',
              kind: OmniFieldKind.uint32,
              get: (m) => m.id,
              set: (m, v) => m.id = v as int,
            ),
            OmniFieldDef(
              id: 4,
              name: 'primary',
              kind: OmniFieldKind.message,
              subSchema: () => schema,
              get: (m) => m.primary,
              set: (m, v) => m.primary = v as _DepthTreeNode?,
            ),
            OmniFieldDef(
              id: 5,
              name: 'children',
              kind: OmniFieldKind.repeated,
              elementKind: OmniFieldKind.message,
              subSchema: () => schema,
              preserveEmpty: true,
              get: (m) => m.children,
              set: (m, v) => m.children = (v as List).cast<_DepthTreeNode>(),
            ),
            OmniFieldDef(
              id: 6,
              name: 'branches',
              kind: OmniFieldKind.repeated,
              elementKind: OmniFieldKind.message,
              subSchema: () => schema,
              preserveEmpty: true,
              get: (m) => m.branches,
              set: (m, v) => m.branches = (v as List).cast<_DepthTreeNode>(),
            ),
            OmniFieldDef(
              id: 7,
              name: 'labels',
              kind: OmniFieldKind.map,
              keyKind: OmniFieldKind.string,
              valueKind: OmniFieldKind.uint64,
              preserveEmpty: true,
              get: (m) => m.labels,
              set: (m, v) => m.labels = (v as Map).cast<String, int>(),
            ),
          ],
        );

        final decoded32 = schema.decode(depth32);
        expect(
          () => schema.encode(decoded32),
          throwsA(isA<OmniBufSerializeException>()),
        );

        // Depth 31 (64 bytes): both decode and re-encode succeed cleanly.
        final depth31 = Uint8List.sublistView(depth32, 2);
        final decoded31 = schema.decode(depth31);
        final reencoded31 = schema.encode(decoded31);
        expect(decodeBlind(reencoded31), isNotEmpty);
      },
    );
  });
}

class _DepthTreeNode {
  int id = 0;
  _DepthTreeNode? primary;
  List<_DepthTreeNode> children = <_DepthTreeNode>[];
  List<_DepthTreeNode> branches = <_DepthTreeNode>[];
  Map<String, int> labels = <String, int>{};
}
