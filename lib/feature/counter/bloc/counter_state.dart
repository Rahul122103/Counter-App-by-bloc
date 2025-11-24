part of 'counter_bloc.dart';

@immutable
sealed class CounterState {}

final class CounterInitial extends CounterState {}

class CounterIncreamentState extends CounterState {
  final int val;

  CounterIncreamentState({required this.val});
}
