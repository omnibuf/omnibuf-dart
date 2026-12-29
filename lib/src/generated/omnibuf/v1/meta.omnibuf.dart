// GENERATED CODE - DO NOT MODIFY BY HAND.
// Source: omnibuf/v1/meta.proto
// ignore_for_file: unused_import, constant_identifier_names, non_constant_identifier_names, prefer_final_locals, unnecessary_this, camel_case_types

import 'dart:typed_data';

import 'package:omnibuf/omnibuf.dart' as ob;

class SchemaMeta {
  String typeName;
  Map<int, String> fields;
  Map<int, SchemaMeta> children;

  SchemaMeta({
    this.typeName = '',
    Map<int, String>? fields,
    Map<int, SchemaMeta>? children,
  })  : this.fields = fields ?? <int, String>{},
        this.children = children ?? <int, SchemaMeta>{};

  void reset() {
    this.typeName = '';
    this.fields.clear();
    this.children.clear();
  }

  int estimateBodyBytes([int depth = 0]) {
    if (depth > ob.DecodeOptions.defaultMaxDepth) {
      throw const ob.OmniBufSerializeException(
          'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
    }
    var n = 32;
    n += this.typeName.length;
    for (final v in this.children.values) {
      n += v.estimateBodyBytes(depth + 2);
    }
    return n;
  }

  static ob.SchemaMeta buildSchemaMeta(
      {int maxDepth = 16, Set<String>? visited}) {
    final fields = <int, String>{
      1: 'type_name',
      2: 'fields',
      3: 'children',
    };
    final seen = visited ?? <String>{};
    final children = <int, ob.SchemaMeta>{};
    if (maxDepth >= 2 && seen.add('omnibuf.v1.SchemaMeta')) {
      try {
        if (!seen.contains('omnibuf.v1.SchemaMeta')) {
          children[3] =
              SchemaMeta.buildSchemaMeta(maxDepth: maxDepth - 2, visited: seen);
        }
      } finally {
        seen.remove('omnibuf.v1.SchemaMeta');
      }
    }
    return ob.SchemaMeta(
        typeName: 'omnibuf.v1.SchemaMeta', fields: fields, children: children);
  }

  ob.SchemaMeta buildInstanceSchemaMeta({int maxDepth = 30}) {
    final meta = ob.SchemaMeta(typeName: 'omnibuf.v1.SchemaMeta');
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
        target.typeName = 'omnibuf.v1.SchemaMeta';
      }
      target.fields[1] = 'type_name';
      target.fields[2] = 'fields';
      target.fields[3] = 'children';
      if (maxDepth >= 2) {
        if (this.children.isNotEmpty) {
          final childTarget = target.children.putIfAbsent(3, ob.SchemaMeta.new);
          for (final v in this.children.values) {
            v.populateSchemaMeta(childTarget, maxDepth - 2, visiting);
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
    if (this.typeName.isNotEmpty) {
      w.writeTag(1, ob.WireType.string);
      w.writeString(this.typeName);
    }
    if (this.fields.isNotEmpty) {
      if (depth + 1 > ob.DecodeOptions.defaultMaxDepth) {
        throw const ob.OmniBufSerializeException(
            'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
      }
      w.writeTag(2, ob.WireType.map);
      final slot = w.reserveLen2();
      w.writeByte(ob.WireType.uint);
      w.writeByte(ob.WireType.string);
      final keys = this.fields.keys.toList();
      if (options.deterministicMaps) {
        keys.sort((a, b) => (a & 0xFFFFFFFF).compareTo(b & 0xFFFFFFFF));
      }
      w.writeVarint(keys.length);
      for (var i = 0; i < keys.length; i++) {
        final k = keys[i];
        final v = this.fields[k]!;
        w.writeVarint(k & 0xFFFFFFFF);
        w.writeString(v);
      }
      w.patchLen2(slot);
    }
    if (this.children.isNotEmpty) {
      if (depth + 1 > ob.DecodeOptions.defaultMaxDepth) {
        throw const ob.OmniBufSerializeException(
            'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
      }
      w.writeTag(3, ob.WireType.map);
      final slot = w.reserveLen2();
      w.writeByte(ob.WireType.uint);
      w.writeByte(ob.WireType.subMsg);
      final keys = this.children.keys.toList();
      if (options.deterministicMaps) {
        keys.sort((a, b) => (a & 0xFFFFFFFF).compareTo(b & 0xFFFFFFFF));
      }
      w.writeVarint(keys.length);
      for (var i = 0; i < keys.length; i++) {
        final k = keys[i];
        final v = this.children[k]!;
        w.writeVarint(k & 0xFFFFFFFF);
        final vSlot = w.reserveLen2();
        v.encodeInto(w, options: options, depth: depth + 2);
        w.patchLen2(vSlot);
      }
      w.patchLen2(slot);
    }
  }

  static SchemaMeta decode(Uint8List data,
      {ob.DecodeOptions options = ob.DecodeOptions.defaults}) {
    final msg = SchemaMeta();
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
          this.typeName = r.readString(budget: activeBudget);
        case 2:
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
          if (kWt != ob.WireType.uint || vWt != ob.WireType.string) {
            throw ob.OmniBufTypeMismatchException(
                'fields WireMap header mismatch: <$kWt, $vWt>');
          }
          for (var i = 0; i < count; i++) {
            final k = body.readUint32();
            this.fields[k] = body.readString(budget: activeBudget);
          }
          if (body.pos != bodyEnd) {
            throw const ob.OmniBufParseException('WireMap trailing bytes');
          }
          r.pos = bodyEnd;
        case 3:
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
          if (kWt != ob.WireType.uint || vWt != ob.WireType.subMsg) {
            throw ob.OmniBufTypeMismatchException(
                'children WireMap header mismatch: <$kWt, $vWt>');
          }
          for (var i = 0; i < count; i++) {
            final k = body.readUint32();
            final vDepth = nextDepth + 1;
            if (vDepth > options.maxDepth) {
              throw ob.OmniBufDepthLimitException(options.maxDepth);
            }
            activeBudget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
            final vLen = body.readCheckedLength();
            final vEnd = body.pos + vLen;
            final vSub = body.subReader(body.pos, vEnd);
            final v = SchemaMeta();
            v.decodeBody(vSub, vDepth, options, activeBudget);
            body.pos = vEnd;
            this.children[k] = v;
          }
          if (body.pos != bodyEnd) {
            throw const ob.OmniBufParseException('WireMap trailing bytes');
          }
          r.pos = bodyEnd;
        default:
          ob.skipAndValidateValue(r, wt, depth, options.maxDepth,
              maxElements: options.maxCollectionElements, budget: activeBudget);
      }
    }
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SchemaMeta) return false;
    return this.typeName == other.typeName &&
        ob.mapEquals(this.fields, other.fields) &&
        ob.mapEquals(this.children, other.children);
  }

  @override
  int get hashCode => Object.hashAll(
      [this.typeName, ob.mapHash(this.fields), ob.mapHash(this.children)]);

  @override
  String toString() =>
      'SchemaMeta(typeName: ${this.typeName}, fields: ${this.fields}, children: ${this.children})';
}

class OpaqueSchemaMeta extends ob.OpaqueMessage {
  OpaqueSchemaMeta(super.rawBytes, {super.decodeOptions, super.depth});

  String get typeName {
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

  set typeName(String value) {
    if (!(value.isNotEmpty)) {
      setPatch(1, null);
      return;
    }
    final w = ob.OmniBufWriter(32);
    w.writeTag(1, ob.WireType.string);
    w.writeString(value);
    setPatch(1, w.toBytes());
  }

  Map<int, String> get fields {
    final opts = decodeOptions;
    final maxDepth = opts.validatedMaxDepth();
    final colDepth = opaqueDepth + 1;
    if (colDepth > maxDepth) {
      throw ob.OmniBufDepthLimitException(maxDepth);
    }
    final out = <int, String>{};
    if (hasPatch(2)) {
      final p = getPatch(2);
      if (p == null || p.isEmpty) return out;
      final tmp = SchemaMeta();
      final patchBudget = ob.DecodeBudget(opts.maxCollectionElements,
          maxAllocBytes: opts.maxAllocBytes);
      tmp.decodeBody(ob.OmniBufReader(p), opaqueDepth, opts, patchBudget);
      return tmp.fields;
    }
    final budget = ob.DecodeBudget(opts.maxCollectionElements,
        maxAllocBytes: opts.maxAllocBytes);
    final occs =
        ob.findAllFields(rawBytes, 2, depth: opaqueDepth, maxDepth: maxDepth);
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
      if (kWt != ob.WireType.uint || vWt != ob.WireType.string) {
        throw ob.OmniBufTypeMismatchException('fields WireMap header mismatch');
      }
      for (var j = 0; j < count; j++) {
        final k = body.readUint32();
        out[k] = body.readString(budget: budget);
      }
      if (body.pos != bodyEnd) {
        throw const ob.OmniBufParseException('WireMap trailing bytes');
      }
    }
    return out;
  }

  set fields(Map<int, String> value) {
    if (value.isEmpty) {
      setPatch(2, null);
      return;
    }
    if (opaqueDepth + 1 > ob.DecodeOptions.defaultMaxDepth) {
      throw const ob.OmniBufSerializeException(
          'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
    }
    final w = ob.OmniBufWriter(64);
    w.writeTag(2, ob.WireType.map);
    final slot = w.reserveLen2();
    w.writeByte(ob.WireType.uint);
    w.writeByte(ob.WireType.string);
    final keys = value.keys.toList();
    keys.sort((a, b) => (a & 0xFFFFFFFF).compareTo(b & 0xFFFFFFFF));
    w.writeVarint(keys.length);
    for (var i = 0; i < keys.length; i++) {
      final k = keys[i];
      final v = value[k]!;
      w.writeVarint(k & 0xFFFFFFFF);
      w.writeString(v);
    }
    w.patchLen2(slot);
    setPatch(2, w.toBytes());
  }

  Map<int, SchemaMeta> get children {
    final opts = decodeOptions;
    final maxDepth = opts.validatedMaxDepth();
    final colDepth = opaqueDepth + 1;
    if (colDepth > maxDepth) {
      throw ob.OmniBufDepthLimitException(maxDepth);
    }
    final out = <int, SchemaMeta>{};
    if (hasPatch(3)) {
      final p = getPatch(3);
      if (p == null || p.isEmpty) return out;
      final tmp = SchemaMeta();
      final patchBudget = ob.DecodeBudget(opts.maxCollectionElements,
          maxAllocBytes: opts.maxAllocBytes);
      tmp.decodeBody(ob.OmniBufReader(p), opaqueDepth, opts, patchBudget);
      return tmp.children;
    }
    final budget = ob.DecodeBudget(opts.maxCollectionElements,
        maxAllocBytes: opts.maxAllocBytes);
    final occs =
        ob.findAllFields(rawBytes, 3, depth: opaqueDepth, maxDepth: maxDepth);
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
      if (kWt != ob.WireType.uint || vWt != ob.WireType.subMsg) {
        throw ob.OmniBufTypeMismatchException(
            'children WireMap header mismatch');
      }
      for (var j = 0; j < count; j++) {
        final k = body.readUint32();
        final vDepth = colDepth + 1;
        if (vDepth > maxDepth) {
          throw ob.OmniBufDepthLimitException(maxDepth);
        }
        budget.consumeBytes(ob.DecodeBudget.subMsgOverheadBytes);
        final vLen = body.readCheckedLength();
        final vEnd = body.pos + vLen;
        final vSub = body.subReader(body.pos, vEnd);
        final v = SchemaMeta();
        v.decodeBody(vSub, vDepth, opts, budget);
        body.pos = vEnd;
        out[k] = v;
      }
      if (body.pos != bodyEnd) {
        throw const ob.OmniBufParseException('WireMap trailing bytes');
      }
    }
    return out;
  }

  set children(Map<int, SchemaMeta> value) {
    if (value.isEmpty) {
      setPatch(3, null);
      return;
    }
    if (opaqueDepth + 1 > ob.DecodeOptions.defaultMaxDepth) {
      throw const ob.OmniBufSerializeException(
          'message encoding depth exceeded limit of ${ob.DecodeOptions.defaultMaxDepth}');
    }
    final w = ob.OmniBufWriter(64);
    w.writeTag(3, ob.WireType.map);
    final slot = w.reserveLen2();
    w.writeByte(ob.WireType.uint);
    w.writeByte(ob.WireType.subMsg);
    final keys = value.keys.toList();
    keys.sort((a, b) => (a & 0xFFFFFFFF).compareTo(b & 0xFFFFFFFF));
    w.writeVarint(keys.length);
    for (var i = 0; i < keys.length; i++) {
      final k = keys[i];
      final v = value[k]!;
      w.writeVarint(k & 0xFFFFFFFF);
      final vSlot = w.reserveLen2();
      v.encodeInto(w, depth: opaqueDepth + 2);
      w.patchLen2(vSlot);
    }
    w.patchLen2(slot);
    setPatch(3, w.toBytes());
  }
}
