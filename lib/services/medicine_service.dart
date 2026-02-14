import 'package:hive/hive.dart';
import '../models/medicine_model.dart';

class MedicineService {
  final box = Hive.box('medicineBox');

  void saveStatus(String id, MedicineStatus status) {
    box.put(id, status.index);
  }

  MedicineStatus getStatus(String id) {
    final dynamic value = box.get(id, defaultValue: 4);
    if (value is bool) {
      return value ? MedicineStatus.taken : MedicineStatus.pending;
    }
    if (value is int && value >= 0 && value < MedicineStatus.values.length) {
      return MedicineStatus.values[value];
    }
    return MedicineStatus.pending;
  }

  int getStreak() {
    int streak = 0;

    for (final value in box.values) {
      if (value == MedicineStatus.taken.index || value == true) streak++;
    }

    return streak;
  }
}
