import 'package:hive_ce/hive.dart';

/// A record that throws while decoding, so it breaks `Hive.openBox`.
class CorruptRecord {
  const CorruptRecord(this.payload);

  final String payload;
}

class CorruptRecordAdapter extends TypeAdapter<CorruptRecord> {
  @override
  final int typeId = 61;

  @override
  CorruptRecord read(BinaryReader reader) =>
      throw HiveError('deliberately corrupt record');

  @override
  void write(BinaryWriter writer, CorruptRecord obj) {
    writer.write(obj.payload);
  }
}

/// A record whose adapter decodes fine but yields the wrong type for the box.
class ForeignRecord {
  const ForeignRecord(this.payload);

  final String payload;
}

class ForeignRecordAdapter extends TypeAdapter<ForeignRecord> {
  @override
  final int typeId = 60;

  @override
  ForeignRecord read(BinaryReader reader) =>
      ForeignRecord(reader.read() as String);

  @override
  void write(BinaryWriter writer, ForeignRecord obj) {
    writer.write(obj.payload);
  }
}
