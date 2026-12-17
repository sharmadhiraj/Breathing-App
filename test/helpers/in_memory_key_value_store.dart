import 'package:breathing_app/core/storage/key_value_store.dart';

class InMemoryKeyValueStore implements KeyValueStore {
  final Map<String, Object> values = {};

  @override
  int? readInt(String key) => values[key] as int?;

  @override
  bool? readBool(String key) => values[key] as bool?;

  @override
  String? readString(String key) => values[key] as String?;

  @override
  Future<void> writeInt(String key, int value) async => values[key] = value;

  @override
  Future<void> writeBool(String key, bool value) async => values[key] = value;

  @override
  Future<void> writeString(String key, String value) async =>
      values[key] = value;

  @override
  Future<void> remove(String key) async => values.remove(key);
}
