import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'counter_logic.dart';
import 'theme_logic.dart';

class Second_Screen extends StatelessWidget {
  const Second_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterLogic>().counter;
    final dark = context.watch<ThemeLogic>().dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Second Screen"),
        backgroundColor:
            Theme.of(context).colorScheme.inversePrimary,
        actions: [
          //  Theme toggle (same as First Screen)
          IconButton(
            onPressed: () {
              context.read<ThemeLogic>().toggleTheme();
            },
            icon: Icon(
              dark ? Icons.dark_mode : Icons.light_mode,
            ),
          ),

          //  Decrement
          IconButton(
            onPressed: () {
              context.read<CounterLogic>().decrement();
            },
            icon: const Icon(Icons.remove),
          ),

          //  Increment
          IconButton(
            onPressed: () {
              context.read<CounterLogic>().increment();
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),

      //  Same UI style as First Screen
      body: Center(
        child: Text(
          "Pop style text that changes size based on the counter value. Awesome for demonstrating state management across multiple screens!",
          style: TextStyle(
            fontSize: 20 + counter.toDouble(),
          ),
        ),
      ),
    );
  }
}