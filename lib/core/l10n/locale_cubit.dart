import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../logging/app_logger.dart';
import '../storage/hive_storage_service.dart';

/// The app's language: the user's choice, or else the phone's — followed, not
/// copied once, so changing the phone's language changes the app too.
@lazySingleton
class LocaleCubit extends Cubit<Locale> with WidgetsBindingObserver {
  static const String _choiceKey = 'app_locale_choice';

  /// Written on first launch whether or not the user had chosen anything.
  static const String _legacyKey = 'app_locale';
  static const Set<String> _supportedCodes = {'en', 'tr', 'de', 'ku'};

  final HiveStorageService _storage;

  LocaleCubit(this._storage) : super(const Locale('en')) {
    _load();
    WidgetsBinding.instance.addObserver(this);
  }

  /// No language was picked in the app.
  bool get followsSystem => _storage.get<String>(_choiceKey) == null;

  void _load() {
    try {
      final choice = _storage.get<String>(_choiceKey) ?? _adoptLegacy();
      emit(choice != null ? Locale(choice) : _systemLocale());
    } catch (e, stack) {
      AppLogger.e(
        'LocaleCubit failed to load saved locale',
        error: e,
        stackTrace: stack,
      );
    }
  }

  /// A legacy value that differs from the phone's language is taken as meant;
  /// one that matches it looks the same either way, and is dropped.
  String? _adoptLegacy() {
    final legacy = _storage.get<String>(_legacyKey);
    if (legacy == null) return null;
    _storage.delete(_legacyKey);
    if (legacy == _systemLocale().languageCode) return null;
    _storage.save(_choiceKey, legacy);
    return legacy;
  }

  /// The first of the phone's languages the app speaks, else English.
  Locale _systemLocale() {
    final deviceLocales = WidgetsBinding.instance.platformDispatcher.locales;
    for (final locale in deviceLocales) {
      if (_supportedCodes.contains(locale.languageCode)) {
        return Locale(locale.languageCode);
      }
    }
    return const Locale('en');
  }

  Future<void> setLocale(Locale locale) async {
    await _storage.save(_choiceKey, locale.languageCode);
    emit(locale);
  }

  /// Drops the choice and follows the phone again.
  Future<void> followSystemLocale() async {
    await _storage.delete(_choiceKey);
    emit(_systemLocale());
  }

  @override
  void didChangeLocales(List<Locale>? locales) {
    if (followsSystem) emit(_systemLocale());
  }

  @override
  Future<void> close() {
    WidgetsBinding.instance.removeObserver(this);
    return super.close();
  }
}
