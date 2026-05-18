enum LogLevel { debug, info, warn, error }

class LogEvent {
  LogEvent({
    required this.level,
    required this.message,
    this.tag,
    DateTime? timestamp,
    this.data,
    this.error,
    this.stackTrace,
  }) : timestamp = timestamp ?? DateTime.now();

  final LogLevel level;
  final String message;
  final String? tag;
  final DateTime timestamp;
  final Object? data;
  final Object? error;
  final StackTrace? stackTrace;

  @override
  String toString() {
    final t = tag != null ? '[$tag]' : '';
    final d = data != null ? ' data=$data' : '';
    return '[${level.name.toUpperCase()}]$t $message$d';
  }
}
