import 'package:ch_klok/presentation/providers/timers_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:ch_klok/internal/models/index.dart';

import 'package:ch_klok/presentation/components/index.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final timerProviderRef = ref.watch(timersProvidersProvider);
    final timerProviderRead = ref.read(timersProvidersProvider.notifier);

    TextEditingController _nameController = TextEditingController();
    TextEditingController _hoursController = TextEditingController();
    TextEditingController _minutesController = TextEditingController();
    TextEditingController _secondsController = TextEditingController();
    TextEditingController _incrementController = TextEditingController();

    handleApp() async {
      if (_nameController.text.isEmpty ||
          _minutesController.text.isEmpty ||
          _secondsController.text.isEmpty ||
          _incrementController.text.isEmpty) {
        showDialog(
          context: context,
          builder: (BuildContext ctx) {
            return AlertDialog(
              title: Text("Error"),
              content: Text("Por favor, complete todos los campos requeridos."),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(ctx).pop();
                  },
                  child: Text("OK"),
                ),
              ],
            );
          },
        );

        return;
      }

      final newTimer = TimerModel(
        id: 0,
        name: _nameController.text,
        hours: _hoursController.text.isEmpty
            ? 0
            : int.parse(_hoursController.text),
        minutes: int.parse(_minutesController.text),
        seconds: int.parse(_secondsController.text),
        increment: int.parse(_incrementController.text),
      );

      timerProviderRead.addTimer(newTimer);
    }

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(labelText: "Clock name"),
              controller: _nameController,
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Hours"),
                TextFieldTimers(controller: _hoursController),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Minutes"),
                TextFieldTimers(controller: _minutesController),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Seconds"),
                TextFieldTimers(controller: _secondsController),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Increment seconds"),
                TextFieldTimers(controller: _incrementController),
              ],
            ),
            SizedBox(height: 10),
            ElevatedButton(onPressed: () => handleApp(), child: Text("Add")),
            ElevatedButton(
              onPressed: () => timerProviderRead.deleteAllTimers(),
              child: Text("delete all"),
            ),
            SizedBox(height: 10),

            Expanded(
              child: timerProviderRef.when(
                data: (timers) => ListView.builder(
                  itemCount: timers?.length ?? 0,
                  itemBuilder: (context, index) {
                    final timer = timers![index];
                    return ListTile(
                      title: Text(timer.name),
                      subtitle: Text(
                        "${timer.hours}h : ${timer.minutes}m : ${timer.seconds}s",
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.delete),
                            onPressed: () {
                              timerProviderRead.removeTimer(timer);
                            },
                          ),
                          // IconButton(onPressed: () {}, icon: Icon(Icons.edit)),
                          Checkbox(
                            value: timer.selected,
                            onChanged: (_) {
                              timerProviderRead.selectTimer(timer.id);
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
                error: (error, stack) => Text("Error: $error"),
                loading: () => CircularProgressIndicator(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
