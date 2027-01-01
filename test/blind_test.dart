import 'dart:typed_data';

import 'package:omnibuf/omnibuf.dart';
import 'package:test/test.dart';

Uint8List _hexToBytes(String hex) {
  final out = Uint8List(hex.length ~/ 2);
  for (var i = 0; i < out.length; i++) {
    out[i] = int.parse(hex.substring(i * 2, i * 2 + 2), radix: 16);
  }
  return out;
}

void main() {
  group('Tier 4 Blind Decode & Container Shape Unification', () {
    test('unifies empty nested array shapes and rejects conflicting elements',
        () {
      // Field 1: two WireArray-of-WireArray occurrences:
      // 1st is empty outer array -> shape A(13)
      // 2nd is [[1, 2]] -> shape A(13:A(0))
      final w = OmniBufWriter();
      w.writeTag(1, WireType.array);
      final s1 = w.reserveLen2();
      w.writeByte(WireType.array);
      w.writeVarint(0);
      w.patchLen2(s1);

      w.writeTag(1, WireType.array);
      final s2 = w.reserveLen2();
      w.writeByte(WireType.array);
      w.writeVarint(1);
      final innerSlot = w.reserveLen2();
      w.writeByte(WireType.uint);
      w.writeVarint(2);
      w.writeVarint(1);
      w.writeVarint(2);
      w.patchLen2(innerSlot);
      w.patchLen2(s2);

      final decoded = decodeBlind(w.toBytes());
      expect(decoded['field_1'], [
        [1, 2],
      ]);

      // True conflict: A(13:A(0)) followed by A(13:A(1)) must still throw.
      w.writeTag(1, WireType.array);
      final s3 = w.reserveLen2();
      w.writeByte(WireType.array);
      w.writeVarint(1);
      final badInner = w.reserveLen2();
      w.writeByte(WireType.sint);
      w.writeVarint(1);
      w.writeSint(-1);
      w.patchLen2(badInner);
      w.patchLen2(s3);
      expect(
        () => decodeBlind(w.toBytes()),
        throwsA(isA<OmniBufParseException>()),
      );
    });

    test('unifies empty nested map shapes and rejects conflicting value shapes',
        () {
      // Field 1: empty map<string, array> followed by {'a': [7]}
      final w = OmniBufWriter();
      w.writeTag(1, WireType.map);
      final s1 = w.reserveLen2();
      w.writeByte(WireType.string);
      w.writeByte(WireType.array);
      w.writeVarint(0);
      w.patchLen2(s1);

      w.writeTag(1, WireType.map);
      final s2 = w.reserveLen2();
      w.writeByte(WireType.string);
      w.writeByte(WireType.array);
      w.writeVarint(1);
      w.writeString('a');
      final arrSlot = w.reserveLen2();
      w.writeByte(WireType.uint);
      w.writeVarint(1);
      w.writeVarint(7);
      w.patchLen2(arrSlot);
      w.patchLen2(s2);

      final decoded = decodeBlind(w.toBytes());
      expect(decoded['field_1'], {
        'a': [7],
      });

      // Appending a map<string, array<sint>> conflicts with M(10,13:A(0)).
      w.writeTag(1, WireType.map);
      final s3 = w.reserveLen2();
      w.writeByte(WireType.string);
      w.writeByte(WireType.array);
      w.writeVarint(1);
      w.writeString('b');
      final badArrSlot = w.reserveLen2();
      w.writeByte(WireType.sint);
      w.writeVarint(1);
      w.writeSint(-3);
      w.patchLen2(badArrSlot);
      w.patchLen2(s3);
      expect(
        () => decodeBlind(w.toBytes()),
        throwsA(isA<OmniBufParseException>()),
      );
    });

    test('rejects WireExtended and rejects non-finite floats in JSON output',
        () {
      // Top-level WireExtended (fnum=1, wt=15, len=2, extType=1, payload=0xAA)
      final extW = OmniBufWriter()
        ..writeTag(1, WireType.extended)
        ..writeVarint(2)
        ..writeByte(1)
        ..writeByte(0xAA);
      expect(
        () => decodeBlind(extW.toBytes()),
        throwsA(isA<OmniBufParseException>()),
      );

      // Non-finite float64 values succeed in decodeBlind but throw
      // OmniBufNonFiniteFloatException in decodeBlindJson.
      for (final val in [
        double.nan,
        double.infinity,
        double.negativeInfinity,
      ]) {
        final fw = OmniBufWriter()
          ..writeTag(1, WireType.float64)
          ..writeFloat64(val);
        final wire = fw.toBytes();
        expect(decodeBlind(wire)['field_1'], isA<double>());
        expect(
          () => decodeBlindJson(wire),
          throwsA(isA<OmniBufNonFiniteFloatException>()),
        );
      }

      // Non-finite float32 values succeed in decodeBlind but throw
      // OmniBufNonFiniteFloatException in decodeBlindJson.
      for (final val in [
        double.nan,
        double.infinity,
        double.negativeInfinity,
      ]) {
        final fw = OmniBufWriter()
          ..writeTag(1, WireType.float32)
          ..writeFloat32(val);
        final wire = fw.toBytes();
        expect(decodeBlind(wire)['field_1'], isA<BlindFloat32>());
        expect(
          () => decodeBlindJson(wire),
          throwsA(isA<OmniBufNonFiniteFloatException>()),
        );
      }

      // Crucible regression: 208-byte packet with float32 +Infinity.
      final cruciblePkt = _hexToBytes(
        '1936025d2a02000a17031366315f75696e743332051366325f75696e74363407136633'
        '5f73696e743332091366345f73696e7436340b0f66355f626f6f6c0d1366365f737472'
        '696e670f1166375f6279746573111566385f7375625f6d736719216631325f6d61705f'
        '7374725f75696e741d176631345f666c6f6174363429216632305f6f766572666c6f77'
        '5f737472b602310007000d8c014b00000000005e80dd7500000000741e780dd2035219'
        '1b086300feffffff000000004100000000200000000062030000807f7602050a01',
      );
      expect(decodeBlind(cruciblePkt), isA<Map<String, Object?>>());
      expect(
        () => decodeBlindJson(cruciblePkt),
        throwsA(isA<OmniBufNonFiniteFloatException>()),
      );
    });

    test('formats float32 shortest round-trip decimal in JSON output', () {
      final bd = ByteData(4);
      final cases = <(int, String)>[
        (0x358637bd, '{"field_13":0.000001}'),
        (0x358637bc, '{"field_13":9.999999e-7}'),
        (0x51ba43b7, '{"field_13":100000000000}'),
        (0x58635fa9, '{"field_13":1000000000000000}'),
        (0x60ad78ec, '{"field_13":100000000000000000000}'),
        (0x62506d97, '{"field_13":961204900000000000000}'),
        (0x6258d727, '{"field_13":1e+21}'),
        (0x00000001, '{"field_13":1e-45}'),
        (0x7f7fffff, '{"field_13":3.4028235e+38}'),
      ];
      for (final (bits, expected) in cases) {
        bd.setUint32(0, bits, Endian.little);
        final w = OmniBufWriter()
          ..writeTag(13, WireType.float32)
          ..writeFloat32(bd.getFloat32(0, Endian.little));
        expect(decodeBlindJson(w.toBytes()), equals(expected));
      }
    });
  });

  group('Field #0 SchemaMeta Resolution', () {
    test('empty-string tombstones across multiple blocks clear inherited names',
        () {
      final w = OmniBufWriter();
      // Parent Field #0: children[1].fields = {1: 'inherited_name'}
      SchemaMeta(
        children: {
          1: SchemaMeta(fields: {1: 'inherited_name'}),
        },
      ).writeField0(w);

      // Field #1 submessage with TWO Field #0 blocks:
      // Block 1 sets {1: 'temp_name'}, Block 2 sets {1: ''} tombstone.
      w.writeTag(1, WireType.subMsg);
      final subSlot = w.reserveLen2();
      SchemaMeta(fields: {1: 'temp_name'}).writeField0(w);
      SchemaMeta(fields: {1: ''}).writeField0(w);
      w.writeTag(1, WireType.uint);
      w.writeVarint(42);
      w.patchLen2(subSlot);

      final decoded = decodeBlind(w.toBytes());
      final child = decoded['field_1'] as Map<String, Object?>;
      expect(child.containsKey('inherited_name'), isFalse);
      expect(child['field_1'], 42);
    });

    test('rejects nested Field #0 inside SchemaMeta', () {
      // Outer Field #0 containing an inner Field #0
      final innerMeta = OmniBufWriter();
      SchemaMeta(typeName: 'Inner').writeField0(innerMeta);
      final outer = OmniBufWriter()
        ..writeByte(WireType.field0EncodedTag)
        ..writeBytes(innerMeta.toBytes());
      final pkt = outer.toBytes();

      expect(
        () => decodeBlind(pkt),
        throwsA(isA<OmniBufParseException>()),
      );
      expect(
        () => validatePacket(pkt),
        throwsA(isA<OmniBufParseException>()),
      );
      expect(
        () => SchemaMeta.readFromPacket(pkt),
        throwsA(isA<OmniBufParseException>()),
      );
    });
  });
}
