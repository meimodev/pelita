import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logging/log_event.dart';
import '../logging/log_sink.dart';

final logStreamProvider = StreamProvider<LogEvent>(
  (ref) => RingBufferSink.instance.stream,
);

final logHistoryProvider = Provider<List<LogEvent>>((ref) {
  ref.watch(logStreamProvider);
  return RingBufferSink.instance.snapshot();
});
