import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'locale_provider.g.dart';

@Riverpod(keepAlive: true)
class LocaleController extends _$LocaleController {
  @override
  Locale build() {

    return const Locale('en', '');
  }

  void setLocale(Locale newLocale) {
    state = newLocale;
  }
}
