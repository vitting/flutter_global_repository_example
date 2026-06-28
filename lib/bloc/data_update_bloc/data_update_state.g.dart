// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_update_state.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DataUpdateSuccessCWProxy {
  DataUpdateSuccess data(List<ItemModel> data);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `DataUpdateSuccess(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// DataUpdateSuccess(...).copyWith(id: 12, name: "My name")
  /// ```
  DataUpdateSuccess call({List<ItemModel> data});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfDataUpdateSuccess.copyWith(...)` or call `instanceOfDataUpdateSuccess.copyWith.fieldName(value)` for a single field.
class _$DataUpdateSuccessCWProxyImpl implements _$DataUpdateSuccessCWProxy {
  const _$DataUpdateSuccessCWProxyImpl(this._value);

  final DataUpdateSuccess _value;

  @override
  DataUpdateSuccess data(List<ItemModel> data) => call(data: data);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `DataUpdateSuccess(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// DataUpdateSuccess(...).copyWith(id: 12, name: "My name")
  /// ```
  DataUpdateSuccess call({Object? data = const $CopyWithPlaceholder()}) {
    return DataUpdateSuccess(
      data == const $CopyWithPlaceholder() || data == null
          ? _value.data
          // ignore: cast_nullable_to_non_nullable
          : data as List<ItemModel>,
    );
  }
}

extension $DataUpdateSuccessCopyWith on DataUpdateSuccess {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfDataUpdateSuccess.copyWith(...)` or `instanceOfDataUpdateSuccess.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DataUpdateSuccessCWProxy get copyWith =>
      _$DataUpdateSuccessCWProxyImpl(this);
}
