import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

class SimpleBlocObserver implements BlocObserver {
  @override
  void onClose(BlocBase bloc) {
    log('Close $bloc');
  }

  @override
  void onCreate(BlocBase bloc) {
    log('create $bloc');
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    // TODO: implement onError
  }

  @override
  void onEvent(Bloc bloc, Object? event) {
    // TODO: implement onEvent
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    log('Change : $change');
  }

  @override
  void onTransition(Bloc bloc, Transition transition) {
    log('Transition : $transition');
  }
}
