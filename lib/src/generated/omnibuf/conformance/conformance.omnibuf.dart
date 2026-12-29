// GENERATED CODE - DO NOT MODIFY BY HAND.
// Source: omnibuf/conformance/conformance.proto
// ignore_for_file: unused_import, constant_identifier_names, non_constant_identifier_names, prefer_final_locals, unnecessary_this, camel_case_types

import 'dart:typed_data';

import 'package:omnibuf/omnibuf.dart' as ob;

abstract final class WireFormat {
  static const int WIRE_FORMAT_UNSPECIFIED = 0;
  static const int WIRE_FORMAT_OMNIBUF = 1;
  static const int WIRE_FORMAT_JSON = 2;
}

abstract final class TestTier {
  static const int TEST_TIER_UNSPECIFIED = 0;
  static const int TEST_TIER_PLUGIN = 1;
  static const int TEST_TIER_PROTOBUF_TYPES = 2;
  static const int TEST_TIER_ANNOTATED_STRUCT = 3;
  static const int TEST_TIER_BLIND = 4;
}

class ConformanceRequest {
  String testName;
  String messageType;
  int tier;
  int requestedOutputFormat;
  Uint8List omnibufPayload;
  String jsonPayload;
  bool selfDescribing;
  bool testOpaqueSplice;
  bool testOpaqueSpliceShrink;

  ConformanceRequest({
    this.testName = '',
    this.messageType = '',
    this.tier = 0,
    this.requestedOutputFormat = 0,
    Uint8List? omnibufPayload,
    this.jsonPayload = '',
    this.selfDescribing = false,
    this.testOpaqueSplice = false,
    this.testOpaqueSpliceShrink = false,
  }) : this.omnibufPayload = omnibufPayload ?? Uint8List(0);

  void reset() {
    this.testName = '';
    this.messageType = '';
    this.tier = 0;
    this.requestedOutputFormat = 0;
    this.omnibufPayload = Uint8List(0);
    this.jsonPayload = '';
    this.selfDescribing = false;
    this.testOpaqueSplice = false;
    this.testOpaqueSpliceShrink = false;
  }

  int estimateBodyBytes([int depth = 0]) {
    if (depth > ob.DecodeOptions.defaultMaxDepth) {
      throw const ob.OmniBufSerializeException(
          'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
    }
    var n = 32;
    n += this.testName.length;
    n += this.messageType.length;
    n += this.omnibufPayload.length;
    n += this.jsonPayload.length;
    return n;
  }

  static ob.SchemaMeta buildSchemaMeta(
      {int maxDepth = 16, Set<String>? visited}) {
    final fields = <int, String>{
      1: 'test_name',
      2: 'message_type',
      3: 'tier',
      4: 'requested_output_format',
      5: 'omnibuf_payload',
      6: 'json_payload',
      7: 'self_describing',
      8: 'test_opaque_splice',
      9: 'test_opaque_splice_shrink',
    };
    return ob.SchemaMeta(
        typeName: 'omnibuf.conformance.ConformanceRequest', fields: fields);
  }

  ob.SchemaMeta buildInstanceSchemaMeta({int maxDepth = 30}) {
    final meta =
        ob.SchemaMeta(typeName: 'omnibuf.conformance.ConformanceRequest');
    populateSchemaMeta(meta, maxDepth, Set<Object>.identity());
    return meta;
  }

  void populateSchemaMeta(
      ob.SchemaMeta target, int maxDepth, Set<Object> visiting) {
    if (!visiting.add(this)) {
      throw const ob.OmniBufSerializeException(
          'cyclic message graph detected while building SchemaMeta');
    }
    try {
      if (target.typeName.isEmpty) {
        target.typeName = 'omnibuf.conformance.ConformanceRequest';
      }
      target.fields[1] = 'test_name';
      target.fields[2] = 'message_type';
      target.fields[3] = 'tier';
      target.fields[4] = 'requested_output_format';
      target.fields[5] = 'omnibuf_payload';
      target.fields[6] = 'json_payload';
      target.fields[7] = 'self_describing';
      target.fields[8] = 'test_opaque_splice';
      target.fields[9] = 'test_opaque_splice_shrink';
    } finally {
      visiting.remove(this);
    }
  }

  Uint8List encode({ob.EncodeOptions options = ob.EncodeOptions.defaults}) {
    final w = ob.OmniBufWriter(estimateBodyBytes());
    if (options.selfDescribing) {
      buildInstanceSchemaMeta().writeField0(w, maxDepth: 30);
    }
    encodeInto(w, options: options);
    return w.toBytes();
  }

  void encodeInto(ob.OmniBufWriter w,
      {ob.EncodeOptions options = ob.EncodeOptions.defaults, int depth = 0}) {
    if (depth > ob.DecodeOptions.defaultMaxDepth) {
      throw const ob.OmniBufSerializeException(
          'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
    }
    if (this.testName.isNotEmpty) {
      w.writeTag(1, ob.WireType.string);
      w.writeString(this.testName);
    }
    if (this.messageType.isNotEmpty) {
      w.writeTag(2, ob.WireType.string);
      w.writeString(this.messageType);
    }
    if (this.tier != 0) {
      w.writeTag(3, ob.WireType.sint);
      w.writeSint32(this.tier);
    }
    if (this.requestedOutputFormat != 0) {
      w.writeTag(4, ob.WireType.sint);
      w.writeSint32(this.requestedOutputFormat);
    }
    if (this.omnibufPayload.isNotEmpty) {
      w.writeTag(5, ob.WireType.bytes);
      w.writeBytes(this.omnibufPayload);
    }
    if (this.jsonPayload.isNotEmpty) {
      w.writeTag(6, ob.WireType.string);
      w.writeString(this.jsonPayload);
    }
    if (this.selfDescribing) {
      w.writeTag(7, ob.WireType.boolTrue);
    }
    if (this.testOpaqueSplice) {
      w.writeTag(8, ob.WireType.boolTrue);
    }
    if (this.testOpaqueSpliceShrink) {
      w.writeTag(9, ob.WireType.boolTrue);
    }
  }

  static ConformanceRequest decode(Uint8List data,
      {ob.DecodeOptions options = ob.DecodeOptions.defaults}) {
    final msg = ConformanceRequest();
    msg.decodeInto(data, options: options);
    return msg;
  }

  void decodeInto(Uint8List data,
      {ob.DecodeOptions options = ob.DecodeOptions.defaults}) {
    options.validatedMaxDepth();
    if (data.length > options.maxMessageBytes) {
      throw ob.OmniBufAllocationLimitException(
          'packet size ${data.length} exceeds maxMessageBytes ${options.maxMessageBytes}');
    }
    if (!options.merge) {
      reset();
    }
    final budget = ob.DecodeBudget(options.maxCollectionElements,
        maxAllocBytes: options.maxAllocBytes);
    final r = ob.OmniBufReader(data);
    decodeBody(r, 0, options, budget);
  }

  void decodeBody(ob.OmniBufReader r, int depth, ob.DecodeOptions options,
      [ob.DecodeBudget? budget]) {
    final activeBudget = budget ??
        ob.DecodeBudget(options.maxCollectionElements,
            maxAllocBytes: options.maxAllocBytes);
    while (r.hasMore) {
      final tag = r.readTag();
      final fnum = tag >> 4;
      final wt = tag & 0x0F;
      if (fnum == 0) {
        ob.validateField0SubMsg(r, depth, options.maxDepth,
            maxElements: options.maxCollectionElements, budget: activeBudget);
        continue;
      }
      switch (fnum) {
        case 1:
          if (wt != ob.WireType.string) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.testName = r.readString(budget: activeBudget);
        case 2:
          if (wt != ob.WireType.string) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.messageType = r.readString(budget: activeBudget);
        case 3:
          if (wt != ob.WireType.sint) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.tier = r.readSint32();
        case 4:
          if (wt != ob.WireType.sint) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.requestedOutputFormat = r.readSint32();
        case 5:
          if (wt != ob.WireType.bytes) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.omnibufPayload = r.readBytes(budget: activeBudget);
        case 6:
          if (wt != ob.WireType.string) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.jsonPayload = r.readString(budget: activeBudget);
        case 7:
          if (wt != ob.WireType.boolFalse && wt != ob.WireType.boolTrue) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.selfDescribing = wt == ob.WireType.boolTrue;
        case 8:
          if (wt != ob.WireType.boolFalse && wt != ob.WireType.boolTrue) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.testOpaqueSplice = wt == ob.WireType.boolTrue;
        case 9:
          if (wt != ob.WireType.boolFalse && wt != ob.WireType.boolTrue) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.testOpaqueSpliceShrink = wt == ob.WireType.boolTrue;
        default:
          ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
              maxElements: options.maxCollectionElements, budget: activeBudget);
      }
    }
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ConformanceRequest) return false;
    return this.testName == other.testName &&
        this.messageType == other.messageType &&
        this.tier == other.tier &&
        this.requestedOutputFormat == other.requestedOutputFormat &&
        ob.bytesEquals(this.omnibufPayload, other.omnibufPayload) &&
        this.jsonPayload == other.jsonPayload &&
        this.selfDescribing == other.selfDescribing &&
        this.testOpaqueSplice == other.testOpaqueSplice &&
        this.testOpaqueSpliceShrink == other.testOpaqueSpliceShrink;
  }

  @override
  int get hashCode => Object.hashAll([
        this.testName,
        this.messageType,
        this.tier,
        this.requestedOutputFormat,
        ob.bytesHash(this.omnibufPayload),
        this.jsonPayload,
        this.selfDescribing,
        this.testOpaqueSplice,
        this.testOpaqueSpliceShrink
      ]);

  @override
  String toString() =>
      'ConformanceRequest(testName: ${this.testName}, messageType: ${this.messageType}, tier: ${this.tier}, requestedOutputFormat: ${this.requestedOutputFormat}, omnibufPayload: ${this.omnibufPayload}, jsonPayload: ${this.jsonPayload}, selfDescribing: ${this.selfDescribing}, testOpaqueSplice: ${this.testOpaqueSplice}, testOpaqueSpliceShrink: ${this.testOpaqueSpliceShrink})';
}

