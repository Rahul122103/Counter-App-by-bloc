import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'counter_event.dart';
part 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterInitial()) {
    on<CounterIncrementEvenet>(counterIncrementEvenet);
  }

  int value = 0;

  FutureOr<void> counterIncrementEvenet(
    CounterIncrementEvenet event,
    Emitter<CounterState> emit,
  ) {
    value = value + 1;

    emit(CounterIncreamentState(val: value));
  }
}
