import 'package:flutter/material.dart';

enum ContraceptionType {
  pilKb('Pil KB Harian', 'Konsumsi rutin setiap hari pada jam yang sama'),
  suntikKb('Suntik KB', 'Jadwal kunjungan ulang sesuai interval suntik'),
  implan('Implan / Susuk', 'Perlindungan jangka panjang & jadwal kontrol/ganti'),
  iud('IUD / Spiral', 'Perlindungan jangka panjang & cek berkala'),
  kondom('Kondom', 'Digunakan setiap kali berhubungan intim');

  final String label;
  final String shortDesc;

  const ContraceptionType(this.label, this.shortDesc);

  int get defaultIntervalDays {
    switch (this) {
      case ContraceptionType.pilKb:
        return 1;
      case ContraceptionType.suntikKb:
        return 84; // 12 minggu / 3 bulan
      case ContraceptionType.implan:
        return 1095; // 3 tahun
      case ContraceptionType.iud:
        return 1825; // 5 tahun
      case ContraceptionType.kondom:
        return 1;
    }
  }
}

class ProtectionPlan {
  final ContraceptionType type;
  final DateTime startDate;
  final int intervalDays;
  final TimeOfDay reminderTime;
  final bool reminderEnabled;
  final DateTime? lastCompletedDate;
  final String notes;

  const ProtectionPlan({
    required this.type,
    required this.startDate,
    required this.intervalDays,
    required this.reminderTime,
    this.reminderEnabled = true,
    this.lastCompletedDate,
    this.notes = '',
  });

  ProtectionPlan copyWith({
    ContraceptionType? type,
    DateTime? startDate,
    int? intervalDays,
    TimeOfDay? reminderTime,
    bool? reminderEnabled,
    DateTime? lastCompletedDate,
    String? notes,
  }) {
    return ProtectionPlan(
      type: type ?? this.type,
      startDate: startDate ?? this.startDate,
      intervalDays: intervalDays ?? this.intervalDays,
      reminderTime: reminderTime ?? this.reminderTime,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      lastCompletedDate: lastCompletedDate ?? this.lastCompletedDate,
      notes: notes ?? this.notes,
    );
  }

  DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  bool get isCompletedToday {
    if (lastCompletedDate == null) return false;
    final now = DateTime.now();
    return _dateOnly(lastCompletedDate!) == _dateOnly(now);
  }

  /// Menghitung jadwal berikutnya dari tanggal mulai & interval hari.
  DateTime nextScheduleDate({DateTime? from}) {
    final baseDate = _dateOnly(from ?? DateTime.now());
    final anchor = _dateOnly(startDate);

    if (type == ContraceptionType.pilKb || type == ContraceptionType.kondom) {
      if (isCompletedToday && type == ContraceptionType.pilKb) {
        return baseDate.add(const Duration(days: 1));
      }
      return baseDate;
    }

    if (!baseDate.isAfter(anchor)) {
      return anchor;
    }

    final safeInterval = intervalDays <= 0 ? type.defaultIntervalDays : intervalDays;
    final diffDays = baseDate.difference(anchor).inDays;
    final cyclesPassed = (diffDays / safeInterval).floor() + 1;
    return anchor.add(Duration(days: cyclesPassed * safeInterval));
  }

  int daysRemaining({DateTime? from}) {
    final now = _dateOnly(from ?? DateTime.now());
    final next = _dateOnly(nextScheduleDate(from: now));
    return next.difference(now).inDays;
  }
}