import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/shared_features/calendar/models/menstrual_cycle_record.dart';

class EditMenstruationSheet extends StatefulWidget {
  final MenstrualCycleRecord initialRecord;
  final DateTime initialDate;
  final ValueChanged<MenstrualCycleRecord> onSave;

  const EditMenstruationSheet({
    super.key,
    required this.initialRecord,
    required this.initialDate,
    required this.onSave,
  });

  @override
  State<EditMenstruationSheet> createState() => _EditMenstruationSheetState();
}

class _EditMenstruationSheetState extends State<EditMenstruationSheet> {
  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);
  static const Color _pinkAccent = Color(0xFFFF52B8);
  static const Color _navyAccent = Color(0xFF4942E4);

  int _modeIndex = 0; // 0 = Tambah Tanggal Haid, 1 = Edit Siklus & Mulai Haid
  late DateTime _addedDate;
  late DateTime _lastPeriodDate;
  late int _periodDuration;
  late int _cycleLength;

  static const List<String> _monthsId = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  @override
  void initState() {
    super.initState();
    _addedDate = MenstrualCycleRecord.normalizeDate(widget.initialDate);
    _lastPeriodDate = widget.initialRecord.lastPeriodDate;
    _periodDuration = widget.initialRecord.periodDuration;
    _cycleLength = widget.initialRecord.cycleLength;
  }

  String _formatDate(DateTime d) => '${d.day} ${_monthsId[d.month - 1]} ${d.year}';

  Future<void> _pickDate({required bool isAddedDate}) async {
    final initial = isAddedDate ? _addedDate : _lastPeriodDate;
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(now.year - 2, 1, 1),
      lastDate: DateTime(now.year + 2, 12, 31),
    );
    if (picked != null) {
      setState(() {
        final normalized = MenstrualCycleRecord.normalizeDate(picked);
        if (isAddedDate) {
          _addedDate = normalized;
        } else {
          _lastPeriodDate = normalized;
        }
      });
    }
  }

  void _handleSave() {
    if (_modeIndex == 0) {
      final updatedExtra = List<DateTime>.from(
        widget.initialRecord.extraPeriodDates,
      );
      if (!updatedExtra.any(
        (d) => MenstrualCycleRecord.normalizeDate(d) == _addedDate,
      )) {
        updatedExtra.add(_addedDate);
      }

      widget.onSave(
        widget.initialRecord.copyWith(
          extraPeriodDates: updatedExtra,
        ),
      );
    } else {
      widget.onSave(
        widget.initialRecord.copyWith(
          lastPeriodDate: _lastPeriodDate,
          periodDuration: _periodDuration,
          cycleLength: _cycleLength,
        ),
      );
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Kelola Menstruasi',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: _titleBlack,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded, color: _titleBlack),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Pilihan aksi: Tambah Tanggal vs Edit Siklus
            Row(
              children: [
                Expanded(
                  child: _ActionSegment(
                    label: 'Tambah Tanggal',
                    selected: _modeIndex == 0,
                    onTap: () => setState(() => _modeIndex = 0),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ActionSegment(
                    label: 'Edit Siklus',
                    selected: _modeIndex == 1,
                    onTap: () => setState(() => _modeIndex = 1),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            if (_modeIndex == 0) ...[
              Text(
                'Pilih Tanggal Menstruasi',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: _titleBlack,
                ),
              ),
              const SizedBox(height: 8),
              InkWell(
                onTap: () => _pickDate(isAddedDate: true),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F6FA),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formatDate(_addedDate),
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: _titleBlack,
                        ),
                      ),
                      const Icon(
                        Icons.calendar_today_rounded,
                        size: 18,
                        color: _pinkAccent,
                      ),
                    ],
                  ),
                ),
              ),
            ] else ...[
              Text(
                'Tanggal Hari Pertama Haid Terakhir',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: _titleBlack,
                ),
              ),
              const SizedBox(height: 8),
              InkWell(
                onTap: () => _pickDate(isAddedDate: false),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F6FA),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formatDate(_lastPeriodDate),
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: _titleBlack,
                        ),
                      ),
                      const Icon(
                        Icons.calendar_today_rounded,
                        size: 18,
                        color: _navyAccent,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Lama Haid',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: _bodyGrey,
                          ),
                        ),
                        const SizedBox(height: 6),
                        DropdownButtonFormField<int>(
                          value: _periodDuration,
                          items: [2, 3, 4, 5, 6, 7, 8]
                              .map(
                                (d) => DropdownMenuItem(
                                  value: d,
                                  child: Text('$d hari'),
                                ),
                              )
                              .toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _periodDuration = val);
                            }
                          },
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xFFF5F6FA),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Panjang Siklus',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: _bodyGrey,
                          ),
                        ),
                        const SizedBox(height: 6),
                        DropdownButtonFormField<int>(
                          value: _cycleLength,
                          items: [21, 24, 26, 28, 30, 32, 35]
                              .map(
                                (d) => DropdownMenuItem(
                                  value: d,
                                  child: Text('$d hari'),
                                ),
                              )
                              .toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _cycleLength = val);
                            }
                          },
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xFFF5F6FA),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _handleSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _modeIndex == 0 ? _pinkAccent : _navyAccent,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  _modeIndex == 0 ? 'Simpan Tanggal Haid' : 'Simpan Perubahan',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionSegment extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ActionSegment({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFFFE5F4) : const Color(0xFFF5F6FA),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? const Color(0xFFFF52B8) : Colors.transparent,
            width: 1.4,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 12.5,
            fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
            color: selected ? _titleBlack : _bodyGrey,
          ),
        ),
      ),
    );
  }
}