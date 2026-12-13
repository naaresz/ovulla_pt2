import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/contraception/perlindungan_kehamilan/model/protection_plan.dart';

class PerlindunganKehamilanCard extends StatefulWidget {
  final ProtectionPlan? initialPlan;
  final ValueChanged<ProtectionPlan?>? onPlanChanged;

  const PerlindunganKehamilanCard({
    super.key,
    this.initialPlan,
    this.onPlanChanged,
  });

  @override
  State<PerlindunganKehamilanCard> createState() =>
      _PerlindunganKehamilanCardState();
}

class _PerlindunganKehamilanCardState extends State<PerlindunganKehamilanCard> {
  static const Color _primaryPurple = Color(0xFF4942E4);
  static const Color _softCardBlue = Color(0xFFE6EEFF);
  static const Color _softTint = Color(0xFFF4F3FF);
  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);
  static const Color _borderSoft = Color(0xFFE2E8F0);

  static const List<String> _monthShortId = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  ProtectionPlan? _plan;

  @override
  void initState() {
    super.initState();
    _plan = widget.initialPlan;
  }

  String _formatDate(DateTime d) {
    return '${d.day} ${_monthShortId[d.month - 1]} ${d.year}';
  }

  String _formatTime(BuildContext context, TimeOfDay time) {
    return time.format(context);
  }

  String _scheduleSummary(BuildContext context, ProtectionPlan plan) {
    final timeStr = _formatTime(context, plan.reminderTime);
    final nextDate = plan.nextScheduleDate();
    final remaining = plan.daysRemaining();

    if (plan.type == ContraceptionType.pilKb) {
      if (plan.isCompletedToday) {
        return 'Sudah diminum hari ini · Jadwal berikutnya besok pukul $timeStr';
      }
      return 'Setiap hari pukul $timeStr · Jadwal hari ini';
    }

    if (plan.type == ContraceptionType.kondom) {
      return 'Pengingat siap pukul $timeStr · Digunakan saat berhubungan';
    }

    if (remaining == 0) {
      return 'Jadwal ganti/kontrol hari ini (${_formatDate(nextDate)}) · $timeStr';
    }
    return 'Jadwal berikutnya ${_formatDate(nextDate)} ($remaining hari lagi) · $timeStr';
  }

  void _updatePlan(ProtectionPlan? updated) {
    setState(() => _plan = updated);
    widget.onPlanChanged?.call(updated);
  }

  void _toggleTodayDone() {
    final current = _plan;
    if (current == null) return;

    final now = DateTime.now();
    final nextDone = current.isCompletedToday ? null : now;
    _updatePlan(current.copyWith(lastCompletedDate: nextDone));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(
          nextDone != null
              ? 'Jadwal ${current.type.label} hari ini ditandai selesai.'
              : 'Status selesai hari ini dibatalkan.',
        ),
      ),
    );
  }

  void _toggleReminder() {
    final current = _plan;
    if (current == null) return;

    final nextEnabled = !current.reminderEnabled;
    _updatePlan(current.copyWith(reminderEnabled: nextEnabled));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(
          nextEnabled
              ? 'Pengingat ${current.type.label} diaktifkan pukul ${_formatTime(context, current.reminderTime)}.'
              : 'Pengingat ${current.type.label} dinonaktifkan.',
        ),
      ),
    );
  }

  Future<void> _openContraceptionPickerAndForm() async {
    final selectedType = await showModalBottomSheet<ContraceptionType>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (ctx) => _ContraceptionPickerSheet(selectedType: _plan?.type),
    );

    if (selectedType == null || !mounted) return;

    final savedPlan = await showModalBottomSheet<ProtectionPlan>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (ctx) => _ContraceptionConfigSheet(
        type: selectedType,
        existingPlan: _plan?.type == selectedType ? _plan : null,
      ),
    );

    if (savedPlan != null && mounted) {
      _updatePlan(savedPlan);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(
            '${savedPlan.type.label} disimpan dengan jadwal ${_formatDate(savedPlan.nextScheduleDate())}.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final plan = _plan;

    if (plan == null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _softTint,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: _primaryPurple.withValues(alpha: 0.16)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: _softCardBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.shield_outlined,
                    size: 20,
                    color: _primaryPurple,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Belum ada kontrasepsi aktif',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: _titleBlack,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Pilih metode dan atur jadwal pengingat harian atau berkala.',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: _bodyGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _openContraceptionPickerAndForm,
                icon: const Icon(Icons.add_rounded, size: 18),
                label: Text(
                  'Tambah Kontrasepsi',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryPurple,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    final nextDate = plan.nextScheduleDate();
    final isDaily = plan.type == ContraceptionType.pilKb;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _softCardBlue,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _primaryPurple.withValues(alpha: 0.16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Baris atas: Jenis kontrasepsi + tombol ubah/tambah
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.verified_user_outlined,
                  size: 21,
                  color: _primaryPurple,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      plan.type.label,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: _titleBlack,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _scheduleSummary(context, plan),
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _bodyGrey,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton.icon(
                onPressed: _openContraceptionPickerAndForm,
                style: TextButton.styleFrom(
                  foregroundColor: _primaryPurple,
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.edit_outlined, size: 15),
                label: Text(
                  'Ubah',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Ringkasan jadwal & jam pengingat
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isDaily ? 'Pengingat Harian' : 'Jadwal Berikutnya',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: _bodyGrey,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isDaily
                          ? 'Pukul ${_formatTime(context, plan.reminderTime)}'
                          : '${_formatDate(nextDate)} · ${_formatTime(context, plan.reminderTime)}',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: _titleBlack,
                      ),
                    ),
                  ],
                ),
                InkWell(
                  onTap: _toggleReminder,
                  borderRadius: BorderRadius.circular(999),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: plan.reminderEnabled
                          ? _primaryPurple.withValues(alpha: 0.12)
                          : const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          plan.reminderEnabled
                              ? Icons.notifications_active_outlined
                              : Icons.notifications_off_outlined,
                          size: 14,
                          color: plan.reminderEnabled
                              ? _primaryPurple
                              : _bodyGrey,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          plan.reminderEnabled ? 'Pengingat Aktif' : 'Nonaktif',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: plan.reminderEnabled
                                ? _primaryPurple
                                : _bodyGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          if (plan.notes.trim().isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              plan.notes.trim(),
              style: GoogleFonts.plusJakartaSans(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: _bodyGrey,
              ),
            ),
          ],

          const SizedBox(height: 12),

          // Tombol interaktif konfirmasi jadwal
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _toggleTodayDone,
                  icon: Icon(
                    plan.isCompletedToday
                        ? Icons.check_circle_outline_rounded
                        : Icons.check_rounded,
                    size: 17,
                  ),
                  label: Text(
                    plan.isCompletedToday
                        ? 'Sudah Tercatat Hari Ini'
                        : (isDaily ? 'Tandai Sudah Minum' : 'Tandai Jadwal Selesai'),
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        plan.isCompletedToday ? _titleBlack : _primaryPurple,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton(
                onPressed: _openContraceptionPickerAndForm,
                style: OutlinedButton.styleFrom(
                  foregroundColor: _titleBlack,
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: _borderSoft),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 11,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  'Ganti Metode',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContraceptionPickerSheet extends StatelessWidget {
  final ContraceptionType? selectedType;

  const _ContraceptionPickerSheet({this.selectedType});

  static const Color _primaryPurple = Color(0xFF4942E4);
  static const Color _softTint = Color(0xFFF4F3FF);
  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Pilih Metode Kontrasepsi',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: _titleBlack,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Pilih salah satu untuk mengisi jadwal dan pengingat.',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: _bodyGrey,
              ),
            ),
            const SizedBox(height: 14),
            for (final type in ContraceptionType.values) ...[
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Material(
                  color: selectedType == type ? _softTint : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  child: InkWell(
                    onTap: () => Navigator.pop(context, type),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: selectedType == type
                              ? _primaryPurple
                              : const Color(0xFFE2E8F0),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  type.label,
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    color: _titleBlack,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  type.shortDesc,
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: _bodyGrey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 15,
                            color: _primaryPurple,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ContraceptionConfigSheet extends StatefulWidget {
  final ContraceptionType type;
  final ProtectionPlan? existingPlan;

  const _ContraceptionConfigSheet({
    required this.type,
    this.existingPlan,
  });

  @override
  State<_ContraceptionConfigSheet> createState() =>
      _ContraceptionConfigSheetState();
}

class _ContraceptionConfigSheetState extends State<_ContraceptionConfigSheet> {
  static const Color _primaryPurple = Color(0xFF4942E4);
  static const Color _softTint = Color(0xFFF4F3FF);
  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);

  static const List<String> _monthShortId = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  late DateTime _startDate;
  late int _intervalDays;
  late TimeOfDay _reminderTime;
  late bool _reminderEnabled;
  late TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _startDate = widget.existingPlan?.startDate ??
        DateTime(now.year, now.month, now.day);
    _intervalDays =
        widget.existingPlan?.intervalDays ?? widget.type.defaultIntervalDays;
    _reminderTime =
        widget.existingPlan?.reminderTime ?? const TimeOfDay(hour: 20, minute: 0);
    _reminderEnabled = widget.existingPlan?.reminderEnabled ?? true;
    _notesController = TextEditingController(
      text: widget.existingPlan?.notes ?? '',
    );
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime d) {
    return '${d.day} ${_monthShortId[d.month - 1]} ${d.year}';
  }

  Future<void> _pickStartDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null && mounted) {
      setState(() => _startDate = DateTime(picked.year, picked.month, picked.day));
    }
  }

  Future<void> _pickReminderTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _reminderTime,
    );
    if (picked != null && mounted) {
      setState(() => _reminderTime = picked);
    }
  }

  List<(String, int)> get _intervalOptions {
    switch (widget.type) {
      case ContraceptionType.pilKb:
        return const [('Tiap hari (1 hari)', 1)];
      case ContraceptionType.suntikKb:
        return const [
          ('1 bulan (30 hari)', 30),
          ('3 bulan (84 hari)', 84),
        ];
      case ContraceptionType.implan:
        return const [
          ('3 tahun (1095 hari)', 1095),
          ('5 tahun (1825 hari)', 1825),
        ];
      case ContraceptionType.iud:
        return const [
          ('5 tahun (1825 hari)', 1825),
          ('10 tahun (3650 hari)', 3650),
        ];
      case ContraceptionType.kondom:
        return const [('Setiap kali dipakai', 1)];
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 14, 20, 20 + bottomInset),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2E8F0),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Atur ${widget.type.label}',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: _titleBlack,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Lengkapi data pemakaian agar jadwal dan pengingat tepat.',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: _bodyGrey,
                ),
              ),
              const SizedBox(height: 16),

              // Tanggal mulai / pemakaian terakhir
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                tileColor: _softTint,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                title: Text(
                  widget.type == ContraceptionType.pilKb
                      ? 'Tanggal mulai minum pil'
                      : 'Tanggal pemasangan / pemakaian terakhir',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _bodyGrey,
                  ),
                ),
                subtitle: Text(
                  _formatDate(_startDate),
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: _titleBlack,
                  ),
                ),
                trailing: const Icon(
                  Icons.calendar_today_outlined,
                  size: 18,
                  color: _primaryPurple,
                ),
                onTap: _pickStartDate,
              ),

              const SizedBox(height: 10),

              // Jam pengingat
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                tileColor: _softTint,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                title: Text(
                  'Jam pengingat',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _bodyGrey,
                  ),
                ),
                subtitle: Text(
                  _reminderTime.format(context),
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: _titleBlack,
                  ),
                ),
                trailing: const Icon(
                  Icons.access_time_outlined,
                  size: 18,
                  color: _primaryPurple,
                ),
                onTap: _pickReminderTime,
              ),

              if (_intervalOptions.length > 1) ...[
                const SizedBox(height: 12),
                Text(
                  'Interval jadwal ganti / kontrol',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: _titleBlack,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final option in _intervalOptions)
                      ChoiceChip(
                        label: Text(option.$1),
                        selected: _intervalDays == option.$2,
                        selectedColor: _primaryPurple,
                        labelStyle: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: _intervalDays == option.$2
                              ? Colors.white
                              : _titleBlack,
                        ),
                        onSelected: (_) {
                          setState(() => _intervalDays = option.$2);
                        },
                      ),
                  ],
                ),
              ],

              const SizedBox(height: 12),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                activeTrackColor: _primaryPurple,
                title: Text(
                  'Aktifkan pengingat jadwal',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: _titleBlack,
                  ),
                ),
                value: _reminderEnabled,
                onChanged: (val) => setState(() => _reminderEnabled = val),
              ),

              const SizedBox(height: 8),
              TextField(
                controller: _notesController,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: 'Catatan tambahan (opsional)',
                  hintText: 'Contoh: simpan di dekat tempat tidur atau jadwal kontrol klinik',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),

              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(
                      context,
                      ProtectionPlan(
                        type: widget.type,
                        startDate: _startDate,
                        intervalDays: _intervalDays,
                        reminderTime: _reminderTime,
                        reminderEnabled: _reminderEnabled,
                        lastCompletedDate: widget.existingPlan?.lastCompletedDate,
                        notes: _notesController.text,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryPurple,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    'Simpan Jadwal Perlindungan',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}