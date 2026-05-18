import 'log_event.dart';
import 'log_sink.dart';

class PLog {
  PLog._();

  static List<LogSink> _sinks = const [];
  static bool _initialized = false;

  static void init({List<LogSink>? sinks}) {
    if (_initialized) return;
    _sinks = sinks ?? [ConsoleSink(), RingBufferSink.instance, RemoteSink()];
    _initialized = true;
  }

  static void _emit(
    LogLevel level,
    String message, {
    String? tag,
    Object? data,
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (!_initialized) init();
    final event = LogEvent(
      level: level,
      message: message,
      tag: tag,
      data: data,
      error: error,
      stackTrace: stackTrace,
    );
    for (final sink in _sinks) {
      sink.emit(event);
    }
  }

  static void debug(String message, {String? tag, Object? data}) =>
      _emit(LogLevel.debug, message, tag: tag, data: data);

  static void info(String message, {String? tag, Object? data}) =>
      _emit(LogLevel.info, message, tag: tag, data: data);

  static void warn(
    String message, {
    String? tag,
    Object? data,
    Object? error,
    StackTrace? stackTrace,
  }) => _emit(
    LogLevel.warn,
    message,
    tag: tag,
    data: data,
    error: error,
    stackTrace: stackTrace,
  );

  static void error(
    String message, {
    String? tag,
    Object? data,
    Object? error,
    StackTrace? stackTrace,
  }) => _emit(
    LogLevel.error,
    message,
    tag: tag,
    data: data,
    error: error,
    stackTrace: stackTrace,
  );

  static void nav(String action, {required String from, required String to}) =>
      info(
        '$action $from -> $to',
        tag: 'nav',
        data: {'action': action, 'from': from, 'to': to},
      );
}
