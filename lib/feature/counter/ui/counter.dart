import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_type/feature/counter/bloc/counter_bloc.dart';

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  @override
  void initState() {
    super.initState();
    counterBloc.add(CounterIncrementEvenet());
  }

  CounterBloc counterBloc = CounterBloc();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Counter Page")),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),

        onPressed: () {
          counterBloc.add(CounterIncrementEvenet());
        },
      ),

      body: BlocBuilder<CounterBloc, CounterState>(
        bloc: counterBloc,
        builder: (context, state) {
          switch (state.runtimeType) {
            case CounterIncreamentState:
              final succeessState = state as CounterIncreamentState;
              return Center(
                child: Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Text(
                        succeessState.val.toString(),
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            default:
              return Center(
                child: Text("No data please reopen the Application"),
              );
          }
        },
      ),
    );
  }
}
