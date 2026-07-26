import 'package:flutter/foundation.dart';
import 'package:web/web.dart' as web;
import 'dart:js_interop';

@JS('krishiSpeak')
external void _krishiSpeak(JSString text, JSString lang);

@JS('krishiStopSpeech')
external void _krishiStopSpeech();

class VoiceService {
  static void speak({required String text, String lang = 'bn'}) {
    if (kIsWeb) {
      try {
        _krishiSpeak(text.toJS, lang.toJS);
      } catch (e) {
        // Fallback using web.window
        try {
          final synth = web.window.speechSynthesis;
          synth.cancel();
          final utterance = web.SpeechSynthesisUtterance(text);
          utterance.lang = lang == 'en' ? 'en-US' : 'bn-BD';
          synth.speak(utterance);
        } catch (_) {}
      }
    }
  }

  static void stop() {
    if (kIsWeb) {
      try {
        _krishiStopSpeech();
      } catch (_) {
        try {
          web.window.speechSynthesis.cancel();
        } catch (_) {}
      }
    }
  }
}
