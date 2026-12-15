import 'package:intl/intl.dart';

String formatDate(String? raw) {
  if (raw == null || raw.isEmpty) return '-';
  final dt = DateTime.tryParse(raw);
  if (dt == null) return raw;   // لو الصيغة غير معروفة يعرضه كما هو
  return DateFormat('dd/MM/yyyy').format(dt);
}

String formatTime(String? raw) {
  final dt = DateTime.tryParse(raw ?? '');
  return dt == null ? '-' : DateFormat('HH:mm').format(dt);
}