class OpaqueConformanceRequest extends ob.OpaqueMessage {
  OpaqueConformanceRequest(super.rawBytes, {super.decodeOptions, super.depth});

  String get testName {
    final budget = ob.DecodeBudget(decodeOptions.maxCollectionElements,
        maxAllocBytes: decodeOptions.maxAllocBytes);
    if (hasPatch(1)) {
      final p = getPatch(1);
      if (p == null || p.isEmpty) return '';
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.string) {
        return '';
      }
      return r.readString(budget: budget);
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 1, ob.WireType.string,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return '';
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readString(budget: budget);
  }

  set testName(String value) {
    if (!(value.isNotEmpty)) {
      setPatch(1, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(1, ob.WireType.string);
    w.writeString(value);
    setPatch(1, w.toBytes());
  }

  String get messageType {
    final budget = ob.DecodeBudget(decodeOptions.maxCollectionElements,
        maxAllocBytes: decodeOptions.maxAllocBytes);
    if (hasPatch(2)) {
      final p = getPatch(2);
      if (p == null || p.isEmpty) return '';
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.string) {
        return '';
      }
      return r.readString(budget: budget);
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 2, ob.WireType.string,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return '';
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readString(budget: budget);
  }

  set messageType(String value) {
    if (!(value.isNotEmpty)) {
      setPatch(2, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(2, ob.WireType.string);
    w.writeString(value);
    setPatch(2, w.toBytes());
  }

  int get tier {
    if (hasPatch(3)) {
      final p = getPatch(3);
      if (p == null || p.isEmpty) return 0;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.sint) {
        return 0;
      }
      return r.readSint32();
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 3, ob.WireType.sint,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return 0;
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readSint32();
  }

  set tier(int value) {
    if (!(value != 0)) {
      setPatch(3, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(3, ob.WireType.sint);
    w.writeSint32(value);
    setPatch(3, w.toBytes());
  }

  int get requestedOutputFormat {
    if (hasPatch(4)) {
      final p = getPatch(4);
      if (p == null || p.isEmpty) return 0;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.sint) {
        return 0;
      }
      return r.readSint32();
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 4, ob.WireType.sint,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return 0;
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readSint32();
  }

  set requestedOutputFormat(int value) {
    if (!(value != 0)) {
      setPatch(4, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(4, ob.WireType.sint);
    w.writeSint32(value);
    setPatch(4, w.toBytes());
  }

  Uint8List get omnibufPayload {
    final budget = ob.DecodeBudget(decodeOptions.maxCollectionElements,
        maxAllocBytes: decodeOptions.maxAllocBytes);
    if (hasPatch(5)) {
      final p = getPatch(5);
      if (p == null || p.isEmpty) return Uint8List(0);
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.bytes) {
        return Uint8List(0);
      }
      return r.readBytes(budget: budget);
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 5, ob.WireType.bytes,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return Uint8List(0);
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readBytes(budget: budget);
  }

  set omnibufPayload(Uint8List value) {
    if (!(value.isNotEmpty)) {
      setPatch(5, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(5, ob.WireType.bytes);
    w.writeBytes(value);
    setPatch(5, w.toBytes());
  }

  String get jsonPayload {
    final budget = ob.DecodeBudget(decodeOptions.maxCollectionElements,
        maxAllocBytes: decodeOptions.maxAllocBytes);
    if (hasPatch(6)) {
      final p = getPatch(6);
      if (p == null || p.isEmpty) return '';
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.string) {
        return '';
      }
      return r.readString(budget: budget);
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 6, ob.WireType.string,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return '';
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readString(budget: budget);
  }

  set jsonPayload(String value) {
    if (!(value.isNotEmpty)) {
      setPatch(6, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(6, ob.WireType.string);
    w.writeString(value);
    setPatch(6, w.toBytes());
  }

  bool get selfDescribing {
    if (hasPatch(7)) {
      final p = getPatch(7);
      if (p == null || p.isEmpty) return false;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt == ob.WireType.boolTrue) return true;
      if (wt == ob.WireType.boolFalse) return false;
      return false;
    }
    final wt = ob.findLastBoolField(rawBytes, 7,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (wt == null) return false;
    return wt == ob.WireType.boolTrue;
  }

  set selfDescribing(bool value) {
    if (!value) {
      setPatch(7, null);
      return;
    }
    final w = ob.OmniBufWriter(8);
    w.writeTag(7, value ? ob.WireType.boolTrue : ob.WireType.boolFalse);
    setPatch(7, w.toBytes());
  }

  bool get testOpaqueSplice {
    if (hasPatch(8)) {
      final p = getPatch(8);
      if (p == null || p.isEmpty) return false;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt == ob.WireType.boolTrue) return true;
      if (wt == ob.WireType.boolFalse) return false;
      return false;
    }
    final wt = ob.findLastBoolField(rawBytes, 8,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (wt == null) return false;
    return wt == ob.WireType.boolTrue;
  }

  set testOpaqueSplice(bool value) {
    if (!value) {
      setPatch(8, null);
      return;
    }
    final w = ob.OmniBufWriter(8);
    w.writeTag(8, value ? ob.WireType.boolTrue : ob.WireType.boolFalse);
    setPatch(8, w.toBytes());
  }

  bool get testOpaqueSpliceShrink {
    if (hasPatch(9)) {
      final p = getPatch(9);
      if (p == null || p.isEmpty) return false;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt == ob.WireType.boolTrue) return true;
      if (wt == ob.WireType.boolFalse) return false;
      return false;
    }
    final wt = ob.findLastBoolField(rawBytes, 9,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (wt == null) return false;
    return wt == ob.WireType.boolTrue;
  }

  set testOpaqueSpliceShrink(bool value) {
    if (!value) {
      setPatch(9, null);
      return;
    }
    final w = ob.OmniBufWriter(8);
    w.writeTag(9, value ? ob.WireType.boolTrue : ob.WireType.boolFalse);
    setPatch(9, w.toBytes());
  }
}

class ConformanceResponse {
  String parseError;
  String serializeError;
  String runtimeError;
  String skipped;
  Uint8List omnibufPayload;
  String jsonPayload;

  ConformanceResponse({
    this.parseError = '',
    this.serializeError = '',
    this.runtimeError = '',
    this.skipped = '',
    Uint8List? omnibufPayload,
    this.jsonPayload = '',
  }) : this.omnibufPayload = omnibufPayload ?? Uint8List(0);

  void reset() {
    this.parseError = '';
    this.serializeError = '';
    this.runtimeError = '';
    this.skipped = '';
    this.omnibufPayload = Uint8List(0);
    this.jsonPayload = '';
  }

  int estimateBodyBytes([int depth = 0]) {
    if (depth > ob.DecodeOptions.defaultMaxDepth) {
      throw const ob.OmniBufSerializeException(
          'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
    }
    var n = 32;
    n += this.parseError.length;
    n += this.serializeError.length;
    n += this.runtimeError.length;
    n += this.skipped.length;
    n += this.omnibufPayload.length;
    n += this.jsonPayload.length;
    return n;
  }

  static ob.SchemaMeta buildSchemaMeta(
      {int maxDepth = 16, Set<String>? visited}) {
    final fields = <int, String>{
      1: 'parse_error',
      2: 'serialize_error',
      3: 'runtime_error',
      4: 'skipped',
      5: 'omnibuf_payload',
      6: 'json_payload',
    };
    return ob.SchemaMeta(
        typeName: 'omnibuf.conformance.ConformanceResponse', fields: fields);
  }

  ob.SchemaMeta buildInstanceSchemaMeta({int maxDepth = 30}) {
    final meta =
        ob.SchemaMeta(typeName: 'omnibuf.conformance.ConformanceResponse');
    populateSchemaMeta(meta, maxDepth, Set<Object>.identity());
    return meta;
  }

  void populateSchemaMeta(
      ob.SchemaMeta target, int maxDepth, Set<Object> visiting) {
    if (!visiting.add(this)) {
      throw const ob.OmniBufSerializeException(
          'cyclic message graph detected while building SchemaMeta');
    }
    try {
      if (target.typeName.isEmpty) {
        target.typeName = 'omnibuf.conformance.ConformanceResponse';
      }
      target.fields[1] = 'parse_error';
      target.fields[2] = 'serialize_error';
      target.fields[3] = 'runtime_error';
      target.fields[4] = 'skipped';
      target.fields[5] = 'omnibuf_payload';
      target.fields[6] = 'json_payload';
    } finally {
      visiting.remove(this);
    }
  }

  Uint8List encode({ob.EncodeOptions options = ob.EncodeOptions.defaults}) {
    final w = ob.OmniBufWriter(estimateBodyBytes());
    if (options.selfDescribing) {
      buildInstanceSchemaMeta().writeField0(w, maxDepth: 30);
    }
    encodeInto(w, options: options);
    return w.toBytes();
  }

  void encodeInto(ob.OmniBufWriter w,
      {ob.EncodeOptions options = ob.EncodeOptions.defaults, int depth = 0}) {
    if (depth > ob.DecodeOptions.defaultMaxDepth) {
      throw const ob.OmniBufSerializeException(
          'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
    }
    if (this.parseError.isNotEmpty) {
      w.writeTag(1, ob.WireType.string);
      w.writeString(this.parseError);
    }
    if (this.serializeError.isNotEmpty) {
      w.writeTag(2, ob.WireType.string);
      w.writeString(this.serializeError);
    }
    if (this.runtimeError.isNotEmpty) {
      w.writeTag(3, ob.WireType.string);
      w.writeString(this.runtimeError);
    }
    if (this.skipped.isNotEmpty) {
      w.writeTag(4, ob.WireType.string);
      w.writeString(this.skipped);
    }
    if (this.omnibufPayload.isNotEmpty) {
      w.writeTag(5, ob.WireType.bytes);
      w.writeBytes(this.omnibufPayload);
    }
    if (this.jsonPayload.isNotEmpty) {
      w.writeTag(6, ob.WireType.string);
      w.writeString(this.jsonPayload);
    }
  }

  static ConformanceResponse decode(Uint8List data,
      {ob.DecodeOptions options = ob.DecodeOptions.defaults}) {
    final msg = ConformanceResponse();
    msg.decodeInto(data, options: options);
    return msg;
  }

  void decodeInto(Uint8List data,
      {ob.DecodeOptions options = ob.DecodeOptions.defaults}) {
    options.validatedMaxDepth();
    if (data.length > options.maxMessageBytes) {
      throw ob.OmniBufAllocationLimitException(
          'packet size ${data.length} exceeds maxMessageBytes ${options.maxMessageBytes}');
    }
    if (!options.merge) {
      reset();
    }
    final budget = ob.DecodeBudget(options.maxCollectionElements,
        maxAllocBytes: options.maxAllocBytes);
    final r = ob.OmniBufReader(data);
    decodeBody(r, 0, options, budget);
  }

  void decodeBody(ob.OmniBufReader r, int depth, ob.DecodeOptions options,
      [ob.DecodeBudget? budget]) {
    final activeBudget = budget ??
        ob.DecodeBudget(options.maxCollectionElements,
            maxAllocBytes: options.maxAllocBytes);
    while (r.hasMore) {
      final tag = r.readTag();
      final fnum = tag >> 4;
      final wt = tag & 0x0F;
      if (fnum == 0) {
        ob.validateField0SubMsg(r, depth, options.maxDepth,
            maxElements: options.maxCollectionElements, budget: activeBudget);
        continue;
      }
      switch (fnum) {
        case 1:
          if (wt != ob.WireType.string) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.parseError = r.readString(budget: activeBudget);
        case 2:
          if (wt != ob.WireType.string) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.serializeError = r.readString(budget: activeBudget);
        case 3:
          if (wt != ob.WireType.string) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.runtimeError = r.readString(budget: activeBudget);
        case 4:
          if (wt != ob.WireType.string) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.skipped = r.readString(budget: activeBudget);
        case 5:
          if (wt != ob.WireType.bytes) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.omnibufPayload = r.readBytes(budget: activeBudget);
        case 6:
          if (wt != ob.WireType.string) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.jsonPayload = r.readString(budget: activeBudget);
        default:
          ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
              maxElements: options.maxCollectionElements, budget: activeBudget);
      }
    }
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ConformanceResponse) return false;
    return this.parseError == other.parseError &&
        this.serializeError == other.serializeError &&
        this.runtimeError == other.runtimeError &&
        this.skipped == other.skipped &&
        ob.bytesEquals(this.omnibufPayload, other.omnibufPayload) &&
        this.jsonPayload == other.jsonPayload;
  }

  @override
  int get hashCode => Object.hashAll([
        this.parseError,
        this.serializeError,
        this.runtimeError,
        this.skipped,
        ob.bytesHash(this.omnibufPayload),
        this.jsonPayload
      ]);

  @override
  String toString() =>
      'ConformanceResponse(parseError: ${this.parseError}, serializeError: ${this.serializeError}, runtimeError: ${this.runtimeError}, skipped: ${this.skipped}, omnibufPayload: ${this.omnibufPayload}, jsonPayload: ${this.jsonPayload})';
}

class OpaqueConformanceResponse extends ob.OpaqueMessage {
  OpaqueConformanceResponse(super.rawBytes, {super.decodeOptions, super.depth});

  String get parseError {
    final budget = ob.DecodeBudget(decodeOptions.maxCollectionElements,
        maxAllocBytes: decodeOptions.maxAllocBytes);
    if (hasPatch(1)) {
      final p = getPatch(1);
      if (p == null || p.isEmpty) return '';
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.string) {
        return '';
      }
      return r.readString(budget: budget);
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 1, ob.WireType.string,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return '';
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readString(budget: budget);
  }

  set parseError(String value) {
    if (!(value.isNotEmpty)) {
      setPatch(1, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(1, ob.WireType.string);
    w.writeString(value);
    setPatch(1, w.toBytes());
  }

  String get serializeError {
    final budget = ob.DecodeBudget(decodeOptions.maxCollectionElements,
        maxAllocBytes: decodeOptions.maxAllocBytes);
    if (hasPatch(2)) {
      final p = getPatch(2);
      if (p == null || p.isEmpty) return '';
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.string) {
        return '';
      }
      return r.readString(budget: budget);
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 2, ob.WireType.string,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return '';
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readString(budget: budget);
  }

  set serializeError(String value) {
    if (!(value.isNotEmpty)) {
      setPatch(2, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(2, ob.WireType.string);
    w.writeString(value);
    setPatch(2, w.toBytes());
  }

  String get runtimeError {
    final budget = ob.DecodeBudget(decodeOptions.maxCollectionElements,
        maxAllocBytes: decodeOptions.maxAllocBytes);
    if (hasPatch(3)) {
      final p = getPatch(3);
      if (p == null || p.isEmpty) return '';
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.string) {
        return '';
      }
      return r.readString(budget: budget);
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 3, ob.WireType.string,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return '';
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readString(budget: budget);
  }

  set runtimeError(String value) {
    if (!(value.isNotEmpty)) {
      setPatch(3, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(3, ob.WireType.string);
    w.writeString(value);
    setPatch(3, w.toBytes());
  }

  String get skipped {
    final budget = ob.DecodeBudget(decodeOptions.maxCollectionElements,
        maxAllocBytes: decodeOptions.maxAllocBytes);
    if (hasPatch(4)) {
      final p = getPatch(4);
      if (p == null || p.isEmpty) return '';
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.string) {
        return '';
      }
      return r.readString(budget: budget);
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 4, ob.WireType.string,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return '';
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readString(budget: budget);
  }

  set skipped(String value) {
    if (!(value.isNotEmpty)) {
      setPatch(4, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(4, ob.WireType.string);
    w.writeString(value);
    setPatch(4, w.toBytes());
  }

  Uint8List get omnibufPayload {
    final budget = ob.DecodeBudget(decodeOptions.maxCollectionElements,
        maxAllocBytes: decodeOptions.maxAllocBytes);
    if (hasPatch(5)) {
      final p = getPatch(5);
      if (p == null || p.isEmpty) return Uint8List(0);
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.bytes) {
        return Uint8List(0);
      }
      return r.readBytes(budget: budget);
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 5, ob.WireType.bytes,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return Uint8List(0);
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readBytes(budget: budget);
  }

  set omnibufPayload(Uint8List value) {
    if (!(value.isNotEmpty)) {
      setPatch(5, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(5, ob.WireType.bytes);
    w.writeBytes(value);
    setPatch(5, w.toBytes());
  }

  String get jsonPayload {
    final budget = ob.DecodeBudget(decodeOptions.maxCollectionElements,
        maxAllocBytes: decodeOptions.maxAllocBytes);
    if (hasPatch(6)) {
      final p = getPatch(6);
      if (p == null || p.isEmpty) return '';
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.string) {
        return '';
      }
      return r.readString(budget: budget);
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 6, ob.WireType.string,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return '';
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readString(budget: budget);
  }

  set jsonPayload(String value) {
    if (!(value.isNotEmpty)) {
      setPatch(6, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(6, ob.WireType.string);
    w.writeString(value);
    setPatch(6, w.toBytes());
  }
}

class AllTypesSubMsg {
  int id;
  String label;
  bool flag;
  int score;

  AllTypesSubMsg({
    this.id = 0,
    this.label = '',
    this.flag = false,
    this.score = 0,
  });

  void reset() {
    this.id = 0;
    this.label = '';
    this.flag = false;
    this.score = 0;
  }

  int estimateBodyBytes([int depth = 0]) {
    if (depth > ob.DecodeOptions.defaultMaxDepth) {
      throw const ob.OmniBufSerializeException(
          'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
    }
    var n = 32;
    n += this.label.length;
    return n;
  }

  static ob.SchemaMeta buildSchemaMeta(
      {int maxDepth = 16, Set<String>? visited}) {
    final fields = <int, String>{
      1: 'id',
      2: 'label',
      3: 'flag',
      4: 'score',
    };
    return ob.SchemaMeta(
        typeName: 'omnibuf.conformance.AllTypesSubMsg', fields: fields);
  }

  ob.SchemaMeta buildInstanceSchemaMeta({int maxDepth = 30}) {
    final meta = ob.SchemaMeta(typeName: 'omnibuf.conformance.AllTypesSubMsg');
    populateSchemaMeta(meta, maxDepth, Set<Object>.identity());
    return meta;
  }

  void populateSchemaMeta(
      ob.SchemaMeta target, int maxDepth, Set<Object> visiting) {
    if (!visiting.add(this)) {
      throw const ob.OmniBufSerializeException(
          'cyclic message graph detected while building SchemaMeta');
    }
    try {
      if (target.typeName.isEmpty) {
        target.typeName = 'omnibuf.conformance.AllTypesSubMsg';
      }
      target.fields[1] = 'id';
      target.fields[2] = 'label';
      target.fields[3] = 'flag';
      target.fields[4] = 'score';
    } finally {
      visiting.remove(this);
    }
  }

  Uint8List encode({ob.EncodeOptions options = ob.EncodeOptions.defaults}) {
    final w = ob.OmniBufWriter(estimateBodyBytes());
    if (options.selfDescribing) {
      buildInstanceSchemaMeta().writeField0(w, maxDepth: 30);
    }
    encodeInto(w, options: options);
    return w.toBytes();
  }

  void encodeInto(ob.OmniBufWriter w,
      {ob.EncodeOptions options = ob.EncodeOptions.defaults, int depth = 0}) {
    if (depth > ob.DecodeOptions.defaultMaxDepth) {
      throw const ob.OmniBufSerializeException(
          'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
    }
    if (this.id != 0) {
      w.writeTag(1, ob.WireType.uint);
      w.writeVarint(this.id & 0xFFFFFFFF);
    }
    if (this.label.isNotEmpty) {
      w.writeTag(2, ob.WireType.string);
      w.writeString(this.label);
    }
    if (this.flag) {
      w.writeTag(3, ob.WireType.boolTrue);
    }
    if (this.score != 0) {
      w.writeTag(4, ob.WireType.sint);
      w.writeSint(this.score);
    }
  }

  static AllTypesSubMsg decode(Uint8List data,
      {ob.DecodeOptions options = ob.DecodeOptions.defaults}) {
    final msg = AllTypesSubMsg();
    msg.decodeInto(data, options: options);
    return msg;
  }

  void decodeInto(Uint8List data,
      {ob.DecodeOptions options = ob.DecodeOptions.defaults}) {
    options.validatedMaxDepth();
    if (data.length > options.maxMessageBytes) {
      throw ob.OmniBufAllocationLimitException(
          'packet size ${data.length} exceeds maxMessageBytes ${options.maxMessageBytes}');
    }
    if (!options.merge) {
      reset();
    }
    final budget = ob.DecodeBudget(options.maxCollectionElements,
        maxAllocBytes: options.maxAllocBytes);
    final r = ob.OmniBufReader(data);
    decodeBody(r, 0, options, budget);
  }

  void decodeBody(ob.OmniBufReader r, int depth, ob.DecodeOptions options,
      [ob.DecodeBudget? budget]) {
    final activeBudget = budget ??
        ob.DecodeBudget(options.maxCollectionElements,
            maxAllocBytes: options.maxAllocBytes);
    while (r.hasMore) {
      final tag = r.readTag();
      final fnum = tag >> 4;
      final wt = tag & 0x0F;
      if (fnum == 0) {
        ob.validateField0SubMsg(r, depth, options.maxDepth,
            maxElements: options.maxCollectionElements, budget: activeBudget);
        continue;
      }
      switch (fnum) {
        case 1:
          if (wt != ob.WireType.uint) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.id = r.readUint32();
        case 2:
          if (wt != ob.WireType.string) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.label = r.readString(budget: activeBudget);
        case 3:
          if (wt != ob.WireType.boolFalse && wt != ob.WireType.boolTrue) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.flag = wt == ob.WireType.boolTrue;
        case 4:
          if (wt != ob.WireType.sint) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.score = r.readSint();
        default:
          ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
              maxElements: options.maxCollectionElements, budget: activeBudget);
      }
    }
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AllTypesSubMsg) return false;
    return this.id == other.id &&
        this.label == other.label &&
        this.flag == other.flag &&
        this.score == other.score;
  }

  @override
  int get hashCode =>
      Object.hashAll([this.id, this.label, this.flag, this.score]);

  @override
  String toString() =>
      'AllTypesSubMsg(id: ${this.id}, label: ${this.label}, flag: ${this.flag}, score: ${this.score})';
}

class OpaqueAllTypesSubMsg extends ob.OpaqueMessage {
  OpaqueAllTypesSubMsg(super.rawBytes, {super.decodeOptions, super.depth});

  int get id {
    if (hasPatch(1)) {
      final p = getPatch(1);
      if (p == null || p.isEmpty) return 0;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.uint) {
        return 0;
      }
      return r.readUint32();
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 1, ob.WireType.uint,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return 0;
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readUint32();
  }

  set id(int value) {
    if (!(value != 0)) {
      setPatch(1, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(1, ob.WireType.uint);
    w.writeVarint(value & 0xFFFFFFFF);
    setPatch(1, w.toBytes());
  }

  String get label {
    final budget = ob.DecodeBudget(decodeOptions.maxCollectionElements,
        maxAllocBytes: decodeOptions.maxAllocBytes);
    if (hasPatch(2)) {
      final p = getPatch(2);
      if (p == null || p.isEmpty) return '';
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.string) {
        return '';
      }
      return r.readString(budget: budget);
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 2, ob.WireType.string,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return '';
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readString(budget: budget);
  }

  set label(String value) {
    if (!(value.isNotEmpty)) {
      setPatch(2, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(2, ob.WireType.string);
    w.writeString(value);
    setPatch(2, w.toBytes());
  }

  bool get flag {
    if (hasPatch(3)) {
      final p = getPatch(3);
      if (p == null || p.isEmpty) return false;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt == ob.WireType.boolTrue) return true;
      if (wt == ob.WireType.boolFalse) return false;
      return false;
    }
    final wt = ob.findLastBoolField(rawBytes, 3,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (wt == null) return false;
    return wt == ob.WireType.boolTrue;
  }

  set flag(bool value) {
    if (!value) {
      setPatch(3, null);
      return;
    }
    final w = ob.OmniBufWriter(8);
    w.writeTag(3, value ? ob.WireType.boolTrue : ob.WireType.boolFalse);
    setPatch(3, w.toBytes());
  }

  int get score {
    if (hasPatch(4)) {
      final p = getPatch(4);
      if (p == null || p.isEmpty) return 0;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.sint) {
        return 0;
      }
      return r.readSint();
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 4, ob.WireType.sint,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return 0;
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readSint();
  }

  set score(int value) {
    if (!(value != 0)) {
      setPatch(4, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(4, ob.WireType.sint);
    w.writeSint(value);
    setPatch(4, w.toBytes());
  }
}

class TestAllTypes {
  int f1Uint32;
  int f2Uint64;
  int f3Sint32;
  int f4Sint64;
  bool f5Bool;
  String f6String;
  Uint8List f7Bytes;
  AllTypesSubMsg? f8SubMsg;
  List<String> f9StringArr;
  List<int> f10Uint32Arr;
  List<AllTypesSubMsg> f11SubMsgArr;
  Map<String, int> f12MapStrUint;
  double f13Float32;
  double f14Float64;
  int f15Fixed32;
  int f16Fixed64;
  String f20OverflowStr;

  TestAllTypes({
    this.f1Uint32 = 0,
    this.f2Uint64 = 0,
    this.f3Sint32 = 0,
    this.f4Sint64 = 0,
    this.f5Bool = false,
    this.f6String = '',
    Uint8List? f7Bytes,
    this.f8SubMsg,
    List<String>? f9StringArr,
    List<int>? f10Uint32Arr,
    List<AllTypesSubMsg>? f11SubMsgArr,
    Map<String, int>? f12MapStrUint,
    this.f13Float32 = 0.0,
    this.f14Float64 = 0.0,
    this.f15Fixed32 = 0,
    this.f16Fixed64 = 0,
    this.f20OverflowStr = '',
  })  : this.f7Bytes = f7Bytes ?? Uint8List(0),
        this.f9StringArr = f9StringArr ?? <String>[],
        this.f10Uint32Arr = f10Uint32Arr ?? <int>[],
        this.f11SubMsgArr = f11SubMsgArr ?? <AllTypesSubMsg>[],
        this.f12MapStrUint = f12MapStrUint ?? <String, int>{};

  void reset() {
    this.f1Uint32 = 0;
    this.f2Uint64 = 0;
    this.f3Sint32 = 0;
    this.f4Sint64 = 0;
    this.f5Bool = false;
    this.f6String = '';
    this.f7Bytes = Uint8List(0);
    this.f8SubMsg = null;
    this.f9StringArr.clear();
    this.f10Uint32Arr.clear();
    this.f11SubMsgArr.clear();
    this.f12MapStrUint.clear();
    this.f13Float32 = 0.0;
    this.f14Float64 = 0.0;
    this.f15Fixed32 = 0;
    this.f16Fixed64 = 0;
    this.f20OverflowStr = '';
  }

  int estimateBodyBytes([int depth = 0]) {
    if (depth > ob.DecodeOptions.defaultMaxDepth) {
      throw const ob.OmniBufSerializeException(
          'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
    }
    var n = 32;
    n += this.f6String.length;
    n += this.f7Bytes.length;
    if (this.f8SubMsg != null) {
      n += this.f8SubMsg!.estimateBodyBytes(depth + 1);
    }
    for (var i = 0; i < this.f9StringArr.length; i++) {
      n += this.f9StringArr[i].length + 4;
    }
    for (var i = 0; i < this.f11SubMsgArr.length; i++) {
      n += this.f11SubMsgArr[i].estimateBodyBytes(depth + 2);
    }
    n += this.f20OverflowStr.length;
    return n;
  }

  static ob.SchemaMeta buildSchemaMeta(
      {int maxDepth = 16, Set<String>? visited}) {
    final fields = <int, String>{
      1: 'f1_uint32',
      2: 'f2_uint64',
      3: 'f3_sint32',
      4: 'f4_sint64',
      5: 'f5_bool',
      6: 'f6_string',
      7: 'f7_bytes',
      8: 'f8_sub_msg',
      9: 'f9_string_arr',
      10: 'f10_uint32_arr',
      11: 'f11_sub_msg_arr',
      12: 'f12_map_str_uint',
      13: 'f13_float32',
      14: 'f14_float64',
      15: 'f15_fixed32',
      16: 'f16_fixed64',
      20: 'f20_overflow_str',
    };
    final seen = visited ?? <String>{};
    final children = <int, ob.SchemaMeta>{};
    if (maxDepth >= 2 && seen.add('omnibuf.conformance.TestAllTypes')) {
      try {
        if (!seen.contains('omnibuf.conformance.AllTypesSubMsg')) {
          children[8] = AllTypesSubMsg.buildSchemaMeta(
              maxDepth: maxDepth - 2, visited: seen);
        }
        if (!seen.contains('omnibuf.conformance.AllTypesSubMsg')) {
          children[11] = AllTypesSubMsg.buildSchemaMeta(
              maxDepth: maxDepth - 2, visited: seen);
        }
      } finally {
        seen.remove('omnibuf.conformance.TestAllTypes');
      }
    }
    return ob.SchemaMeta(
        typeName: 'omnibuf.conformance.TestAllTypes',
        fields: fields,
        children: children);
  }

  ob.SchemaMeta buildInstanceSchemaMeta({int maxDepth = 30}) {
    final meta = ob.SchemaMeta(typeName: 'omnibuf.conformance.TestAllTypes');
    populateSchemaMeta(meta, maxDepth, Set<Object>.identity());
    return meta;
  }

  void populateSchemaMeta(
      ob.SchemaMeta target, int maxDepth, Set<Object> visiting) {
    if (!visiting.add(this)) {
      throw const ob.OmniBufSerializeException(
          'cyclic message graph detected while building SchemaMeta');
    }
    try {
      if (target.typeName.isEmpty) {
        target.typeName = 'omnibuf.conformance.TestAllTypes';
      }
      target.fields[1] = 'f1_uint32';
      target.fields[2] = 'f2_uint64';
      target.fields[3] = 'f3_sint32';
      target.fields[4] = 'f4_sint64';
      target.fields[5] = 'f5_bool';
      target.fields[6] = 'f6_string';
      target.fields[7] = 'f7_bytes';
      target.fields[8] = 'f8_sub_msg';
      target.fields[9] = 'f9_string_arr';
      target.fields[10] = 'f10_uint32_arr';
      target.fields[11] = 'f11_sub_msg_arr';
      target.fields[12] = 'f12_map_str_uint';
      target.fields[13] = 'f13_float32';
      target.fields[14] = 'f14_float64';
      target.fields[15] = 'f15_fixed32';
      target.fields[16] = 'f16_fixed64';
      target.fields[20] = 'f20_overflow_str';
      if (maxDepth >= 2) {
        if (this.f8SubMsg != null) {
          final childTarget = target.children.putIfAbsent(8, ob.SchemaMeta.new);
          this
              .f8SubMsg!
              .populateSchemaMeta(childTarget, maxDepth - 2, visiting);
        }
        if (this.f11SubMsgArr.isNotEmpty) {
          final childTarget =
              target.children.putIfAbsent(11, ob.SchemaMeta.new);
          for (var i = 0; i < this.f11SubMsgArr.length; i++) {
            this
                .f11SubMsgArr[i]
                .populateSchemaMeta(childTarget, maxDepth - 2, visiting);
          }
        }
      }
    } finally {
      visiting.remove(this);
    }
  }

  Uint8List encode({ob.EncodeOptions options = ob.EncodeOptions.defaults}) {
    final w = ob.OmniBufWriter(estimateBodyBytes());
    if (options.selfDescribing) {
      buildInstanceSchemaMeta().writeField0(w, maxDepth: 30);
    }
    encodeInto(w, options: options);
    return w.toBytes();
  }

  void encodeInto(ob.OmniBufWriter w,
      {ob.EncodeOptions options = ob.EncodeOptions.defaults, int depth = 0}) {
    if (depth > ob.DecodeOptions.defaultMaxDepth) {
      throw const ob.OmniBufSerializeException(
          'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
    }
    if (this.f1Uint32 != 0) {
      w.writeTag(1, ob.WireType.uint);
      w.writeVarint(this.f1Uint32 & 0xFFFFFFFF);
    }
    if (this.f2Uint64 != 0) {
      w.writeTag(2, ob.WireType.uint);
      w.writeVarint(this.f2Uint64);
    }
    if (this.f3Sint32 != 0) {
      w.writeTag(3, ob.WireType.sint);
      w.writeSint32(this.f3Sint32);
    }
    if (this.f4Sint64 != 0) {
      w.writeTag(4, ob.WireType.sint);
      w.writeSint(this.f4Sint64);
    }
    if (this.f5Bool) {
      w.writeTag(5, ob.WireType.boolTrue);
    }
    if (this.f6String.isNotEmpty) {
      w.writeTag(6, ob.WireType.string);
      w.writeString(this.f6String);
    }
    if (this.f7Bytes.isNotEmpty) {
      w.writeTag(7, ob.WireType.bytes);
      w.writeBytes(this.f7Bytes);
    }
    if (this.f8SubMsg != null) {
      final sub = this.f8SubMsg!;
      w.writeTag(8, ob.WireType.subMsg);
      final slot = w.reserveLen2();
      sub.encodeInto(w, options: options, depth: depth + 1);
      w.patchLen2(slot);
    }
    if (this.f9StringArr.isNotEmpty) {
      if (depth + 1 > ob.DecodeOptions.defaultMaxDepth) {
        throw const ob.OmniBufSerializeException(
            'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
      }
      w.writeTag(9, ob.WireType.array);
      final slot = w.reserveLen2();
      w.writeByte(ob.WireType.string);
      w.writeVarint(this.f9StringArr.length);
      for (var i = 0; i < this.f9StringArr.length; i++) {
        w.writeString(this.f9StringArr[i]);
      }
      w.patchLen2(slot);
    }
    if (this.f10Uint32Arr.isNotEmpty) {
      if (depth + 1 > ob.DecodeOptions.defaultMaxDepth) {
        throw const ob.OmniBufSerializeException(
            'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
      }
      w.writeTag(10, ob.WireType.array);
      final slot = w.reserveLen2();
      w.writeByte(ob.WireType.uint);
      w.writeVarint(this.f10Uint32Arr.length);
      for (var i = 0; i < this.f10Uint32Arr.length; i++) {
        w.writeVarint(this.f10Uint32Arr[i] & 0xFFFFFFFF);
      }
      w.patchLen2(slot);
    }
    if (this.f11SubMsgArr.isNotEmpty) {
      if (depth + 1 > ob.DecodeOptions.defaultMaxDepth) {
        throw const ob.OmniBufSerializeException(
            'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
      }
      w.writeTag(11, ob.WireType.array);
      final slot = w.reserveLen2();
      w.writeByte(ob.WireType.subMsg);
      w.writeVarint(this.f11SubMsgArr.length);
      for (var i = 0; i < this.f11SubMsgArr.length; i++) {
        final item = this.f11SubMsgArr[i];
        final iSlot = w.reserveLen2();
        item.encodeInto(w, options: options, depth: depth + 2);
        w.patchLen2(iSlot);
      }
      w.patchLen2(slot);
    }
    if (this.f12MapStrUint.isNotEmpty) {
      if (depth + 1 > ob.DecodeOptions.defaultMaxDepth) {
        throw const ob.OmniBufSerializeException(
            'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
      }
      w.writeTag(12, ob.WireType.map);
      final slot = w.reserveLen2();
      w.writeByte(ob.WireType.string);
      w.writeByte(ob.WireType.uint);
      final keys = this.f12MapStrUint.keys.toList();
      if (options.deterministicMaps) {
        keys.sort(ob.compareUtf8);
      }
      w.writeVarint(keys.length);
      for (var i = 0; i < keys.length; i++) {
        final k = keys[i];
        final v = this.f12MapStrUint[k]!;
        w.writeString(k);
        w.writeVarint(v);
      }
      w.patchLen2(slot);
    }
    if (this.f13Float32 != 0.0 || this.f13Float32.isNegative) {
      w.writeTag(13, ob.WireType.float32);
      w.writeFloat32(this.f13Float32);
    }
    if (this.f14Float64 != 0.0 || this.f14Float64.isNegative) {
      w.writeTag(14, ob.WireType.float64);
      w.writeFloat64(this.f14Float64);
    }
    if (this.f15Fixed32 != 0) {
      w.writeTag(15, ob.WireType.fixed32);
      w.writeFixed32(this.f15Fixed32 & 0xFFFFFFFF);
    }
    if (this.f16Fixed64 != 0) {
      w.writeTag(16, ob.WireType.fixed64);
      w.writeFixed64(this.f16Fixed64);
    }
    if (this.f20OverflowStr.isNotEmpty) {
      w.writeTag(20, ob.WireType.string);
      w.writeString(this.f20OverflowStr);
    }
  }

  static TestAllTypes decode(Uint8List data,
      {ob.DecodeOptions options = ob.DecodeOptions.defaults}) {
    final msg = TestAllTypes();
    msg.decodeInto(data, options: options);
    return msg;
  }

  void decodeInto(Uint8List data,
      {ob.DecodeOptions options = ob.DecodeOptions.defaults}) {
    options.validatedMaxDepth();
    if (data.length > options.maxMessageBytes) {
      throw ob.OmniBufAllocationLimitException(
          'packet size ${data.length} exceeds maxMessageBytes ${options.maxMessageBytes}');
    }
    if (!options.merge) {
      reset();
    }
    final budget = ob.DecodeBudget(options.maxCollectionElements,
        maxAllocBytes: options.maxAllocBytes);
    final r = ob.OmniBufReader(data);
    decodeBody(r, 0, options, budget);
  }

  void decodeBody(ob.OmniBufReader r, int depth, ob.DecodeOptions options,
      [ob.DecodeBudget? budget]) {
    final activeBudget = budget ??
        ob.DecodeBudget(options.maxCollectionElements,
            maxAllocBytes: options.maxAllocBytes);
    while (r.hasMore) {
      final tag = r.readTag();
      final fnum = tag >> 4;
      final wt = tag & 0x0F;
      if (fnum == 0) {
        ob.validateField0SubMsg(r, depth, options.maxDepth,
            maxElements: options.maxCollectionElements, budget: activeBudget);
        continue;
      }
      switch (fnum) {
        case 1:
          if (wt != ob.WireType.uint) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.f1Uint32 = r.readUint32();
        case 2:
          if (wt != ob.WireType.uint) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.f2Uint64 = r.readVarint();
        case 3:
          if (wt != ob.WireType.sint) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.f3Sint32 = r.readSint32();
        case 4:
          if (wt != ob.WireType.sint) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.f4Sint64 = r.readSint();
        case 5:
          if (wt != ob.WireType.boolFalse && wt != ob.WireType.boolTrue) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.f5Bool = wt == ob.WireType.boolTrue;
        case 6:
          if (wt != ob.WireType.string) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.f6String = r.readString(budget: activeBudget);
        case 7:
          if (wt != ob.WireType.bytes) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.f7Bytes = r.readBytes(budget: activeBudget);
        case 8:
          if (wt != ob.WireType.subMsg) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          final nextDepth = depth + 1;
          if (nextDepth > options.maxDepth) {
            throw ob.OmniBufDepthLimitException(options.maxDepth);
          }
          activeBudget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
          final len = r.readCheckedLength();
          final subEnd = r.pos + len;
          final sub = r.subReader(r.pos, subEnd);
          final target = this.f8SubMsg ??= AllTypesSubMsg();
          target.decodeBody(sub, nextDepth, options, activeBudget);
          r.pos = subEnd;
        case 9:
          if (wt != ob.WireType.array) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          final nextDepth = depth + 1;
          if (nextDepth > options.maxDepth) {
            throw ob.OmniBufDepthLimitException(options.maxDepth);
          }
          activeBudget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
          final len = r.readCheckedLength();
          final bodyEnd = r.pos + len;
          final body = r.subReader(r.pos, bodyEnd);
          final (elemWt, count) =
              body.readArrayHeader(maxElements: options.maxCollectionElements);
          activeBudget.consume(count);
          activeBudget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
          activeBudget.consumeSlots(count, ob.DecodeBudget.arraySlotBytes);
          if (elemWt != ob.WireType.string) {
            throw ob.OmniBufTypeMismatchException(
                'f9_string_arr WireArray ElementType mismatch: $elemWt');
          }
          for (var i = 0; i < count; i++) {
            this.f9StringArr.add(body.readString(budget: activeBudget));
          }
          if (body.pos != bodyEnd) {
            throw const ob.OmniBufParseException('WireArray trailing bytes');
          }
          r.pos = bodyEnd;
        case 10:
          if (wt != ob.WireType.array) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          final nextDepth = depth + 1;
          if (nextDepth > options.maxDepth) {
            throw ob.OmniBufDepthLimitException(options.maxDepth);
          }
          activeBudget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
          final len = r.readCheckedLength();
          final bodyEnd = r.pos + len;
          final body = r.subReader(r.pos, bodyEnd);
          final (elemWt, count) =
              body.readArrayHeader(maxElements: options.maxCollectionElements);
          activeBudget.consume(count);
          activeBudget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
          activeBudget.consumeSlots(count, ob.DecodeBudget.arraySlotBytes);
          if (elemWt != ob.WireType.uint) {
            throw ob.OmniBufTypeMismatchException(
                'f10_uint32_arr WireArray ElementType mismatch: $elemWt');
          }
          for (var i = 0; i < count; i++) {
            this.f10Uint32Arr.add(body.readUint32());
          }
          if (body.pos != bodyEnd) {
            throw const ob.OmniBufParseException('WireArray trailing bytes');
          }
          r.pos = bodyEnd;
        case 11:
          if (wt != ob.WireType.array) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          final nextDepth = depth + 1;
          if (nextDepth > options.maxDepth) {
            throw ob.OmniBufDepthLimitException(options.maxDepth);
          }
          activeBudget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
          final len = r.readCheckedLength();
          final bodyEnd = r.pos + len;
          final body = r.subReader(r.pos, bodyEnd);
          final (elemWt, count) =
              body.readArrayHeader(maxElements: options.maxCollectionElements);
          activeBudget.consume(count);
          activeBudget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
          activeBudget.consumeSlots(count, ob.DecodeBudget.arraySlotBytes);
          if (elemWt != ob.WireType.subMsg) {
            throw ob.OmniBufTypeMismatchException(
                'f11_sub_msg_arr WireArray ElementType mismatch: $elemWt');
          }
          for (var i = 0; i < count; i++) {
            final itemDepth = nextDepth + 1;
            if (itemDepth > options.maxDepth) {
              throw ob.OmniBufDepthLimitException(options.maxDepth);
            }
            activeBudget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
            final iLen = body.readCheckedLength();
            final iEnd = body.pos + iLen;
            final iSub = body.subReader(body.pos, iEnd);
            final item = AllTypesSubMsg();
            item.decodeBody(iSub, itemDepth, options, activeBudget);
            body.pos = iEnd;
            this.f11SubMsgArr.add(item);
          }
          if (body.pos != bodyEnd) {
            throw const ob.OmniBufParseException('WireArray trailing bytes');
          }
          r.pos = bodyEnd;
        case 12:
          if (wt != ob.WireType.map) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          final nextDepth = depth + 1;
          if (nextDepth > options.maxDepth) {
            throw ob.OmniBufDepthLimitException(options.maxDepth);
          }
          activeBudget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
          final len = r.readCheckedLength();
          final bodyEnd = r.pos + len;
          final body = r.subReader(r.pos, bodyEnd);
          final (kWt, vWt, count) =
              body.readMapHeader(maxElements: options.maxCollectionElements);
          activeBudget.consume(count);
          activeBudget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
          activeBudget.consumeSlots(count, ob.DecodeBudget.mapEntrySlotBytes);
          if (kWt != ob.WireType.string || vWt != ob.WireType.uint) {
            throw ob.OmniBufTypeMismatchException(
                'f12_map_str_uint WireMap header mismatch: <$kWt, $vWt>');
          }
          for (var i = 0; i < count; i++) {
            final k = body.readString(budget: activeBudget);
            this.f12MapStrUint[k] = body.readVarint();
          }
          if (body.pos != bodyEnd) {
            throw const ob.OmniBufParseException('WireMap trailing bytes');
          }
          r.pos = bodyEnd;
        case 13:
          if (wt != ob.WireType.float32) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.f13Float32 = r.readFloat32();
        case 14:
          if (wt != ob.WireType.float64) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.f14Float64 = r.readFloat64();
        case 15:
          if (wt != ob.WireType.fixed32) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.f15Fixed32 = r.readFixed32();
        case 16:
          if (wt != ob.WireType.fixed64) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.f16Fixed64 = r.readFixed64();
        case 20:
          if (wt != ob.WireType.string) {
            ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
                maxElements: options.maxCollectionElements,
                budget: activeBudget);
            break;
          }
          this.f20OverflowStr = r.readString(budget: activeBudget);
        default:
          ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
              maxElements: options.maxCollectionElements, budget: activeBudget);
      }
    }
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TestAllTypes) return false;
    return this.f1Uint32 == other.f1Uint32 &&
        this.f2Uint64 == other.f2Uint64 &&
        this.f3Sint32 == other.f3Sint32 &&
        this.f4Sint64 == other.f4Sint64 &&
        this.f5Bool == other.f5Bool &&
        this.f6String == other.f6String &&
        ob.bytesEquals(this.f7Bytes, other.f7Bytes) &&
        this.f8SubMsg == other.f8SubMsg &&
        ob.listEquals(this.f9StringArr, other.f9StringArr) &&
        ob.listEquals(this.f10Uint32Arr, other.f10Uint32Arr) &&
        ob.listEquals(this.f11SubMsgArr, other.f11SubMsgArr) &&
        ob.mapEquals(this.f12MapStrUint, other.f12MapStrUint) &&
        ob.floatEquals(this.f13Float32, other.f13Float32) &&
        ob.floatEquals(this.f14Float64, other.f14Float64) &&
        this.f15Fixed32 == other.f15Fixed32 &&
        this.f16Fixed64 == other.f16Fixed64 &&
        this.f20OverflowStr == other.f20OverflowStr;
  }

  @override
  int get hashCode => Object.hashAll([
        this.f1Uint32,
        this.f2Uint64,
        this.f3Sint32,
        this.f4Sint64,
        this.f5Bool,
        this.f6String,
        ob.bytesHash(this.f7Bytes),
        this.f8SubMsg,
        ob.listHash(this.f9StringArr),
        ob.listHash(this.f10Uint32Arr),
        ob.listHash(this.f11SubMsgArr),
        ob.mapHash(this.f12MapStrUint),
        ob.floatHash(this.f13Float32),
        ob.floatHash(this.f14Float64),
        this.f15Fixed32,
        this.f16Fixed64,
        this.f20OverflowStr
      ]);

  @override
  String toString() =>
      'TestAllTypes(f1Uint32: ${this.f1Uint32}, f2Uint64: ${this.f2Uint64}, f3Sint32: ${this.f3Sint32}, f4Sint64: ${this.f4Sint64}, f5Bool: ${this.f5Bool}, f6String: ${this.f6String}, f7Bytes: ${this.f7Bytes}, f8SubMsg: ${this.f8SubMsg}, f9StringArr: ${this.f9StringArr}, f10Uint32Arr: ${this.f10Uint32Arr}, f11SubMsgArr: ${this.f11SubMsgArr}, f12MapStrUint: ${this.f12MapStrUint}, f13Float32: ${this.f13Float32}, f14Float64: ${this.f14Float64}, f15Fixed32: ${this.f15Fixed32}, f16Fixed64: ${this.f16Fixed64}, f20OverflowStr: ${this.f20OverflowStr})';
}

class OpaqueTestAllTypes extends ob.OpaqueMessage {
  OpaqueTestAllTypes(super.rawBytes, {super.decodeOptions, super.depth});

  int get f1Uint32 {
    if (hasPatch(1)) {
      final p = getPatch(1);
      if (p == null || p.isEmpty) return 0;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.uint) {
        return 0;
      }
      return r.readUint32();
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 1, ob.WireType.uint,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return 0;
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readUint32();
  }

  set f1Uint32(int value) {
    if (!(value != 0)) {
      setPatch(1, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(1, ob.WireType.uint);
    w.writeVarint(value & 0xFFFFFFFF);
    setPatch(1, w.toBytes());
  }

  int get f2Uint64 {
    if (hasPatch(2)) {
      final p = getPatch(2);
      if (p == null || p.isEmpty) return 0;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.uint) {
        return 0;
      }
      return r.readVarint();
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 2, ob.WireType.uint,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return 0;
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readVarint();
  }

  set f2Uint64(int value) {
    if (!(value != 0)) {
      setPatch(2, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(2, ob.WireType.uint);
    w.writeVarint(value);
    setPatch(2, w.toBytes());
  }

  int get f3Sint32 {
    if (hasPatch(3)) {
      final p = getPatch(3);
      if (p == null || p.isEmpty) return 0;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.sint) {
        return 0;
      }
      return r.readSint32();
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 3, ob.WireType.sint,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return 0;
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readSint32();
  }

  set f3Sint32(int value) {
    if (!(value != 0)) {
      setPatch(3, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(3, ob.WireType.sint);
    w.writeSint32(value);
    setPatch(3, w.toBytes());
  }

  int get f4Sint64 {
    if (hasPatch(4)) {
      final p = getPatch(4);
      if (p == null || p.isEmpty) return 0;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.sint) {
        return 0;
      }
      return r.readSint();
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 4, ob.WireType.sint,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return 0;
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readSint();
  }

  set f4Sint64(int value) {
    if (!(value != 0)) {
      setPatch(4, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(4, ob.WireType.sint);
    w.writeSint(value);
    setPatch(4, w.toBytes());
  }

  bool get f5Bool {
    if (hasPatch(5)) {
      final p = getPatch(5);
      if (p == null || p.isEmpty) return false;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt == ob.WireType.boolTrue) return true;
      if (wt == ob.WireType.boolFalse) return false;
      return false;
    }
    final wt = ob.findLastBoolField(rawBytes, 5,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (wt == null) return false;
    return wt == ob.WireType.boolTrue;
  }

  set f5Bool(bool value) {
    if (!value) {
      setPatch(5, null);
      return;
    }
    final w = ob.OmniBufWriter(8);
    w.writeTag(5, value ? ob.WireType.boolTrue : ob.WireType.boolFalse);
    setPatch(5, w.toBytes());
  }

  String get f6String {
    final budget = ob.DecodeBudget(decodeOptions.maxCollectionElements,
        maxAllocBytes: decodeOptions.maxAllocBytes);
    if (hasPatch(6)) {
      final p = getPatch(6);
      if (p == null || p.isEmpty) return '';
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.string) {
        return '';
      }
      return r.readString(budget: budget);
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 6, ob.WireType.string,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return '';
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readString(budget: budget);
  }

  set f6String(String value) {
    if (!(value.isNotEmpty)) {
      setPatch(6, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(6, ob.WireType.string);
    w.writeString(value);
    setPatch(6, w.toBytes());
  }

  Uint8List get f7Bytes {
    final budget = ob.DecodeBudget(decodeOptions.maxCollectionElements,
        maxAllocBytes: decodeOptions.maxAllocBytes);
    if (hasPatch(7)) {
      final p = getPatch(7);
      if (p == null || p.isEmpty) return Uint8List(0);
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.bytes) {
        return Uint8List(0);
      }
      return r.readBytes(budget: budget);
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 7, ob.WireType.bytes,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return Uint8List(0);
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readBytes(budget: budget);
  }

  set f7Bytes(Uint8List value) {
    if (!(value.isNotEmpty)) {
      setPatch(7, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(7, ob.WireType.bytes);
    w.writeBytes(value);
    setPatch(7, w.toBytes());
  }

  OpaqueAllTypesSubMsg? get f8SubMsgOpaque {
    final opts = decodeOptions;
    final maxDepth = opts.validatedMaxDepth();
    final nextDepth = opaqueDepth + 1;
    if (nextDepth > maxDepth) {
      throw ob.OmniBufDepthLimitException(maxDepth);
    }
    if (hasPatch(8)) {
      final p = getPatch(8);
      if (p == null || p.isEmpty) return null;
      final r = ob.OmniBufReader(p);
      r.readTag();
      final len = r.readCheckedLength();
      return OpaqueAllTypesSubMsg(Uint8List.sublistView(p, r.pos, r.pos + len),
          decodeOptions: opts, depth: nextDepth);
    }
    final occs =
        ob.findAllFields(rawBytes, 8, depth: opaqueDepth, maxDepth: maxDepth);
    if (occs.isEmpty) return null;
    final budget = ob.DecodeBudget(opts.maxCollectionElements,
        maxAllocBytes: opts.maxAllocBytes);
    if (occs.length == 1) {
      final (start, end, wt) = occs[0];
      if (wt != ob.WireType.subMsg) return null;
      budget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
      final r = ob.OmniBufReader(rawBytes, start, end);
      final len = r.readCheckedLength();
      return OpaqueAllTypesSubMsg(
          Uint8List.sublistView(rawBytes, r.pos, r.pos + len),
          decodeOptions: opts,
          depth: nextDepth);
    }
    final w = ob.OmniBufWriter(64);
    var found = false;
    for (var i = 0; i < occs.length; i++) {
      final (start, end, wt) = occs[i];
      if (wt != ob.WireType.subMsg) continue;
      found = true;
      budget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
      final r = ob.OmniBufReader(rawBytes, start, end);
      final len = r.readCheckedLength();
      final seg = Uint8List.sublistView(rawBytes, r.pos, r.pos + len);
      ob.validatePacketAtDepth(seg,
          depth: nextDepth,
          maxDepth: maxDepth,
          validateStrings: true,
          budget: budget);
      budget.consumeBytes(len);
      w.writeRawSlice(rawBytes, r.pos, r.pos + len);
    }
    return found
        ? OpaqueAllTypesSubMsg(w.toBytes(),
            decodeOptions: opts, depth: nextDepth)
        : null;
  }

  AllTypesSubMsg? get f8SubMsg {
    final op = f8SubMsgOpaque;
    if (op == null) return null;
    final opts = decodeOptions;
    opts.validatedMaxDepth();
    if (op.rawBytes.length > opts.maxMessageBytes) {
      throw ob.OmniBufAllocationLimitException(
          'packet size ${op.rawBytes.length} exceeds maxMessageBytes ${opts.maxMessageBytes}');
    }
    final budget = ob.DecodeBudget(opts.maxCollectionElements,
        maxAllocBytes: opts.maxAllocBytes);
    budget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
    final msg = AllTypesSubMsg();
    msg.decodeBody(ob.OmniBufReader(op.rawBytes), op.opaqueDepth, opts, budget);
    return msg;
  }

  set f8SubMsg(AllTypesSubMsg? value) {
    if (value == null) {
      setPatch(8, null);
      return;
    }
    final est = value.estimateBodyBytes(opaqueDepth + 1);
    final w = ob.OmniBufWriter(est + 8);
    w.writeTag(8, ob.WireType.subMsg);
    final slot = w.reserveLenAuto(est);
    value.encodeInto(w, depth: opaqueDepth + 1);
    w.patchLenAuto(slot);
    setPatch(8, w.toBytes());
  }

  void setF8SubMsgOpaque(OpaqueAllTypesSubMsg value) {
    final body = value.marshalAppend();
    final w = ob.OmniBufWriter(body.length + 8);
    w.writeTag(8, ob.WireType.subMsg);
    w.writeVarint(body.length);
    w.writeRawBytes(body);
    setPatch(8, w.toBytes());
  }

  List<String> get f9StringArr {
    final opts = decodeOptions;
    final maxDepth = opts.validatedMaxDepth();
    final colDepth = opaqueDepth + 1;
    if (colDepth > maxDepth) {
      throw ob.OmniBufDepthLimitException(maxDepth);
    }
    final out = <String>[];
    if (hasPatch(9)) {
      final p = getPatch(9);
      if (p == null || p.isEmpty) return out;
      final tmp = TestAllTypes();
      final patchBudget = ob.DecodeBudget(opts.maxCollectionElements,
          maxAllocBytes: opts.maxAllocBytes);
      tmp.decodeBody(ob.OmniBufReader(p), opaqueDepth, opts, patchBudget);
      return tmp.f9StringArr;
    }
    final budget = ob.DecodeBudget(opts.maxCollectionElements,
        maxAllocBytes: opts.maxAllocBytes);
    final occs =
        ob.findAllFields(rawBytes, 9, depth: opaqueDepth, maxDepth: maxDepth);
    for (var i = 0; i < occs.length; i++) {
      final (start, end, wt) = occs[i];
      if (wt != ob.WireType.array) continue;
      final r = ob.OmniBufReader(rawBytes, start, end);
      final len = r.readCheckedLength();
      final bodyEnd = r.pos + len;
      final body = r.subReader(r.pos, bodyEnd);
      final (elemWt, count) =
          body.readArrayHeader(maxElements: opts.maxCollectionElements);
      budget.consume(count);
      budget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
      budget.consumeSlots(count, ob.DecodeBudget.arraySlotBytes);
      if (elemWt != ob.WireType.string) {
        throw ob.OmniBufTypeMismatchException(
            'f9_string_arr WireArray ElementType mismatch');
      }
      for (var j = 0; j < count; j++) {
        out.add(body.readString(budget: budget));
      }
      if (body.pos != bodyEnd) {
        throw const ob.OmniBufParseException('WireArray trailing bytes');
      }
    }
    return out;
  }

  set f9StringArr(List<String> value) {
    if (value.isEmpty) {
      setPatch(9, null);
      return;
    }
    if (opaqueDepth + 1 > ob.DecodeOptions.defaultMaxDepth) {
      throw const ob.OmniBufSerializeException(
          'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
    }
    final w = ob.OmniBufWriter(64);
    w.writeTag(9, ob.WireType.array);
    final slot = w.reserveLen2();
    w.writeByte(ob.WireType.string);
    w.writeVarint(value.length);
    for (var i = 0; i < value.length; i++) {
      w.writeString(value[i]);
    }
    w.patchLen2(slot);
    setPatch(9, w.toBytes());
  }

  List<int> get f10Uint32Arr {
    final opts = decodeOptions;
    final maxDepth = opts.validatedMaxDepth();
    final colDepth = opaqueDepth + 1;
    if (colDepth > maxDepth) {
      throw ob.OmniBufDepthLimitException(maxDepth);
    }
    final out = <int>[];
    if (hasPatch(10)) {
      final p = getPatch(10);
      if (p == null || p.isEmpty) return out;
      final tmp = TestAllTypes();
      final patchBudget = ob.DecodeBudget(opts.maxCollectionElements,
          maxAllocBytes: opts.maxAllocBytes);
      tmp.decodeBody(ob.OmniBufReader(p), opaqueDepth, opts, patchBudget);
      return tmp.f10Uint32Arr;
    }
    final budget = ob.DecodeBudget(opts.maxCollectionElements,
        maxAllocBytes: opts.maxAllocBytes);
    final occs =
        ob.findAllFields(rawBytes, 10, depth: opaqueDepth, maxDepth: maxDepth);
    for (var i = 0; i < occs.length; i++) {
      final (start, end, wt) = occs[i];
      if (wt != ob.WireType.array) continue;
      final r = ob.OmniBufReader(rawBytes, start, end);
      final len = r.readCheckedLength();
      final bodyEnd = r.pos + len;
      final body = r.subReader(r.pos, bodyEnd);
      final (elemWt, count) =
          body.readArrayHeader(maxElements: opts.maxCollectionElements);
      budget.consume(count);
      budget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
      budget.consumeSlots(count, ob.DecodeBudget.arraySlotBytes);
      if (elemWt != ob.WireType.uint) {
        throw ob.OmniBufTypeMismatchException(
            'f10_uint32_arr WireArray ElementType mismatch');
      }
      for (var j = 0; j < count; j++) {
        out.add(body.readUint32());
      }
      if (body.pos != bodyEnd) {
        throw const ob.OmniBufParseException('WireArray trailing bytes');
      }
    }
    return out;
  }

  set f10Uint32Arr(List<int> value) {
    if (value.isEmpty) {
      setPatch(10, null);
      return;
    }
    if (opaqueDepth + 1 > ob.DecodeOptions.defaultMaxDepth) {
      throw const ob.OmniBufSerializeException(
          'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
    }
    final w = ob.OmniBufWriter(64);
    w.writeTag(10, ob.WireType.array);
    final slot = w.reserveLen2();
    w.writeByte(ob.WireType.uint);
    w.writeVarint(value.length);
    for (var i = 0; i < value.length; i++) {
      w.writeVarint(value[i] & 0xFFFFFFFF);
    }
    w.patchLen2(slot);
    setPatch(10, w.toBytes());
  }

  List<AllTypesSubMsg> get f11SubMsgArr {
    final opts = decodeOptions;
    final maxDepth = opts.validatedMaxDepth();
    final colDepth = opaqueDepth + 1;
    if (colDepth > maxDepth) {
      throw ob.OmniBufDepthLimitException(maxDepth);
    }
    final out = <AllTypesSubMsg>[];
    if (hasPatch(11)) {
      final p = getPatch(11);
      if (p == null || p.isEmpty) return out;
      final tmp = TestAllTypes();
      final patchBudget = ob.DecodeBudget(opts.maxCollectionElements,
          maxAllocBytes: opts.maxAllocBytes);
      tmp.decodeBody(ob.OmniBufReader(p), opaqueDepth, opts, patchBudget);
      return tmp.f11SubMsgArr;
    }
    final budget = ob.DecodeBudget(opts.maxCollectionElements,
        maxAllocBytes: opts.maxAllocBytes);
    final occs =
        ob.findAllFields(rawBytes, 11, depth: opaqueDepth, maxDepth: maxDepth);
    for (var i = 0; i < occs.length; i++) {
      final (start, end, wt) = occs[i];
      if (wt != ob.WireType.array) continue;
      final r = ob.OmniBufReader(rawBytes, start, end);
      final len = r.readCheckedLength();
      final bodyEnd = r.pos + len;
      final body = r.subReader(r.pos, bodyEnd);
      final (elemWt, count) =
          body.readArrayHeader(maxElements: opts.maxCollectionElements);
      budget.consume(count);
      budget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
      budget.consumeSlots(count, ob.DecodeBudget.arraySlotBytes);
      if (elemWt != ob.WireType.subMsg) {
        throw ob.OmniBufTypeMismatchException(
            'f11_sub_msg_arr WireArray ElementType mismatch');
      }
      for (var j = 0; j < count; j++) {
        final itemDepth = colDepth + 1;
        if (itemDepth > maxDepth) {
          throw ob.OmniBufDepthLimitException(maxDepth);
        }
        budget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
        final iLen = body.readCheckedLength();
        final iEnd = body.pos + iLen;
        final iSub = body.subReader(body.pos, iEnd);
        final item = AllTypesSubMsg();
        item.decodeBody(iSub, itemDepth, opts, budget);
        body.pos = iEnd;
        out.add(item);
      }
      if (body.pos != bodyEnd) {
        throw const ob.OmniBufParseException('WireArray trailing bytes');
      }
    }
    return out;
  }

  set f11SubMsgArr(List<AllTypesSubMsg> value) {
    if (value.isEmpty) {
      setPatch(11, null);
      return;
    }
    if (opaqueDepth + 1 > ob.DecodeOptions.defaultMaxDepth) {
      throw const ob.OmniBufSerializeException(
          'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
    }
    final w = ob.OmniBufWriter(64);
    w.writeTag(11, ob.WireType.array);
    final slot = w.reserveLen2();
    w.writeByte(ob.WireType.subMsg);
    w.writeVarint(value.length);
    for (var i = 0; i < value.length; i++) {
      final item = value[i];
      final iSlot = w.reserveLen2();
      item.encodeInto(w, depth: opaqueDepth + 2);
      w.patchLen2(iSlot);
    }
    w.patchLen2(slot);
    setPatch(11, w.toBytes());
  }

  Map<String, int> get f12MapStrUint {
    final opts = decodeOptions;
    final maxDepth = opts.validatedMaxDepth();
    final colDepth = opaqueDepth + 1;
    if (colDepth > maxDepth) {
      throw ob.OmniBufDepthLimitException(maxDepth);
    }
    final out = <String, int>{};
    if (hasPatch(12)) {
      final p = getPatch(12);
      if (p == null || p.isEmpty) return out;
      final tmp = TestAllTypes();
      final patchBudget = ob.DecodeBudget(opts.maxCollectionElements,
          maxAllocBytes: opts.maxAllocBytes);
      tmp.decodeBody(ob.OmniBufReader(p), opaqueDepth, opts, patchBudget);
      return tmp.f12MapStrUint;
    }
    final budget = ob.DecodeBudget(opts.maxCollectionElements,
        maxAllocBytes: opts.maxAllocBytes);
    final occs =
        ob.findAllFields(rawBytes, 12, depth: opaqueDepth, maxDepth: maxDepth);
    for (var i = 0; i < occs.length; i++) {
      final (start, end, wt) = occs[i];
      if (wt != ob.WireType.map) continue;
      final r = ob.OmniBufReader(rawBytes, start, end);
      final len = r.readCheckedLength();
      final bodyEnd = r.pos + len;
      final body = r.subReader(r.pos, bodyEnd);
      final (kWt, vWt, count) =
          body.readMapHeader(maxElements: opts.maxCollectionElements);
      budget.consume(count);
      budget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
      budget.consumeSlots(count, ob.DecodeBudget.mapEntrySlotBytes);
      if (kWt != ob.WireType.string || vWt != ob.WireType.uint) {
        throw ob.OmniBufTypeMismatchException(
            'f12_map_str_uint WireMap header mismatch');
      }
      for (var j = 0; j < count; j++) {
        final k = body.readString(budget: budget);
        out[k] = body.readVarint();
      }
      if (body.pos != bodyEnd) {
        throw const ob.OmniBufParseException('WireMap trailing bytes');
      }
    }
    return out;
  }

  set f12MapStrUint(Map<String, int> value) {
    if (value.isEmpty) {
      setPatch(12, null);
      return;
    }
    if (opaqueDepth + 1 > ob.DecodeOptions.defaultMaxDepth) {
      throw const ob.OmniBufSerializeException(
          'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
    }
    final w = ob.OmniBufWriter(64);
    w.writeTag(12, ob.WireType.map);
    final slot = w.reserveLen2();
    w.writeByte(ob.WireType.string);
    w.writeByte(ob.WireType.uint);
    final keys = value.keys.toList();
    keys.sort(ob.compareUtf8);
    w.writeVarint(keys.length);
    for (var i = 0; i < keys.length; i++) {
      final k = keys[i];
      final v = value[k]!;
      w.writeString(k);
      w.writeVarint(v);
    }
    w.patchLen2(slot);
    setPatch(12, w.toBytes());
  }

  double get f13Float32 {
    if (hasPatch(13)) {
      final p = getPatch(13);
      if (p == null || p.isEmpty) return 0.0;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.float32) {
        return 0.0;
      }
      return r.readFloat32();
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 13, ob.WireType.float32,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return 0.0;
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readFloat32();
  }

  set f13Float32(double value) {
    if (!(value != 0.0 || value.isNegative)) {
      setPatch(13, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(13, ob.WireType.float32);
    w.writeFloat32(value);
    setPatch(13, w.toBytes());
  }

  double get f14Float64 {
    if (hasPatch(14)) {
      final p = getPatch(14);
      if (p == null || p.isEmpty) return 0.0;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.float64) {
        return 0.0;
      }
      return r.readFloat64();
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 14, ob.WireType.float64,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return 0.0;
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readFloat64();
  }

  set f14Float64(double value) {
    if (!(value != 0.0 || value.isNegative)) {
      setPatch(14, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(14, ob.WireType.float64);
    w.writeFloat64(value);
    setPatch(14, w.toBytes());
  }

  int get f15Fixed32 {
    if (hasPatch(15)) {
      final p = getPatch(15);
      if (p == null || p.isEmpty) return 0;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.fixed32) {
        return 0;
      }
      return r.readFixed32();
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 15, ob.WireType.fixed32,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return 0;
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readFixed32();
  }

  set f15Fixed32(int value) {
    if (!(value != 0)) {
      setPatch(15, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(15, ob.WireType.fixed32);
    w.writeFixed32(value & 0xFFFFFFFF);
    setPatch(15, w.toBytes());
  }

  int get f16Fixed64 {
    if (hasPatch(16)) {
      final p = getPatch(16);
      if (p == null || p.isEmpty) return 0;
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.fixed64) {
        return 0;
      }
      return r.readFixed64();
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 16, ob.WireType.fixed64,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return 0;
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readFixed64();
  }

  set f16Fixed64(int value) {
    if (!(value != 0)) {
      setPatch(16, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(16, ob.WireType.fixed64);
    w.writeFixed64(value);
    setPatch(16, w.toBytes());
  }

  String get f20OverflowStr {
    final budget = ob.DecodeBudget(decodeOptions.maxCollectionElements,
        maxAllocBytes: decodeOptions.maxAllocBytes);
    if (hasPatch(20)) {
      final p = getPatch(20);
      if (p == null || p.isEmpty) return '';
      final r = ob.OmniBufReader(p);
      final tag = r.readTag();
      final wt = tag & 0x0F;
      if (wt != ob.WireType.string) {
        return '';
      }
      return r.readString(budget: budget);
    }
    final hit = ob.findLastFieldWithWireType(rawBytes, 20, ob.WireType.string,
        depth: opaqueDepth, maxDepth: decodeOptions.validatedMaxDepth());
    if (hit == null) return '';
    final (start, end, _) = hit;
    final r = ob.OmniBufReader(rawBytes, start, end);
    return r.readString(budget: budget);
  }

  set f20OverflowStr(String value) {
    if (!(value.isNotEmpty)) {
      setPatch(20, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(20, ob.WireType.string);
    w.writeString(value);
    setPatch(20, w.toBytes());
  }
}
