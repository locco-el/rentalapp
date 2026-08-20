import 'package:intl/intl.dart';

// For display, e.g. "Aug 20, 2026".
String formatDate(DateTime date) => DateFormat('MMM d, yyyy').format(date);

// For request bodies -- must match the backend's time.Parse("2006-01-02", ...)
// exactly, since that's what every date field (start_date, due_date, etc.)
// expects.
String formatDateForApi(DateTime date) => DateFormat('yyyy-MM-dd').format(date);