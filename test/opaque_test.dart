import 'dart:typed_data';

import 'package:omnibuf/omnibuf.dart';
import 'package:omnibuf/src/generated/omnibuf/bench/peer.omnibuf.dart'
    as gen_peer;
import 'package:omnibuf/src/generated/omnibuf/conformance/conformance.omnibuf.dart'
    as gen_conf;
import 'package:omnibuf/src/generated/omnibuf/conformance/editions_2023.omnibuf.dart'
    as gen_e23;
import 'package:test/test.dart';

void main() {
  group('Tier 1 Generated Messages, Opaque Views & Wire Splicing', () {
    test('round-trips PeerUpdate, verifies Opaque getters and splices cleanly',
        () {
      final peer = gen_peer.PeerUpdate(
        asn: 64512,
        routerId: 'edge-rtr-fra01',
        active: true,
        uptimeSec: -1, // uint64 max
        rssiDbm: -62,
        cpuLoad: 0.42875,
        tags: ['tier1', 'ebgp'],
        prefixes: [167772160, 3232235520],
        location: gen_peer.Location(
          region: 'eu-central-1',
          datacenter: 'FRA-FR5',
          city: 'Frankfurt',
          rack: 42,
          latitude: 50.1109,
          longitude: 8.6821,
        ),
        neighbors: [
          gen_peer.Neighbor(
            peerAsn: 3356,
            router: 'ae0.fra1.level3.net',
            latencyUs: 850,
            established: true,
          ),
        ],
        sequence: 9876543210,
      );

      final wire = peer.encode();
      final decoded = gen_peer.PeerUpdate.decode(wire);
      expect(decoded.asn, 64512);
      expect(decoded.uptimeSec, -1);
      expect(decoded.location?.city, 'Frankfurt');
      expect(decoded.neighbors.single.router, 'ae0.fra1.level3.net');

      final op = gen_peer.OpaquePeerUpdate(wire);
      expect(op.locationOpaque?.city, 'Frankfurt');
      op.sequence = op.sequence + 1;
      final spliced = op.marshalAppend();
      final after = gen_peer.PeerUpdate.decode(spliced);
      expect(after.sequence, 9876543211);
      expect(after.location?.city, 'Frankfurt');
    });

    test('replace vs merge mode', () {
      final a = gen_conf.AllTypesSubMsg(id: 1, label: 'first', flag: true);
      final b = gen_conf.AllTypesSubMsg(score: -42);

      final target = gen_conf.AllTypesSubMsg.decode(a.encode());
      target.decodeInto(b.encode(), options: DecodeOptions.mergeDefaults);
      expect(target.id, 1);
      expect(target.label, 'first');
      expect(target.flag, isTrue);
      expect(target.score, -42);

      target.decodeInto(b.encode(), options: DecodeOptions.defaults);
      expect(target.id, 0);
      expect(target.label, '');
      expect(target.flag, isFalse);
      expect(target.score, -42);
    });

    test('marshalInto validates rawBytes by default and allows opt-out', () {
      final w = OmniBufWriter()
        ..writeTag(2, WireType.string)
        ..writeVarint(2)
        ..writeByte(0xFF)
        ..writeByte(0xFE);
      final badBytes = w.toBytes();
      final op = gen_peer.OpaquePeerUpdate(badBytes);

      expect(
        () => op.marshalInto(OmniBufWriter()),
        throwsA(isA<OmniBufInvalidUtf8Exception>()),
      );
      final uncheckedWriter = OmniBufWriter();
      op.marshalInto(uncheckedWriter, validate: false);
      expect(uncheckedWriter.toBytes(), badBytes);
    });

    test(
        'marshalAppend skips deep validation by default while tryMarshal validates',
        () {
      final w = OmniBufWriter()
        ..writeTag(2, WireType.string)
        ..writeVarint(2)
        ..writeByte(0xFF)
        ..writeByte(0xFE);
      final badBytes = w.toBytes();
      final op = gen_peer.OpaquePeerUpdate(badBytes);

      // Default marshalAppend skips deep UTF-8 scan for speed
      expect(op.marshalAppend(), badBytes);
      // Explicit validate: true and tryMarshal reject invalid UTF-8
      expect(
        () => op.marshalAppend(null, true),
        throwsA(isA<OmniBufInvalidUtf8Exception>()),
      );
      expect(
        () => op.tryMarshal(),
        throwsA(isA<OmniBufInvalidUtf8Exception>()),
      );
    });

    test('generated Opaque array and map getters reject trailing bytes', () {
      // Field 10: f10_uint32_arr with 1 element + 1 trailing byte
      final aw = OmniBufWriter();
      aw.writeTag(10, WireType.array);
      final aSlot = aw.reserveLen2();
      aw.writeByte(WireType.uint);
      aw.writeVarint(1);
      aw.writeVarint(42);
      aw.writeByte(0x99); // trailing byte
      aw.patchLen2(aSlot);
      expect(
        () => gen_conf.OpaqueTestAllTypes(aw.toBytes()).f10Uint32Arr,
        throwsA(isA<OmniBufParseException>()),
      );

      // Field 12: f12_map_str_uint with 1 entry + 1 trailing byte
      final mw = OmniBufWriter();
      mw.writeTag(12, WireType.map);
      final mSlot = mw.reserveLen2();
      mw.writeByte(WireType.string);
      mw.writeByte(WireType.uint);
      mw.writeVarint(1);
      mw.writeString('k');
      mw.writeVarint(7);
      mw.writeByte(0x99); // trailing byte
      mw.patchLen2(mSlot);
      expect(
        () => gen_conf.OpaqueTestAllTypes(mw.toBytes()).f12MapStrUint,
        throwsA(isA<OmniBufParseException>()),
      );
    });

    test(
        'rejects corrupt Field #0 in Opaque scanners, spliceFields, marshalAppend, and marshalInto',
        () {
      // Corrupt Field #0: SchemaMeta.fields (field #2) has WireString instead of WireMap.
      final badTypeW = OmniBufWriter()..writeByte(WireType.field0EncodedTag);
      final badTypeSlot = badTypeW.reserveLen2();
      badTypeW.writeTag(2, WireType.string);
      badTypeW.writeString('not-a-map');
      badTypeW.patchLen2(badTypeSlot);
      badTypeW.writeTag(1, WireType.uint);
      badTypeW.writeVarint(7);
      final badField0Type = badTypeW.toBytes();

      // Corrupt Field #0: invalid UTF-8 in SchemaMeta.type_name.
      final badUtf8W = OmniBufWriter()..writeByte(WireType.field0EncodedTag);
      final badUtf8Slot = badUtf8W.reserveLen2();
      badUtf8W.writeTag(1, WireType.string);
      badUtf8W.writeVarint(2);
      badUtf8W.writeByte(0xFF);
      badUtf8W.writeByte(0xFE);
      badUtf8W.patchLen2(badUtf8Slot);
      badUtf8W.writeTag(1, WireType.uint);
      badUtf8W.writeVarint(7);
      final badField0Utf8 = badUtf8W.toBytes();

      final patchBytes = (OmniBufWriter()
            ..writeTag(1, WireType.uint)
            ..writeVarint(99))
          .toBytes();

      for (final bad in [badField0Type, badField0Utf8]) {
        expect(
          () => findLastField(bad, 1),
          throwsA(isA<OmniBufParseException>()),
        );
        expect(
          () => findAllFields(bad, 1),
          throwsA(isA<OmniBufParseException>()),
        );
        expect(
          () => findLastFieldWithWireType(bad, 1, WireType.uint),
          throwsA(isA<OmniBufParseException>()),
        );
        expect(
          () => findLastBoolField(bad, 5),
          throwsA(isA<OmniBufParseException>()),
        );
        expect(
          () => findLastOneofField(bad, const {1: WireType.uint}),
          throwsA(isA<OmniBufParseException>()),
        );
        expect(
          () => findActiveOneofSubMsgFields(bad, 8, const {8: WireType.subMsg}),
          throwsA(isA<OmniBufParseException>()),
        );
        expect(
          () => spliceFields(bad, const [], validate: false),
          throwsA(isA<OmniBufParseException>()),
        );
        expect(
          () => spliceFields(bad, [FieldPatch(1, patchBytes)], validate: false),
          throwsA(isA<OmniBufParseException>()),
        );

        final opClean = gen_conf.OpaqueTestAllTypes(bad);
        expect(() => opClean.f1Uint32, throwsA(isA<OmniBufParseException>()));
        expect(
          () => opClean.marshalAppend(),
          throwsA(isA<OmniBufParseException>()),
        );
        expect(
          () => opClean.marshalInto(OmniBufWriter(), validate: false),
          throwsA(isA<OmniBufParseException>()),
        );

        final opDirty = gen_conf.OpaqueTestAllTypes(bad)..f1Uint32 = 99;
        expect(
          () => opDirty.marshalAppend(),
          throwsA(isA<OmniBufParseException>()),
        );
        expect(
          () => opDirty.marshalInto(OmniBufWriter(), validate: false),
          throwsA(isA<OmniBufParseException>()),
        );
      }
    });

    test(
        'rejects split truncated submessage segments in Opaque multi-occurrence merge',
        () {
      // Two occurrences of field #8 (WireSubMsg):
      // Segment 1 has tag(1, WireUint) with NO value byte (truncated).
      // Segment 2 has 0x05 (varint 2), which would hide the truncation if blindly concatenated.
      final seg1 = (OmniBufWriter()..writeTag(1, WireType.uint)).toBytes();
      final seg2 = Uint8List.fromList([0x05]);

      final w = OmniBufWriter()
        ..writeTag(8, WireType.subMsg)
        ..writeBytes(seg1)
        ..writeTag(8, WireType.subMsg)
        ..writeBytes(seg2);
      final splitPkt = w.toBytes();

      expect(
        () => gen_conf.OpaqueTestAllTypes(splitPkt).f8SubMsgOpaque,
        throwsA(isA<OmniBufParseException>()),
      );
      expect(
        () => gen_conf.OpaqueTestAllTypes(splitPkt).f8SubMsg,
        throwsA(isA<OmniBufParseException>()),
      );

      // Same split-segment attack on a oneof submessage field (#17 choice_child).
      final oneofW = OmniBufWriter()
        ..writeTag(17, WireType.subMsg)
        ..writeBytes(seg1)
        ..writeTag(17, WireType.subMsg)
        ..writeBytes(seg2);
      final splitOneof = oneofW.toBytes();
      expect(
        () => gen_e23.OpaqueTestEditions2023(splitOneof).choiceChildOpaque,
        throwsA(isA<OmniBufParseException>()),
      );
      expect(
        () => gen_e23.OpaqueTestEditions2023(splitOneof).choiceChild,
        throwsA(isA<OmniBufParseException>()),
      );
    });

    test(
        'enforces exact maxDepth = 32 without off-by-one in Opaque submessages',
        () {
      Uint8List wrapUnknownSubMsgs(int layers) {
        var inner = Uint8List(0);
        for (var i = 0; i < layers; i++) {
          final w = OmniBufWriter()
            ..writeTag(99, WireType.subMsg)
            ..writeBytes(inner);
          inner = w.toBytes();
        }
        return inner;
      }

      // Field #8 (f8_sub_msg) itself is depth 1:
      // 31 nested layers inside -> total depth 32 (valid).
      final body31 = wrapUnknownSubMsgs(31);
      final valid32 = (OmniBufWriter()
            ..writeTag(8, WireType.subMsg)
            ..writeBytes(body31))
          .toBytes();
      expect(() => gen_conf.TestAllTypes.decode(valid32), returnsNormally);
      expect(
        () => gen_conf.OpaqueTestAllTypes(valid32).f8SubMsg,
        returnsNormally,
      );

      // 32 nested layers inside -> total depth 33 (must throw OmniBufDepthLimitException).
      final body32 = wrapUnknownSubMsgs(32);
      final invalid33 = (OmniBufWriter()
            ..writeTag(8, WireType.subMsg)
            ..writeBytes(body32))
          .toBytes();
      expect(
        () => gen_conf.TestAllTypes.decode(invalid33),
        throwsA(isA<OmniBufDepthLimitException>()),
      );
      expect(
        () => gen_conf.OpaqueTestAllTypes(invalid33).f8SubMsg,
        throwsA(isA<OmniBufDepthLimitException>()),
      );

      // Multi-occurrence f8SubMsgOpaque must also reject a segment at total depth 33.
      final multiInvalid33 = (OmniBufWriter()
            ..writeTag(8, WireType.subMsg)
            ..writeBytes(body32)
            ..writeTag(8, WireType.subMsg)
            ..writeVarint(0))
          .toBytes();
      expect(
        () => gen_conf.OpaqueTestAllTypes(multiInvalid33).f8SubMsgOpaque,
        throwsA(isA<OmniBufDepthLimitException>()),
      );
    });
  });
}
