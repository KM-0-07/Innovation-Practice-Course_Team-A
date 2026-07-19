import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory_item.freezed.dart';
part 'inventory_item.g.dart';

/// A food item in the user's pantry / fridge.
///
/// [caloriesPer100g] is optional for now; accurate calorie calculation via
/// Gemini Code Execution is a planned feature, and image-recognition-based
/// registration will also populate these fields.
@freezed
abstract class InventoryItem with _$InventoryItem {
  const InventoryItem._();

  const factory InventoryItem({
    required String id,
    required String name,
    @Default(1) double quantity,
    @Default('個') String unit,
    DateTime? expiresOn,
    int? caloriesPer100g,
  }) = _InventoryItem;

  factory InventoryItem.fromJson(Map<String, dynamic> json) =>
      _$InventoryItemFromJson(json);

  /// Days until expiry (negative = expired). Null when no expiry is set.
  int? daysUntilExpiry({DateTime? now}) {
    final expiresOn = this.expiresOn;
    if (expiresOn == null) return null;
    final today = DateUtils0.dateOnly(now ?? DateTime.now());
    return DateUtils0.dateOnly(expiresOn).difference(today).inDays;
  }
}

/// Minimal date helpers (kept here to avoid a Flutter dependency in domain).
abstract final class DateUtils0 {
  static DateTime dateOnly(DateTime dateTime) =>
      DateTime(dateTime.year, dateTime.month, dateTime.day);
}
