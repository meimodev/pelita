import 'dart:async';
import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart' as pkg;

import 'log_event.dart';

abstract class LogSink {
  void emit(LogEvent event);
}

class ConsoleSink implements LogSink {
  ConsoleSink({pkg.Logger? logger})
    : _logger =
          logger ??
          pkg.Logger(
            printer: pkg.PrettyPrinter(
              methodCount: 0,
              errorMethodCount: 8,
              colors: true,
              printEmojis: false,
              dateTimeFormat: pkg.DateTimeFormat.onlyTimeAndSinceStart,
            ),
          );

  final pkg.Logger _logger;

  @override
  void emit(LogEvent event) {
    if (kReleaseMode &&
        (event.level == LogLevel.debug || event.level == LogLevel.info)) {
      return;
    }
    final tag = event.tag != null ? '[${event.tag}] ' : '';
    final data = event.data != null ? ' ${event.data}' : '';
    final msg = '$tag${event.message}$data';
    switch (event.level) {
      case LogLevel.debug:
        _logger.d(msg, error: event.error, stackTrace: event.stackTrace);
      case LogLevel.info:
        _logger.i(msg, error: event.error, stackTrace: event.stackTrace);
      case LogLevel.warn:
        _logger.w(msg, error: event.error, stackTrace: event.stackTrace);
      case LogLevel.error:
        _logger.e(msg, error: event.error, stackTrace: event.stackTrace);
    }
  }
}

class RingBufferSink implements LogSink {
  RingBufferSink._();

  static final RingBufferSink instance = RingBufferSink._();

  static const int capacity = 500;
  final Queue<LogEvent> _buffer = Queue<LogEvent>();
  final StreamController<LogEvent> _controller =
      StreamController<LogEvent>.broadcast();

  Stream<LogEvent> get stream => _controller.stream;

  List<LogEvent> snapshot() => List.unmodifiable(_buffer);

  @override
  void emit(LogEvent event) {
    if (_buffer.length >= capacity) _buffer.removeFirst();
    _buffer.addLast(event);
    if (_controller.hasListener) _controller.add(event);
  }
}

class RemoteSink implements LogSink {
  // TODO(pelita): wire Sentry / Crashlytics here. Forward warn + error only.
  @override
  void emit(LogEvent event) {
    if (event.level != LogLevel.warn && event.level != LogLevel.error) return;
    // no-op for now
  }
}
