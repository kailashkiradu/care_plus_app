enum MedicineStatus { taken, late, skipped, forgot, pending }

class Medicine {
  final String id;
  final String name;
  final String dosage;
  final String time;
  final String reason;
  MedicineStatus status;

  Medicine({
    required this.id,
    required this.name,
    required this.dosage,
    required this.time,
    required this.reason,
    this.status = MedicineStatus.pending,
  });
}
