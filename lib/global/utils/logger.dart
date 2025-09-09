import 'dart:developer' as developer;

void logPrint(dynamic message, {String name = ''}) {
  developer.log('$message', name: name);
}
